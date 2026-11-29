# Candidates (analysis only — not built, not tested)

All switches below are **default off** where noted and need their own build and
approval. Risk is about picture/audio correctness, not about FPS promises.

## Draw / frame stability

| Switch | Where | Idea | Risk |
|---|---|---|---|
| `VICTORY_ROOT_TABLE_SET_CACHE=1` | `draw.rs` `root_uav` / `root_srv_table` | skip repeated `Set*RootDescriptorTable`, keep refreshes | low |
| `VICTORY_FIXED_STATE_CACHE=1` | `draw.rs` fixed-function setters | skip repeated viewport/scissor/blend/stencil/depth calls | low |
| `VICTORY_VIEW_ADDRESS_CACHE=1` | `draw.rs` `view_address` | cache `(handle, words) -> address` | low |
| `VICTORY_TARGET_SETUP_CACHE=1` | `draw.rs` `set_targets` | early-out before rebuilding RTV/DSV views | low-med |
| `VICTORY_DIRECT_TABLE_CACHE=1` | `draw.rs` `table_entry` | avoid mirror/readable work per entry | medium |

## Texture / RAM / VRAM

| Switch | Where | Idea | Risk |
|---|---|---|---|
| `VICTORY_STAGING_REST_FAST=1` | `pool.rs` | staging rest 2500 -> 1000 ms, textures unchanged | low |
| `VICTORY_STAGING_SPARE_LOW=1` | `pool.rs` | staging spares 512 -> 128 MiB | low |
| `VICTORY_SCRATCH_SPARE_LOW=1` | `host.rs` | scratch spare cap 1 GiB -> 128 MiB | low |
| `VICTORY_TEXTURE_BLOCK_SPARE_LOW=1` | `pool.rs` | empty texture blocks 64 -> 32 | medium |
| `VICTORY_POOL_SMALL_GUARDED=1` | `pool.rs` | 4 KiB placement only with strict guard | high |

## Public leads

- Upstream PR `#2535`: correct default `DepthEnable` when a stream has no
  depth-stencil subobject and `DSVFormat=UNKNOWN`; fewer rejected PSOs/dropped
  draws. Low risk, needs porting.
- Upstream issue `#2192`: `VICTORY_CARD_BUFFERS_MIN_KB` default beat `1024`, `32`
  and `8` in that report; texture room 80% filled the queue after ~7 minutes;
  re-upload warnings for textures changed with no notification.
- Our logs show the same re-upload warning (`draw.rs:3523-3557`): 288 times in the
  run `041844`, 68 in the failed four-cache test. `VICTORY_HEAP_RECHECK` and
  `VICTORY_RECHECK_SOON` are already on by default.
- `titlewrite.rs` has `VICTORY_COPY_BESIDE` / `VICTORY_STORE_BESIDE`, which could
  make those writes visible instead of polling. They intercept `memcpy`/stores:
  **high risk, do not enable without an explicit test plan**.

`VICTORY_CARD_BUFFERS_MIN_KB` is currently `64` in the active profile.
