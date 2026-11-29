# Profiles

These are **sanitized templates**. They contain no game files and no personal
paths. The installer replaces the placeholders at install time.

| Placeholder | Replaced with |
|---|---|
| `<SOURCE_DIR>` | the install folder (tool files only) |
| `<STREAMLINE_BIN_X64>` | public NVIDIA Streamline x64 folder |
| `<FIDELITYFX_SIGNEDBIN>` | public FidelityFX binaries folder |

All templates use `binary=victory.exe`,
`sha256=A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`,
`homeDir=nvidia-f1-home-watch-large-xmem-1038`, `console=series-s`,
`res=1080to1440`, `dlss=performance`, `framegen=6`, `fgType=dlss`,
`VICTORY_MENU_S_RES=540`, `VICTORY_TEXTURE_ROOM_PERCENT=80` and the three compiled
fix switches. The saved F1 value `6` is left unchanged; the user reports 4x frame
generation from MFG Unlocker.

## Files

| File | Purpose |
|---|---|
| `templates/camp-all-three-fixes-fg6-dlss.json` | good starting profile |
| `templates/rootview-cache.json` | single switch `VICTORY_ROOT_VIEW_CACHE` |
| `templates/iabind-cache.json` | single switch `VICTORY_IA_BIND_CACHE` |
| `templates/tableprefix-cache.json` | single switch `VICTORY_TABLE_PREFIX_CUT` |
| `templates/tablehash-cache.json` | single switch `VICTORY_TABLE_HASH_CACHE` |
| `templates/rejected/four-cache-combined.json` | failed combined test, do not use |

The four single-switch profiles were prepared but **not tested**. The combined
one was tested and rejected; it is kept only for the record.

Discord: <https://discord.gg/E6YvGBYxSn>
