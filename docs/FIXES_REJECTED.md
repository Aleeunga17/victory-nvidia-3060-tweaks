# Rejected or rolled-back experiments

## Four draw caches — combined profile

Branch `local/draw-cull-auto-new-caches` at `131f3c53` built fine, with all four
switches default off in the binary:

- `VICTORY_ROOT_VIEW_CACHE`
- `VICTORY_IA_BIND_CACHE`
- `VICTORY_TABLE_PREFIX_CUT`
- `VICTORY_TABLE_HASH_CACHE`

Test binary SHA-256: `4B96547DE200373879EF2B1B82CD60C6788E6997C35EAD6D81906DE7F84E3004`.
It was not a crash: the game restarted once after warm-up, as expected. But on
entering the world the frame dropped to `1.7 fps / 594 ms` and `3.3 fps / 300 ms`,
with about 1,200 pipelines being created and 520/209 draws without a host
pipeline. The user reported heavy stuttering and chose to restore the good
profile. All four caches were left disabled again.

Individual profiles exist but have **not** been tested. Do not assume they are
safe; isolate them one at a time only with explicit approval.

## Other experiments not in use

| Item | Reason |
|---|---|
| `#1633` card batch | white/black flicker |
| `VICTORY_TILES_HOLD_FRAMES=0` | device loss |
| `VICTORY_TEXTURE_NO_WAIT=1` globally | bad for pop-in |
| `VICTORY_TEXTURE_ROOM_PERCENT > 80` with FG | not wanted |
| Global Wave64 | rejected earlier |
| `VICTORY_PRELUDE_UPLOADS=1`, `VICTORY_SOFT_VIEWS`, `VICTORY_TEXSPK_PASS_MS=0` | tested/no gain or unsafe |

See `PUBLIC_SOURCES.md` for the full upstream context. Nothing here is proposed
again as a new discovery.
