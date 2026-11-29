# Scripts

## `preflight-profile.ps1`

Generic check for a profile template. It verifies the name, the accepted display
settings, the three accepted fixes, the binary SHA (when supplied) and that no
game/wrapper process is running.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\preflight-profile.ps1 `
  -Profile .\profiles\templates\camp-all-three-fixes-fg6-dlss.json `
  -ExpectedSha 1462EAB8200CDF0729A807D69328DD1D06A2DFDC9078FA57E309B3C168107F20
```

It prints `WARN` for `<PLACEHOLDER>` paths: replace them in your local copy before
using the profile. The script does not start the game and does not change any file.

The full local preflight used during the experiments also checks git HEADs and the
last log; it stays on the local machine because it contains machine-specific paths.
