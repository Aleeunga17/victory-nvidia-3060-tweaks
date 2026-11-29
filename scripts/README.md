# Scripts

## `preflight-profile.ps1`

Generic check for a profile template. It verifies the name, the saved display
settings, the three compiled fix switches, the binary SHA and that no
game/wrapper process is running.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\preflight-profile.ps1 `
  -Profile .\profiles\templates\camp-all-three-fixes-fg6-dlss.json `
  -ExpectedSha A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA
```

It prints `WARN` for `<PLACEHOLDER>` paths: replace them in your local copy before
using the profile. The script does not start the game and does not change any file.

The full local preflight used during the experiments also checks git HEADs and the
last log; it stays on the local machine because it contains machine-specific paths.
