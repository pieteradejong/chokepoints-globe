# Sessions

Newest first.

## 2026-11-14 (later) — published to the portfolio

On Pieter's "lets publish": `portfolio.md` set to `public: true`, and the GitHub description and
homepage set. The astropieter sync and its push are recorded in that repo's log.

## 2026-11-14 — ready for a hosted demo and a portfolio page

From the 2026-10-16 portfolio vet (workspace `TODO.md`): placeholder demo URL, missing preview
image, wrong `tools/check_land.py` path, no CI `tests` job.

- **Found and fixed a load-time crash.** `index.html` wrote to a missing `#r-bulk` and threw, so
  nothing after it ran: no controls, no clicks, no render loop. It had been there since the first
  commit. "Vessels" now counts both sea fleets. `test.sh` now checks every `getElementById` target;
  the check fails on the old file (`r-bulk`) and passes on the new one.
- Moved `check_land.py` to `tools/` and `chokepoints.md` to `docs/`. `./run.sh check` and
  `test.sh` run the check: `711 legs checked across 78 lanes, 0 crossing land`.
- Vercel: `vercel.json` + `scripts/vercel-build.sh` (DECISIONS #1), `ci.yml` with `tests` and `live`.
- `docs/preview.png`, taken with headless Chromium at 1200×630 with Hormuz closed; `og:image`/`twitter:card`.
- README demo URL, Layout and run commands; `deploying.md` brought in line (vendored three.js, the
  poster image, framing forbidden).
- `portfolio.md` staged with `public: false`.

Verified: `./test.sh` → `== all green`. With Pieter's OK: `vercel-project init` (check: all 7 ✓)
and push of `cc9e051`. Production serves that commit, with CI, security and live green and no page
errors. The evidence is in DECISIONS #1. Open: the GitHub description/homepage, Pieter's
`public: true`, and the three UX items (`TODO.md`).
