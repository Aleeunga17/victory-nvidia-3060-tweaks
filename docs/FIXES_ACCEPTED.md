# Accepted fixes

These three switches are in the current binary and in the active profile.
They were tested together in city/driving scenes and accepted: the user reported
less stutter while driving and a good picture. Do not re-test them as "new".

| Switch | Effect | Status |
|---|---|---|
| `VICTORY_DRAW_CULL_AUTO=1` | automatic draw culling | accepted |
| `VICTORY_ROOT_CONST_CACHE=1` | skip repeated identical root-constant driver calls | accepted |
| `VICTORY_BAKE_DETECT_CACHE=1` | memoize the shader-hash half of bake detection per host pipeline | accepted |

Binary: `victory-draw-cull-auto.exe`
SHA-256: `1462EAB8200CDF0729A807D69328DD1D06A2DFDC9078FA57E309B3C168107F20`

## Saved display settings

From the F1 menu, saved by the user and copied to a backup on 2026-11-29:

- `VICTORY_MENU_FG_TYPE=dlss`
- `VICTORY_MENU_FRAMEGEN=6`
- `DLSS=performance`, `VICTORY_MENU_DLSS=performance`
- `VICTORY_MENU_S_RES=540` (Series S picture)
- `VICTORY_TEXTURE_ROOM_PERCENT=80`

The F1 menu says **6X**. 4X was mentioned verbally, but the saved file says 6;
do not change it without a new confirmation.
