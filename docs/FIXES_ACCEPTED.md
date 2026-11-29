# Compiled fixes (testing pending)

These three switches are compiled into the release binary and are also present in
the profile templates, but they are **default off in the executable**. Enable them
one at a time for a clean A/B test. Earlier ad-hoc runs felt better while driving
(less stutter, very good picture), but the formal test round is still pending.

| Switch | Effect | Status |
|---|---|---|
| `VICTORY_DRAW_CULL_AUTO=1` | adaptive draw culling for small objects | compiled, default off |
| `VICTORY_ROOT_CONST_CACHE=1` | skip repeated identical root-constant driver calls | compiled, default off |
| `VICTORY_BAKE_DETECT_CACHE=1` | memoize the shader-hash half of bake detection per host pipeline | compiled, default off |

Build: `victory.exe`, from `source/` commit `03e7fba4`.
SHA-256: `A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`

## Display and frame generation

Saved F1 settings from the 2026-11-29 backup:

- `DLSS=performance`, `VICTORY_MENU_DLSS=performance`
- `VICTORY_MENU_S_RES=540` (Series S picture)
- `VICTORY_MENU_FG_TYPE=dlss`
- `VICTORY_MENU_FRAMEGEN=6` (saved value, unchanged)
- `VICTORY_TEXTURE_ROOM_PERCENT=80`

The user reports using **4x frame generation from MFG Unlocker**
(`VICTORY_MFG_UNLOCKER=1`). That 4x multiplier is separate from the saved DLSS FG
value; do not change the saved `6` without a new explicit confirmation.

Discord: <https://discord.gg/E6YvGBYxSn>
