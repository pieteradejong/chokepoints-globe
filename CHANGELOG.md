# Changelog

All notable changes to this project. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Vercel deploy: `vercel.json` runs `scripts/vercel-build.sh`, which ships only `index.html`,
  `vendor/` and the preview image and stamps `<meta name="build-commit">` (`docs/DECISIONS.md` #1).
  Security headers and a CSP with no third-party origins.
- `ci.yml`: a `tests` job (`./test.sh`, which Vercel's Deployment Checks wait for) and a `live` job.
- `docs/preview.png` (1200×630, Hormuz closed) as `og:image`, with `twitter:card`.
- `test.sh` runs the land-crossing check instead of only compiling it, builds into a temp dir,
  and fails when a `getElementById` names an id that `index.html` never defines.
- `portfolio.md`, with `public: false`.

### Changed
- `check_land.py` moved to `tools/` and `chokepoints.md` to `docs/`, where the README and the
  script's own path logic expected them; `./run.sh check` works again.
- `test.sh` runs on the verbose runner (dotfiles D111): preamble, [n/N] steps, last output lines, state emoji; `-v` streams (default under CI), `-q`, `--list`, `<step>`, `NO_EMOJI=1`.

### Fixed
- The page stopped at load: the script wrote to a missing `#r-bulk` element and threw, so the
  controls, chokepoint clicks and render loop never started. The "Vessels" readout now counts
  both sea fleets (container and bulk, 1,400).
