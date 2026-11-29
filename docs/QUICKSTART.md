# Quick start

This repo contains **templates**, not a ready-to-run launcher.

1. Pick a profile from `profiles/templates/`. Use
   `camp-all-three-fixes-fg6-dlss.json` unless you are deliberately testing one
   switch at a time.
2. Copy it outside this repo, into your own Victory config folder.
3. Replace the placeholders:

   | Placeholder | Meaning |
   |---|---|
   | `<SOURCE_DIR>` | local source/worktree folder |
   | `<STREAMLINE_BIN_X64>` | folder with the Streamline dlls |
   | `<FIDELITYFX_SIGNEDBIN>` | folder with the signed FidelityFX binaries |

4. Check it:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\preflight-profile.ps1 -Profile .\my-profile.json -ExpectedSha 1462EAB8200CDF0729A807D69328DD1D06A2DFDC9078FA57E309B3C168107F20
   ```

5. Start the game only with the user's explicit approval. Do not press in-game
   keys except through the agreed helper, and never use F11 or Alt+Enter during a
   test.

If a test makes the picture worse or introduces flicker, stop and restore the good
profile before doing anything else.
