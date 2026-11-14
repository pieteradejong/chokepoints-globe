# Decisions

Append-only. An entry is owed when a choice closes off an alternative someone could reasonably
reopen. Supersede an entry with a new one that links back; never edit one in place.

## 1. Deploy through a small build script, not by serving the repo root

**Date:** 2026-11-14
**Context:** The site is one static `index.html` plus `vendor/`, so Vercel could serve the repo
root with no configuration (`deploying.md` § The quickest path). The workspace deploy pipeline
(dotfiles `docs/deploy-pipeline.md` §3) needs `<meta name="build-commit">` with the deployed SHA so
CI's `live` job can tell that production serves the pushed commit. Serving the root would also
publish `tools/check_land.py`, the notes and `portfolio.md`.
**Decision:** `vercel.json` runs `scripts/vercel-build.sh`. The script copies `index.html`,
`vendor/` and `docs/preview.png` into `dist/` and stamps `VERCEL_GIT_COMMIT_SHA` after `<head>`.
`test.sh` runs the same script into a temp dir and fails if the tag is missing or `dist/` holds
anything else. Rejected: zero-config root serving (no commit stamp, publishes `tools/`); a
committed placeholder replaced at build time (the local file would carry a fake SHA); a bundler
(the point of the single file is that it has none). The production headers forbid framing
(`frame-ancestors 'none'`), so the portfolio links to the demo instead of embedding it.
**Verified:** PARTIAL. Locally `./test.sh` printed `dist/ holds only: index.html preview.png vendor`
and `== all green`, with the build stamped for the HEAD commit. Production is NOT YET checked:
`curl -s https://chokepoints-globe.vercel.app | grep build-commit` should match the pushed SHA,
and `curl -sI …/tools/check_land.py` should return 404 (`TODO.md`).
