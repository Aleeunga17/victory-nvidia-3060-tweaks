# Results

Numbers are from the local logs; FPS are the **rendered** frame rate before frame
generation. Frame generation is what makes the game feel playable on this card.

| Run | Scene filter | FPS median | FPS p10 | ms median | ms p90 | draws median | Notes |
|---|---|---:|---:|---:|---:|---:|---|
| `025810` | in-world, last block, n=39 | 11.6 | 9.8 | 84.9 | 101.8 | 6489 | preparing 59.2 ms, copy-back 7.8 ms |
| `041844` | in-world, last 20 samples | 10.8 | 9.8 | 92.2 | 99.6 | 4854 | preparing 29.8 ms, 2 frames >100 ms, 0 >200 ms |
| four-cache test | world entry | 1.7 | - | 594 | - | - | 3.3 fps / 300 ms after; ~1200 pipelines building |

`025810` full log line: median 12.80 fps, p10 2.50, min 2.40 (n=39); the p10/min
include transitions, hence the in-world filter above.

## User feedback

- After the three accepted fixes: FPS felt the same, but noticeably less stutter
  while driving; picture very good.
- Later, with frame generation: roughly 50-60 FPS shown, but textures still load
  very slowly (pop-in still open).
- Four-cache test: heavy stuttering → stopped and restored the good profile.

## Interpretation

- Draw counts in the city/robberies are still often 9,000-12,000.
- Preparation time dropped a lot in `041844` (29.8 vs 59.2 ms) but FPS did not
  follow, so the remaining cost is elsewhere.
- Texture re-upload warnings are frequent: 288 in `041844`, 68 in the failed test.
  They point at title writes through other views of the same pages, not at a
  missing descriptor write.
