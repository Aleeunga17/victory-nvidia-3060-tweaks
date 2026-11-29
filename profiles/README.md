# Profiles

These are **sanitized templates**. They never contain personal paths.

| Placeholder | Replace with |
|---|---|
| `<SOURCE_DIR>` | your local source/worktree directory |
| `<STREAMLINE_BIN_X64>` | directory containing the Streamline x64 dlls |
| `<FIDELITYFX_SIGNEDBIN>` | directory containing signed FidelityFX binaries |

All templates use `homeDir=nvidia-f1-home-watch-large-xmem-1038`,
`console=series-s`, `res=1080to1440`, `dlss=performance`, `framegen=6`,
`fgType=dlss`, `VICTORY_MENU_S_RES=540`, `VICTORY_TEXTURE_ROOM_PERCENT=80` and the
three accepted fixes.

## Files

| File | Purpose |
|---|---|
| `templates/camp-all-three-fixes-fg6-dlss.json` | current good profile |
| `templates/rootview-cache.json` | single switch `VICTORY_ROOT_VIEW_CACHE` |
| `templates/iabind-cache.json` | single switch `VICTORY_IA_BIND_CACHE` |
| `templates/tableprefix-cache.json` | single switch `VICTORY_TABLE_PREFIX_CUT` |
| `templates/tablehash-cache.json` | single switch `VICTORY_TABLE_HASH_CACHE` |
| `templates/rejected/four-cache-combined.json` | failed combined test, do not use |

The four single-switch profiles were prepared but **not tested**. The combined
one was tested and rejected; it is kept only for the record.
