# Deploying

`index.html` is one file with no build step and one external dependency
(three.js r128 from cdnjs). That's deliberate — it means deployment is a copy
command, and it means the thing still works in five years when whatever
bundler you'd have used has been abandoned.

## The quickest path

Drop the file in any static host. All of these work with zero configuration:

```
# GitHub Pages — commit as index.html in a repo, enable Pages in settings
# Netlify — drag the file onto the dashboard
# Vercel — vercel deploy on a folder containing it
# Cloudflare Pages — same
# Your own server — it's a static file, serve it
```

Rename to `index.html` if it's the whole site, or keep the name and link to it
from your portfolio.

## Before you ship

**Add a poster image.** WebGL takes a moment to initialise, and social cards and
portfolio thumbnails need a static image regardless. Screenshot the globe with
the Hormuz closure active — the red stranded lanes read well at thumbnail size —
and add:

```html
<meta property="og:image" content="https://yoursite.com/preview.png">
<meta name="twitter:card" content="summary_large_image">
```

The `og:title` and `og:description` tags are already in the file.

## Embedding in a portfolio page

If your portfolio is its own site, an iframe is the clean way in:

```html
<iframe src="/index.html" title="Chokepoints"
        style="width:100%; aspect-ratio:16/10; border:0;"
        loading="lazy"></iframe>
```

`loading="lazy"` matters here. WebGL contexts are expensive, and browsers cap
how many can exist at once — if your portfolio has several canvas pieces on one
page, eager loading will silently kill the earliest ones.

## Performance notes

The heavy work is all at startup: point-in-polygon over ~29,000 grid positions
for the land stipple, then baking ~80 route polylines. That's roughly 150–300 ms
on a laptop, and it happens before the first frame, so the page looks blank
briefly. If that bothers you, the fix is to move the stipple test into a
`requestIdleCallback` and let the coastlines render first.

Runtime is cheap: ~2,100 vessels updated per frame with a binary search each,
one draw call per network, and the loop pauses entirely when the tab is hidden.
Pixel ratio is capped at 2, which keeps 4K displays from quietly quartering the
frame rate.

## What I'd fix if this is going in front of people

**Mobile is functional, not good.** The panel becomes a two-column strip at the
bottom and the card overlays it. It works, but a phone-first layout would put
the chokepoint list in a scrollable sheet and drop the vessel count to maybe 600.

**There's no deep link.** `?choke=hormuz&closed=1` would let you link straight to
the Hormuz closure from a portfolio caption or a post. That's about fifteen lines
— read the query string on load, call `showCard` and `applyClosure`. Worth doing
before you share it, because the closure state is the thing you'd want to point
at.

**No keyboard access to the pucks.** Everything else has focus styles, but
selecting a chokepoint is click-only. A list of chokepoint buttons in the panel
would fix both this and discoverability at once, and is probably the single
highest-value remaining change.

**Nothing tells a first-time visitor what to do** beyond one line of hint text.
The guided cold open — five camera moves with one sentence each, ending by
handing over control — is what I'd build next if this is a portfolio centrepiece.
Most people will not click a ring unprompted.

## If you split it up later

The single file is right for deployment but awkward past about 2,000 lines. The
natural seams, in the order they'd hurt least:

- `data/coastline.js` — the encoded Natural Earth rings, never edited by hand
- `data/lanes.js` — ports, waypoints, SEA, ENERGY, AIR
- `data/chokepoints.js` — CHOKE and the assessment rules
- `globe.js` — scene, geometry helpers, rendering
- `ui.js` — controls, card, closure state

Keep `tools/check_land.py` outside the deployed bundle and run it whenever lanes
change. It is the only thing standing between you and a container ship sailing
through Kazakhstan.
