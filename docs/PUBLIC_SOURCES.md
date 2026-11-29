# Public sources

Only public GitHub/web material was consulted. Nothing closed, NDA or GDKX was
used.

## Upstream

- <https://github.com/trustno1-coder/VIctory-NVIDIA>
- <https://github.com/TaynanGT/Vice-Tay>
- <https://github.com/ToLIManl/VIctory-Hydra> — notes about CPU preparation time
  and open-world texture hitches match our logs, but it is a different fork.

## Release `v2026.11.29.01`

Tag `829188e9`, binary SHA `0d3dae51870bad44aa529c9fddd762a513d677ff8d08147134968ba7ed67dffd`.
Highlights: faster ray tracing, fewer/narrower barriers, cheaper descriptor work,
faster shader cache reads, pipelines released, upload buffers retried after spare
memory is freed, evicted chunks drained, better handling of 8/12 GB cards.

**Not adopted wholesale.** Public issues on that same release report regressions:
`#2514` (3 fps), `#2377` (crash), `#2480` (0 fps), `#2521` (white screen, closes),
`#2536` (crash after shader compile). The release also contains PRs we already
rejected locally (`#339`, `#799`, `#1417`, `#1418`, `#1133`, `#1147`).

## Issue `#2192` — performance and texture report

Useful data: `VICTORY_CARD_BUFFERS_MIN_KB` default gave 13 fps vs 10.5 at `1024`,
11.8 at `32`, 9.7 at `8`; texture room 80% filled the queue after ~7 minutes;
412 "texture picked by index changed after its upload" warnings across 8 logs.
Our own logs show the same warning. The report also notes DLSS Performance
texture corruption on that setup, which we did **not** observe here.

## PR `#2535` (open)

Correct `DepthEnable` default when a stream omits depth-stencil and has
`DSVFormat=UNKNOWN`. Candidate to reduce rejected PSOs and dropped draws.
