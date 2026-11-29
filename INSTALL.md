# Install

The setup executable does everything except starting the game. SHA-256:
`D3F81F488AA7F3EF2D5EA61CB40A1D36884FBB40A749CE2A591114D925916F97`.
It embeds `victory.exe` (SHA-256
`A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`).
No game file is shipped.

## Option 1 — `victory-setup.exe` (recommended)

1. Download **`victory-setup.exe`** from
   [the latest release](https://github.com/Aleeunga17/victory-nvidia-3060-tweaks/releases/latest).
2. Run it. It installs to `%LOCALAPPDATA%\VIctory-3060`, writes the profiles and
   `victory.toml`, creates `play.ps1`, and fetches the public NVIDIA DLSS/MFG files
   with `victory get-dlss` and `victory get-mfg`.
3. Start only after explicit approval:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File "%LOCALAPPDATA%\VIctory-3060\play.ps1"
   ```

To skip the public SDK fetch (offline install), run:

```powershell
.\victory-setup.exe -SkipSdkFetch
```

To use a different game path or install folder:

```powershell
.\victory-setup.exe -GameExe "D:\Your\Game\game_scarlett_master.exe" -InstallRoot "D:\VIctory-3060"
```

## Fallback if Windows blocks the exe

The exe is unsigned, so SmartScreen or Defender may block it. See
[`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md). Without any exe, run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex (irm https://raw.githubusercontent.com/Aleeunga17/victory-nvidia-3060-tweaks/master/bootstrap.ps1)"
```

## Option 2 — clone and run the PowerShell installer

```powershell
git clone https://github.com/Aleeunga17/victory-nvidia-3060-tweaks.git
cd victory-nvidia-3060-tweaks
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -GameExe "E:\Giochi\GTA6_Xbox\game_scarlett_master.exe"
```

The script downloads `victory.exe` from the latest release and verifies its
SHA-256 (`A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`).

## Option 3 — build from the included source

Requirements: Git, Rust toolchain (`cargo`), Windows.

```powershell
git clone https://github.com/Aleeunga17/victory-nvidia-3060-tweaks.git
cd victory-nvidia-3060-tweaks
cargo build --locked --release --bin victory --manifest-path source\Cargo.toml
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -GameExe "E:\Giochi\GTA6_Xbox\game_scarlett_master.exe"
```

Build without `--features diagnostics`. The three local fixes are compiled in but
**default off**; enable them one at a time from a profile.

## Frame generation

The user reports **4x frame generation from MFG Unlocker** (`VICTORY_MFG_UNLOCKER=1`).
The saved F1 value `VICTORY_MENU_FRAMEGEN=6` / `fgType=dlss` is kept unchanged; do
not edit it without a new explicit confirmation.

## Discord

<https://discord.gg/E6YvGBYxSn>

## Notes

The installer creates cache, data and logs under the install folder. No game files
are downloaded or shipped. The three local fixes still need a clean one-at-a-time
test; see [`docs/TEST_PROTOCOL.md`](docs/TEST_PROTOCOL.md).
