# Troubleshooting

## The setup exe does not open

The release executables are **not code-signed**, so Windows can block them before
they start. This is normal for a small open-source project.

### 1. Unblock the downloaded file

PowerShell:

```powershell
Unblock-File -Path "$env:USERPROFILE\Downloads\victory-setup.exe"
```

Or in File Explorer: right-click the file → **Properties** → check **Unblock** →
**Apply** → **OK**.

### 2. If SmartScreen appears

Click **More info** → **Run anyway**. The file is the published
`victory-setup.exe`; check its SHA-256 against `release/CHECKSUMS.txt`:

```
D3F81F488AA7F3EF2D5EA61CB40A1D36884FBB40A749CE2A591114D925916F97  victory-setup.exe
```

### 3. If nothing happens at all

Run it from PowerShell so the error stays visible:

```powershell
& "$env:USERPROFILE\Downloads\victory-setup.exe" -SkipSdkFetch
```

If Windows Defender quarantined it, allow it on the device or use the fallback
below.

## Fallback without the exe

`bootstrap.ps1` does the same install using only PowerShell. It downloads the
release `victory.exe` and the profile templates from this public repository.
It ships no game files.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex (irm https://raw.githubusercontent.com/Aleeunga17/victory-nvidia-3060-tweaks/master/bootstrap.ps1)"
```

With a different game path:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$GameExe='D:\Your\Game\game_scarlett_master.exe'; iex (irm https://raw.githubusercontent.com/Aleeunga17/victory-nvidia-3060-tweaks/master/bootstrap.ps1)"
```

The game is never started automatically.

## Other checks

- Windows 10/11, 64-bit, and PowerShell 5.1 or newer are required.
- The game executable must exist. The default is
  `E:\Giochi\GTA6_Xbox\game_scarlett_master.exe`; pass `-GameExe` if yours is
  elsewhere.
- If the install succeeds but the game does not run, open an issue with the
  PowerShell output and the last line of the log. Do not attach game files.

Discord: <https://discord.gg/E6YvGBYxSn>
