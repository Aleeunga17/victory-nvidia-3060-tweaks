# VIctory NVIDIA — RTX 3060 12 GB tuning notes

Public notes and profile templates for running the GTA VI Xbox Series build through
VIctory on an **RTX 3060 12 GB**, aiming for stable FPS and a Series-S-like picture.

No game files, binaries, SDK binaries, logs or proprietary material are stored here.
This is a documentation-only companion to the public upstream projects linked below.

> **Italiano**: qui teniamo organizzati profili, fix accettati, candidati e risultati
> dei test per la RTX 3060 12 GB. Niente file di gioco o eseguibili. Leggi
> [`docs/it/PANORAMICA.md`](docs/it/PANORAMICA.md).

## Target

| Item | Value |
|---|---|
| CPU | Ryzen 7 3700X |
| GPU | RTX 3060 12 GB (`own_memory_mb=12113`) |
| Driver | 32.0.16.2140 |
| OS | Windows 11 build 26340 |
| Console profile | `series-s` |
| Render | `1080to1440` + DLSS `performance` + `VICTORY_MENU_S_RES=540` |
| Frame generation | `framegen=6`, `fgType=dlss` (settings saved in the F1 menu) |
| Texture room | `VICTORY_TEXTURE_ROOM_PERCENT=80` |
| Goal | stable >= 30 FPS shown, better 1% lows, less texture pop-in |

The adapter string in logs is `NVIDIA GeForce RTX 4090` because of MFG Unlocker
spoofing; the physical card is the 3060.

## Status at a glance

| Thing | State |
|---|---|
| Three accepted local fixes | Yes, `victory-draw-cull-auto.exe` SHA `1462EAB8...` |
| Frame generation 6 / DLSS | Yes, user choice from the saved F1 settings |
| Four new draw caches | Built, tested together, **rejected** (heavy stutter) |
| Texture pop-in | Still open; candidates identified, none applied yet |
| Ray tracing | Postponed until FPS/draw are settled |
| Publishing | Local commits only; no push without an explicit approval |

Measured numbers and context are in [`docs/RESULTS.md`](docs/RESULTS.md).
Raw FPS are still below the target; with frame generation the user reports roughly
50-60 FPS while driving.

## Languages / Linguaggi usati

| Language | Where | Notes |
|---|---|---|
| **Rust** | local worktrees, `crates/victory-gpu/src/` (`draw.rs`, `pool.rs`, `host.rs`, `titlewrite.rs`, …) | runtime switches and fixes. Not published here: this repo is docs-only, so GitHub's language bar does not count it, but it is tracked as a repo topic. |
| **PowerShell** | `scripts/preflight-profile.ps1`, local launcher/preflight scripts | checks, launches, pad helper |
| **JSON** | `profiles/templates/*.json` | profile configuration |
| **Markdown** | `README.md`, `docs/**` | documentation and notes |
| **Italiano / English** | `docs/it/**` and the rest of `docs/**` | natural languages used for the notes |

## Layout

```
README.md                 overview (this file)
CHANGELOG.md              dated history
docs/
  QUICKSTART.md           how to use a template safely
  FIXES_ACCEPTED.md       the three switches that stayed
  FIXES_REJECTED.md       experiments that were rolled back
  CANDIDATES.md           not-built, not-tested ideas, with risk level
  TEST_PROTOCOL.md        preflight, keys and cleanup rules
  RESULTS.md              measured runs
  PUBLIC_SOURCES.md       upstream links and what we did/did not take
  it/                     Italian summaries
profiles/
  README.md               placeholder meaning
  templates/              sanitized profile JSON files
  templates/rejected/     the failed combined profile
scripts/
  README.md
  preflight-profile.ps1   generic profile/env check
```

## Quick start

1. Build or obtain a Victory build that contains the three accepted switches.
2. Copy a file from `profiles/templates/` into your local profile folder.
3. Replace every `<PLACEHOLDER>` with a path from your own machine (see
   [`profiles/README.md`](profiles/README.md)).
4. Run `scripts/preflight-profile.ps1 -Profile <your file> -ExpectedSha <sha>`.
5. Start the game with your own launcher. Do not start a test or send keys without
   the user's explicit approval; see [`docs/TEST_PROTOCOL.md`](docs/TEST_PROTOCOL.md).

## Upstream references

- <https://github.com/trustno1-coder/VIctory-NVIDIA>
- <https://github.com/TaynanGT/Vice-Tay>
- <https://github.com/ToLIManl/VIctory-Hydra>

Credits belong to the upstream authors and contributors. This repo only records
local measurements and configuration choices.
