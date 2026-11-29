# Test history

## Compiled fixes

Three local switches are compiled into the release binary but default off:
`VICTORY_DRAW_CULL_AUTO=1`, `VICTORY_ROOT_CONST_CACHE=1` and
`VICTORY_BAKE_DETECT_CACHE=1`. An earlier ad-hoc build felt smoother while driving;
the formal one-switch-at-a-time test round is still pending.
Release SHA: `A243BD2986092AF80FF0A93178D75E602933BF4FDDA6498F96C34615914FD7EA`.

## Saved settings and frame generation

The F1 menu saved `VICTORY_MENU_FG_TYPE=dlss` and `VICTORY_MENU_FRAMEGEN=6`.
The saved value is left unchanged. The user reports using **4x frame generation from
MFG Unlocker** (`VICTORY_MFG_UNLOCKER=1`) on top of that setup; do not edit the saved
`6` without a new confirmation.

## Four new caches

Built in a dedicated binary, all four default off in the executable and enabled
only by the profile. This was not a crash: the game restarted once after
warm-up. On entering the world, however, the frame dropped to 1.7 fps / 594 ms
and then 3.3 fps / 300 ms, with about 1,200 pipelines being created. The user
asked to stop and restore the good profile. The individual profiles exist but
have not been tested.

## Current state

With frame generation the user sees roughly 50-60 FPS, but textures still load
slowly. Ray tracing is postponed. This repository is public; publish changes only
with explicit approval.
