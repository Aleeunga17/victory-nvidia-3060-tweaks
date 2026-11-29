# Changelog

Dates are local (29 November 2026).

## 2026-11-29 — initial public structure

- Created the repository layout: docs, profile templates, preflight script.
- Recorded the failed four-cache experiment and the restore of the good profile.
- Added the candidate lists (draw stability and texture/RAM/VRAM) as **analysis
  only**: nothing built, nothing applied.
- Added public-source notes, including the `v2026.11.29.01` regressions.
- No game files, SDK binaries or personal logs published.

## 2026-11-29 — languages, topics and English-only text

- Added a "Languages used" section: Rust, PowerShell, JSON, Markdown and English.
- Added GitHub topics for the languages and the project.
- Converted every text in the repository to English.

## 2026-11-29 — full open-source export

- Published the full Rust source in `source/` from commit `03e7fba4`, plus the
  GPL-3.0 `LICENSE` inherited from upstream.
- Added `patches/accepted-fixes.patch` and `patches/experimental-caches.patch`.
- Built the good release binary: `victory.exe` SHA-256
  `A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`, with the
  three local fixes compiled in but default off.

## 2026-11-29 — automatic installer and Discord

- Added `install.ps1` and the Rust wrapper `tools/installer.rs` that produces
  `victory-setup.exe`: one executable installs the tool, writes profiles/config
  and creates `play.ps1`. It does **not** start the game and ships no game files.
- Documented the community server: <https://discord.gg/E6YvGBYxSn>.
- Documented the user-reported **4x frame generation from MFG Unlocker**. The
  saved F1 value `VICTORY_MENU_FRAMEGEN=6` is deliberately left unchanged.
- Updated the status table: the three fixes are compiled/default off and still
  need a clean one-at-a-time test.

## 2026-11-29 — installer fallback

- Added `docs/TROUBLESHOOTING.md` for SmartScreen/Defender and unsigned-exe issues.
- Added `bootstrap.ps1`, a PowerShell-only fallback that installs without running
  the setup executable. Still no game files involved.
