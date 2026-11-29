# Test protocol

## Before any test

- Git tree clean, expected HEADs, no `victory*` or game process running.
- Review the last log for `device removed` / `DXGI_ERROR_DEVICE`.
- Build with `cargo build --locked --release --bin victory` and **without**
  `--features diagnostics`.
- Same scene and same point for A/B runs.
- Test env: `VICTORY_SKIP_WC_BACK=1`, `VICTORY_SKIP_WC_COMPARE=1`,
  `VICTORY_SKIP_WC_MIN_KB=4096`, `VICTORY_FULLSCREEN=1`, `VICTORY_FRAMEGEN=0` is a
  no-op unless explicitly overridden.
- Never use `VICTORY_KEYS`, `VICTORY_GPU_TIMING` or injection.
- Never press F11 or Alt+Enter during a test.

## During a test

- Only the agreed pad helper may send keys: `sendpad.ps1`.
- Do not close the game while the user is still testing. If the user reports
  flicker, stop immediately.
- A short automatic restart after warm-up is normal; it is not a crash.

## After a test

- Save the log, compare filtered in-world FPS / frame time / draw counts.
- Restore the good profile if the change is worse.
- Commit notes locally. Push only with explicit approval.
