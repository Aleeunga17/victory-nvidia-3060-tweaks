//! Adaptive small-object cull driven by the draws we actually submit.
//!
//! RAGE 9 keeps its `<smallCullThreshold>` as a plain float in title memory.
//! `victory-loader` can set it once at startup (`VICTORY_SMALL_CULL`); this
//! module can move it while the game runs, using the same draws/frame the
//! frame-rate line already measures. It starts from the value already there
//! (stock `1.0`, or whatever a startup patch set) and only moves between
//! `1.0` and a small cap. Two high-draw samples raise it one step; two low
//! samples lower it again, so a single busy second does not change the image.
//!
//! Off unless `VICTORY_DRAW_CULL_AUTO=1` (or `2`, `3`, or a float cap). It does
//! not touch the upscaler, frame generation, resolution, audio, or any other
//! engine knob.

use std::sync::OnceLock;
use std::sync::atomic::{AtomicBool, AtomicI32, AtomicU32, AtomicUsize, Ordering::Relaxed};

/// Stock threshold: never cull more aggressively than this while idle.
const MIN: f32 = 1.0;
/// One step of the threshold.
const STEP: f32 = 0.25;
/// Draws/frame above which we try one step less work.
const HIGH_DRAWS: f64 = 6500.0;
/// Draws/frame below which we give the detail back.
const LOW_DRAWS: f64 = 5000.0;
/// Consecutive samples needed before moving the threshold.
const STREAK_NEEDED: i32 = 2;

/// Address of the title's float, passed in by the front end.
static ADDRESS: AtomicUsize = AtomicUsize::new(0);
/// Bits of the threshold currently written there.
static CURRENT: AtomicU32 = AtomicU32::new(0x3f80_0000); // 1.0f32
/// Consecutive high (positive) or low (negative) draw samples.
static STREAK: AtomicI32 = AtomicI32::new(0);
/// Set if Windows refuses a page protection change; then stop trying.
static FAILED: AtomicBool = AtomicBool::new(false);

fn parse_max(spec: &str) -> Option<f32> {
    match spec.trim().to_ascii_lowercase().as_str() {
        "" | "0" | "off" | "stock" => None,
        "1" | "on" | "med" | "medium" => Some(2.0),
        "2" | "high" => Some(3.0),
        "3" | "max" | "ultra" => Some(4.5),
        other => other.parse::<f32>().ok().filter(|v| v.is_finite() && (1.0..=4.5).contains(v)),
    }
}

fn max_threshold() -> Option<f32> {
    static MAX: OnceLock<Option<f32>> = OnceLock::new();
    *MAX.get_or_init(|| {
        let Ok(spec) = std::env::var("VICTORY_DRAW_CULL_AUTO") else {
            return None;
        };
        let parsed = parse_max(&spec);
        if parsed.is_none() && !matches!(spec.trim().to_ascii_lowercase().as_str(), "" | "0" | "off" | "stock") {
            tracing::warn!(
                %spec,
                "VICTORY_DRAW_CULL_AUTO: expected 1/on (cap 2.0), 2/high (3.0), 3/max (4.5), or a float 1.0..=4.5"
            );
        }
        parsed
    })
}

/// Whether the adaptive switch is on; the front end uses this to stop the
/// title from writing its own threshold over ours.
pub fn asked() -> bool {
    max_threshold().is_some()
}

/// Writes one float into the mapped title image, briefly making the page writable.
///
/// # Safety
/// `address` must stay mapped for the life of the process, and four bytes at it
/// must belong to the title image (the caller checks the image size).
fn write(address: usize, value: f32) -> bool {
    use windows_sys::Win32::System::Memory::{PAGE_READWRITE, VirtualProtect};

    let mut old = 0u32;
    // SAFETY: the caller promises the address is mapped and four bytes long.
    unsafe {
        if VirtualProtect(address as *const _, std::mem::size_of::<f32>(), PAGE_READWRITE, &mut old) == 0 {
            return false;
        }
        (address as *mut f32).write_unaligned(value);
        let mut ignored = 0u32;
        VirtualProtect(address as *const _, std::mem::size_of::<f32>(), old, &mut ignored);
    }
    true
}

/// Binds the adaptive cull to the title's `<smallCullThreshold>` and adopts the
/// value already there as its starting point.
///
/// # Safety
/// `address` must stay mapped and four bytes at it must belong to the title
/// image. Call before the title runs, so reading and clamping it is safe.
pub unsafe fn set_title_global(address: usize) {
    let Some(max) = max_threshold() else {
        return;
    };
    // SAFETY: the caller promises four readable bytes at `address`.
    let raw = unsafe { (address as *const u32).read_unaligned() };
    let current = f32::from_bits(raw);
    let initial = if current.is_finite() && (0.25..=16.0).contains(&current) {
        current.clamp(MIN, max)
    } else {
        MIN
    };
    ADDRESS.store(address, Relaxed);
    CURRENT.store(initial.to_bits(), Relaxed);
    STREAK.store(0, Relaxed);
    FAILED.store(false, Relaxed);
    if (initial - current).abs() > f32::EPSILON && !write(address, initial) {
        FAILED.store(true, Relaxed);
        tracing::warn!(address, "draw-cull auto: could not clamp the starting threshold; disabled");
        return;
    }
    tracing::info!(
        address,
        initial,
        max,
        "draw-cull auto: enabled, adapting the small-object threshold to draws/frame"
    );
}

/// Called once a second by the frame meter with the draws/frame it measured.
pub(crate) fn sample(draws: f64) {
    let Some(max) = max_threshold() else {
        return;
    };
    let address = ADDRESS.load(Relaxed);
    if address == 0 || FAILED.load(Relaxed) || !draws.is_finite() {
        return;
    }

    let current = f32::from_bits(CURRENT.load(Relaxed));
    let mut streak = STREAK.load(Relaxed);
    if draws > HIGH_DRAWS {
        streak = (streak + 1).min(STREAK_NEEDED);
    } else if draws < LOW_DRAWS {
        streak = (streak - 1).max(-STREAK_NEEDED);
    } else {
        streak = 0;
    }

    let next = if streak >= STREAK_NEEDED && current < max {
        (current + STEP).min(max)
    } else if streak <= -STREAK_NEEDED && current > MIN {
        (current - STEP).max(MIN)
    } else {
        STREAK.store(streak, Relaxed);
        return;
    };

    STREAK.store(0, Relaxed);
    if write(address, next) {
        CURRENT.store(next.to_bits(), Relaxed);
        tracing::info!(draws, from = current, to = next, "draw-cull auto: threshold adjusted");
    } else {
        FAILED.store(true, Relaxed);
        tracing::warn!(address, "draw-cull auto: could not write the title global; disabled");
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_switch() {
        assert_eq!(parse_max(""), None);
        assert_eq!(parse_max("off"), None);
        assert_eq!(parse_max("0"), None);
        assert_eq!(parse_max("1"), Some(2.0));
        assert_eq!(parse_max("high"), Some(3.0));
        assert_eq!(parse_max("MAX"), Some(4.5));
        assert_eq!(parse_max("2.5"), Some(2.5));
        assert_eq!(parse_max("5"), None);
        assert_eq!(parse_max("nan"), None);
    }
}
