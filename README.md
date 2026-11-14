# Chokepoints

An interactive model of the sea and air networks that move physical goods, and
the fourteen narrow passages they run through. Click a chokepoint and close it:
lanes recolour by what happens to them, stranded vessels stop dead, and the
alternative route — if there is one — draws itself.

**[Live demo →](https://chokepoints-globe.vercel.app)**

![The globe with the Strait of Hormuz closed](docs/preview.png)

---

## The two things worth reading the code for

**Sea lanes are not great circles.** A geodesic from Shanghai to Rotterdam runs
through Siberia. So routes here are chains of named waypoints — real chokepoints
plus open-water markers — and only each *leg* between them is interpolated as a
great circle. The chokepoint list is the model; the arcs are just rendering.

```js
{ w:9, r:['shanghai','wp_eastchina','wp_taiwan','wp_schina','singapore',
          'wp_malaccaS','wp_malaccaN','wp_indw','wp_arabsea','wp_aden',
          'wp_babelmandeb','wp_redsea','wp_gubal','wp_gsuez','wp_suezN', ...] }
```

**And it's verified, not eyeballed.** `tools/check_land.py` samples every leg at
60 points and runs even-odd point-in-polygon against the same coastline the
browser renders. It caught 33 routes crossing land on the first pass — through
Sicily, Hispaniola, the Florida peninsula, Wilsons Promontory, the Brazilian
bulge. Current state:

```
$ python3 tools/check_land.py
711 legs checked across 78 lanes, 0 crossing land
```

Six corridors are whitelisted because at 110m resolution they genuinely *are*
land: Suez, Panama, Kiel, the Danish Straits, the Turkish Straits, the St
Lawrence.

## What the closure simulation shows

Each chokepoint carries a detour (or explicitly `null`), the ports only
reachable through it, and whether the detour is draft-limited. Closing one sorts
every affected lane into rerouted, delayed, or stranded, weighted by volume.

| Closed | Lanes | Rerouted | Delayed | Stranded |
|---|---|---|---|---|
| Hormuz | 8 | — | — | 100% |
| Turkish Straits | 5 | — | — | 100% |
| Lombok / Makassar | 5 | 8% | — | 92% |
| Danish Straits | 4 | 38% | — | 63% |
| Suez | 9 | — | 100% | — |
| Panama | 6 | — | 100% | — |
| Malacca | 11 | 93% | — | 7% |
| Dover | 15 | 100% | — | — |

None of that is hand-authored — it falls out of the lane data and three rules.
Malacca and Lombok come out near-mirrored: closing Malacca strands almost
nothing because Lombok absorbs the traffic, and closing Lombok strands 92%
because the capesizes and VLCCs that use it don't fit through Malacca. The
Danish Straits split is one flag doing a paragraph's work — Kiel is a real
alternative, but only for hulls the canal can take, so container feeders reroute
and tankers strand.

That distinction is the point of the whole project. Lane count measures volume;
what actually matters at a chokepoint is whether anything can substitute for it.

## Three networks, three logics

- **Containers** optimise for distance and schedule reliability. Suez versus the
  Cape is worth about ten days on Asia–Northwest Europe.
- **Energy and bulk** optimise for draft and politics. A laden capesize often
  physically cannot take the cheapest route, and its owner may be routing around
  a sanctions regime rather than around a landmass.
- **Air** is topology only. The corridors are real; the traffic is uniform,
  because there's no schedule data behind it.

## Running it

No build step. Open `index.html`, or serve the directory:

```
./run.sh            # http://localhost:8000
./run.sh check      # the land-crossing check
./test.sh           # everything CI runs
```

three.js r128 is vendored in `vendor/`, so there are no network dependencies and
it works offline. Production is Vercel; how it deploys is in `deploying.md`.

## Layout

```
index.html                the whole app — scene, data, UI
vendor/three.min.js       r128, vendored deliberately
docs/chokepoints.md       why each passage matters, and current status
docs/preview.png          og:image and the README picture
tools/check_land.py       run after touching any lane
scripts/vercel-build.sh   Vercel build: copies the site to dist/, stamps the commit
```

The single file is right for deployment and awkward past ~2,000 lines. The
natural seams, in the order they'd hurt least to split: coastline data, lane
data, chokepoint data, rendering, UI.

## Data and honesty

Real: the coastline (Natural Earth 110m, Douglas–Peucker simplified to 2,134
points, delta-encoded to ~15KB inline), the port and hub coordinates, the
chokepoint geography, and the routing structure.

Not real: the vessels. There's no AIS feed and no flight schedule data. Lane
weights are order-of-magnitude judgements about corridor traffic, not measured
TEU or tonne-miles — they drive line brightness and vessel allocation, and they
should not be cited. Status figures in `docs/chokepoints.md` are current as of
August 2026 and will go stale; the structural claims won't.

Known distortions are listed at the end of `docs/chokepoints.md`. The largest:
Hormuz reads as comparable to Malacca by lane count, and it isn't remotely.

## Credits

Coastline data from [Natural Earth](https://www.naturalearthdata.com/) (public
domain). Rendering with [three.js](https://threejs.org/) (MIT, license included
in `vendor/`).
