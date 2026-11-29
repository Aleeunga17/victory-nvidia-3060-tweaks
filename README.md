# VIctory NVIDIA — RTX 3060 12 GB

Public, English-only tuning project for running the GTA VI Xbox Series build through
VIctory on an **RTX 3060 12 GB**: stable FPS, fewer 1% lows, less texture pop-in and
a Series-S-like picture/audio.

**Join the Discord server:** <https://discord.gg/E6YvGBYxSn>

The full Rust source is included in [`source/`](source/) (GPL-3.0, see
[`LICENSE`](LICENSE)). The ready-to-run executable is published in
[Releases](https://github.com/Aleeunga17/victory-nvidia-3060-tweaks/releases).
No game files, SDK binaries, logs or personal paths are shipped in this repository.

## Target

| Item | Value |
|---|---|
| CPU | Ryzen 7 3700X |
| GPU | RTX 3060 12 GB (`own_memory_mb=12113`) |
| Driver | 32.0.16.2140 |
| OS | Windows 11 build 26340 |
| Console profile | `series-s` |
| Render | `1080to1440` + DLSS `performance` + `VICTORY_MENU_S_RES=540` |
| Frame generation | **4x from MFG Unlocker**; saved F1 value `framegen=6`, `fgType=dlss` left unchanged |
| Texture room | `VICTORY_TEXTURE_ROOM_PERCENT=80` |
| Goal | stable `>= 30` FPS shown, better 1% lows, less texture pop-in |

The adapter string in logs is `NVIDIA GeForce RTX 4090` because of MFG Unlocker
spoofing; the physical card is the 3060.

## Status at a glance

| Thing | State |
|---|---|
| Source | Full Rust source in `source/`, built from commit `03e7fba4` |
| Release binaries | `victory.exe` SHA `A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`; `victory-setup.exe` SHA `D3F81F488AA7F3EF2D5EA61CB40A1D36884FBB40A749CE2A591114D925916F97` |
| Three local fixes | Compiled, **default off**; enable one at a time for testing |
| Frame generation | 4x from MFG Unlocker; saved F1 value `6` / DLSS unchanged |
| Four new draw caches | Tested together, **rejected** for heavy stutter; kept only as a patch |
| Texture pop-in | Still open; candidates identified, none applied yet |
| Ray tracing | Postponed until FPS/draw are settled |

Measured numbers are in [`docs/RESULTS.md`](docs/RESULTS.md). Raw FPS are still below
the target; with frame generation the user reports roughly 50-60 FPS while driving.

## Quick start (one command)

Download **`victory-setup.exe`** from
[the latest release](https://github.com/Aleeunga17/victory-nvidia-3060-tweaks/releases/latest)
and run it. It installs into `%LOCALAPPDATA%\VIctory-3060`, fetches the public NVIDIA
DLSS/MFG files with the tool's own commands, writes the profile and creates `play.ps1`.

It **does not start the game**. Start it only when explicitly approved:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "%LOCALAPPDATA%\VIctory-3060\play.ps1"
```

Manual equivalent:

```powershell
git clone https://github.com/Aleeunga17/victory-nvidia-3060-tweaks.git
cd victory-nvidia-3060-tweaks
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -GameExe "E:\Giochi\GTA6_Xbox\game_scarlett_master.exe"
```

Full details: [`INSTALL.md`](INSTALL.md). If Windows blocks the unsigned exe, see
[`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) or use `bootstrap.ps1`.

## Languages used

| Language | Where | Notes |
|---|---|---|
| **Rust** | `source/crates/victory-gpu/src/` (`draw.rs`, `pool.rs`, `host.rs`, `titlewrite.rs`, …) | runtime switches and fixes; the installer wrapper is Rust too |
| **PowerShell** | `install.ps1`, `scripts/preflight-profile.ps1`, generated `play.ps1` | setup, checks, launcher |
| **JSON** | `profiles/templates/*.json` | profile configuration |
| **Markdown** | `README.md`, `INSTALL.md`, `docs/**` | documentation |
| **English** | all docs, comments and messages | natural language used everywhere in this repository |

## Layout

```
README.md                 overview (this file)
LICENSE                   GPL-3.0, inherited from the upstream source
CHANGELOG.md              dated history
INSTALL.md                one-command install and release binary
install.ps1               shared installer logic used by victory-setup.exe
bootstrap.ps1             no-exe fallback installer (PowerShell only)
tools/installer.rs        tiny Rust wrapper -> victory-setup.exe
source/                   full upstream-derived Rust source (commit 03e7fba4)
patches/                  accepted-fixes.patch, experimental-caches.patch
docs/
  OVERVIEW.md             short overview
  QUICKSTART.md           how to use a template safely
  FIXES_ACCEPTED.md       the three compiled switches, default off
  FIXES_REJECTED.md       experiments that were rolled back
  CANDIDATES.md           not-built, not-tested ideas, with risk level
  TEST_PROTOCOL.md        preflight, keys and cleanup rules
  RESULTS.md              measured runs
  TEST_HISTORY.md         saved settings and test history
  TROUBLESHOOTING.md      blocked exe, SmartScreen, PowerShell fallback
  PUBLIC_SOURCES.md       upstream links and what we did/did not take
profiles/
  README.md               placeholder meaning
  templates/              sanitized profile JSON files
  templates/rejected/     the failed combined profile
scripts/
  README.md
  preflight-profile.ps1   generic profile/env check
```

## Testing rule

Do not start the game, send keys or run an A/B test without explicit approval.
If the picture gets worse or flickers, stop and restore the good profile. See
[`docs/TEST_PROTOCOL.md`](docs/TEST_PROTOCOL.md).

## Upstream references

- <https://github.com/trustno1-coder/VIctory-NVIDIA>
- <https://github.com/TaynanGT/Vice-Tay>
- <https://github.com/ToLIManl/VIctory-Hydra>

Credits belong to the upstream authors and contributors. This repo records local
measurements, configuration choices and the small opt-in patches.

**Community:** <https://discord.gg/E6YvGBYxSn>
