# Overview

This repository collects, in an organized way, everything learned while running
GTA VI (Xbox Series build) through VIctory on an **RTX 3060 12 GB**.

Goals: stable FPS, less stutter, less texture pop-in, and a picture/audio close
to Series S.

**Discord:** <https://discord.gg/E6YvGBYxSn>

## What is here

- `FIXES_ACCEPTED.md` — the three switches compiled in, still to be formally tested.
- `FIXES_REJECTED.md` — the four new caches (tested together, too much stutter)
  and the other rolled-back experiments.
- `CANDIDATES.md` — new ideas, **not built** and **not tested**.
- `RESULTS.md` — measured runs.
- `TEST_HISTORY.md` — short history of the tests and saved settings.
- `../install.ps1` and `../tools/installer.rs` — automatic setup.
- `../source/` — the full Rust source.
- `../profiles/templates/` — clean profiles with placeholders instead of
  personal paths.
- `../scripts/preflight-profile.ps1` — quick preflight check.

## Rules

- This repository is public; publish changes only with explicit approval.
- No game files, SDK binaries or logs are shipped.
- The game starts only on request; keys are sent only through the agreed helper.
- If the picture gets worse or flickers, stop and restore the good profile.

The good profile is `camp-all-three-fixes-fg6-dlss.json`: DLSS Performance,
540p internal, **4x frame generation from MFG Unlocker**, texture room 80. The
saved F1 value `VICTORY_MENU_FRAMEGEN=6` is left unchanged; do not edit it without
a new confirmation.
