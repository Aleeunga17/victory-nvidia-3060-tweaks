# Quick start

The recommended path is `victory-setup.exe` from the latest release: it installs
the tool, profiles and launcher without shipping any game file. See
[`../INSTALL.md`](../INSTALL.md).

This repo also contains **templates** you can inspect or adapt manually.

1. Pick a profile from `profiles/templates/`. Use
   `camp-all-three-fixes-fg6-dlss.json` unless you are deliberately testing one
   switch at a time.
2. Copy it outside this repo. The installer does this automatically and replaces
   the placeholders for you.
3. Placeholder meanings:

   | Placeholder | Meaning |
   |---|---|
   | `<SOURCE_DIR>` | install folder (never a game folder) |
   | `<STREAMLINE_BIN_X64>` | folder with the public NVIDIA Streamline dlls |
   | `<FIDELITYFX_SIGNEDBIN>` | folder with the public FidelityFX binaries |

4. Check a profile:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\preflight-profile.ps1 -Profile .\my-profile.json -ExpectedSha A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA
   ```

5. Start the game only with explicit approval. Do not press in-game keys except
   through the agreed helper, and never use F11 or Alt+Enter during a test.

The three local fixes are compiled in but default off; test them one at a time.
The user reports 4x frame generation from MFG Unlocker; the saved F1 value
`VICTORY_MENU_FRAMEGEN=6` is unchanged.

If a test makes the picture worse or flickers, stop and restore the good profile.

Discord: <https://discord.gg/E6YvGBYxSn>
