# TODO

- [x] Push `main` and run `vercel-project init` (waiting on Pieter's OK), then verify production:
      `curl -s https://chokepoints-globe.vercel.app | grep build-commit` matches the pushed SHA,
      `curl -sI https://chokepoints-globe.vercel.app/tools/check_land.py` is 404, the globe runs
      with no console or CSP errors, and `tests`, `security` and `live` are green. Closes
      `docs/DECISIONS.md` #1's `NOT YET` half — 2026-11-14. **Done 2026-11-14**, `cc9e051` live; evidence in #1.
- [x] After the deploy: `gh repo edit pieteradejong/chokepoints-globe --description … --homepage
      https://chokepoints-globe.vercel.app` (a settings change, so confirm first) — 2026-11-14.
      Done 2026-11-14 on "lets publish"; `gh repo view --json description,homepageUrl` reads both back.
- [x] Pieter: read `portfolio.md` and flip `public: true` to list it; the Monday sync then opens
      the astropieter PR — 2026-11-14
- [ ] Deep link `?choke=hormuz&closed=1`, so a caption can point at a closure (`deploying.md`
      § What I'd fix) — 2026-11-14
- [ ] Keyboard access to the chokepoints: a button list in the panel (`deploying.md` § What I'd fix) — 2026-11-14
- [ ] Phone layout: chokepoint list in a scrollable sheet, fewer vessels (`deploying.md` § What I'd fix) — 2026-11-14
