#!/usr/bin/env python3
"""Check that no sea lane crosses land.

Every leg of every lane is sampled at 60 points and tested with an even-odd
point-in-polygon against the same Natural Earth 110m coastline the browser
renders, so this validates what is actually on screen rather than a separate
copy of the data.

Six corridors are whitelisted because at 110m resolution they genuinely are
land, or are narrower than the data can represent: Suez, Panama, Kiel, the
Danish Straits, the Turkish Straits and the St Lawrence Seaway.

Run it from the repo root after touching any lane:

    python3 tools/check_land.py

Exits non-zero if anything crosses. It caught 33 bad legs on the first pass,
including routes through Sicily, Hispaniola, the Florida peninsula, Wilsons
Promontory and the Brazilian bulge.
"""
import json
import math
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HTML = ROOT / "index.html"
SAMPLES = 60
PORT_TOLERANCE = 2.0  # degrees; every port is "inland" at 110m


def load():
    """Pull the live data straight out of the page so the two can't drift."""
    script = re.findall(r"<script>(.*?)</script>", HTML.read_text(), re.S)[-1]
    head = script[: script.index("GEOMETRY HELPERS")]
    head = head[head.index("const P =") :]
    head = head[: head.rfind("/*")]
    js = head + "; return JSON.stringify({P: P, SEA: SEA, ENERGY: ENERGY});"
    out = subprocess.run(
        ["node", "-e", "console.log(new Function(%s)())" % json.dumps(js)],
        capture_output=True, text=True, check=True,
    )
    data = json.loads(out.stdout)
    lanes = [l["r"] for l in data["SEA"]] + [l["r"] for l in data["ENERGY"]]
    coast = json.loads(re.search(r"const COAST_Q=(\[.*?\]);", HTML.read_text(), re.S).group(1))
    return data["P"], lanes, coast


def rings_from(coast):
    """Delta-decode the quantised coastline into (lat, lon) rings."""
    rings = []
    for flat in coast:
        x = y = 0
        ring = []
        for i in range(0, len(flat), 2):
            x += flat[i]
            y += flat[i + 1]
            ring.append((y / 20.0, x / 20.0))
        rings.append(ring)
    boxes = [
        (min(p[1] for p in r), max(p[1] for p in r), min(p[0] for p in r), max(p[0] for p in r))
        for r in rings
    ]
    return rings, boxes


def inside(lat, lon, rings, boxes):
    hits = 0
    for ring, box in zip(rings, boxes):
        if lon < box[0] or lon > box[1] or lat < box[2] or lat > box[3]:
            continue
        n = len(ring)
        j = n - 1
        for i in range(n):
            yi, xi = ring[i]
            yj, xj = ring[j]
            if (yi > lat) != (yj > lat) and lon < (xj - xi) * (lat - yi) / (yj - yi) + xi:
                hits ^= 1
            j = i
    return hits == 1


def dug(lat, lon):
    """Corridors that are land at 110m, or too narrow for the data to show."""
    return (
        (26 < lat < 32 and 31 < lon < 35)              # Suez and Gulf of Suez
        or (8.0 < lat < 10.2 and -80.5 < lon < -78.8)  # Panama
        or (53.7 < lat < 54.8 and 8.4 < lon < 10.6)    # Kiel Canal
        or (54.5 < lat < 57.3 and 10.2 < lon < 13.3)   # Danish Straits
        or (39.8 < lat < 41.4 and 25.9 < lon < 29.7)   # Bosphorus and Dardanelles
        or (45 < lat < 50 and -74.5 < lon < -64)       # St Lawrence Seaway
    )


def slerp(a, b, t):
    la1, lo1 = math.radians(a[0]), math.radians(a[1])
    la2, lo2 = math.radians(b[0]), math.radians(b[1])
    d = 2 * math.asin(math.sqrt(
        math.sin((la2 - la1) / 2) ** 2
        + math.cos(la1) * math.cos(la2) * math.sin((lo2 - lo1) / 2) ** 2
    ))
    if d == 0:
        return a
    p, q = math.sin((1 - t) * d) / math.sin(d), math.sin(t * d) / math.sin(d)
    x = p * math.cos(la1) * math.cos(lo1) + q * math.cos(la2) * math.cos(lo2)
    y = p * math.cos(la1) * math.sin(lo1) + q * math.cos(la2) * math.sin(lo2)
    z = p * math.sin(la1) + q * math.sin(la2)
    return math.degrees(math.atan2(z, math.hypot(x, y))), math.degrees(math.atan2(y, x))


def main():
    P, lanes, coast = load()
    rings, boxes = rings_from(coast)
    ports = [(v[0], v[1]) for k, v in P.items() if not k.startswith("wp_")]

    def near_port(lat, lon):
        return any(
            abs(lat - a) < PORT_TOLERANCE and abs(lon - b) < PORT_TOLERANCE
            for a, b in ports
        )

    bad = {}
    for chain in lanes:
        for j in range(len(chain) - 1):
            a, b = P[chain[j]], P[chain[j + 1]]
            leg = "%s -> %s" % (chain[j], chain[j + 1])
            if leg in bad:
                continue
            for step in range(1, SAMPLES):
                lat, lon = slerp(a, b, step / SAMPLES)
                if inside(lat, lon, rings, boxes) and not near_port(lat, lon) and not dug(lat, lon):
                    bad[leg] = (round(lat, 1), round(lon, 1))
                    break

    for leg, at in sorted(bad.items()):
        print("crosses land: %-46s first at %s" % (leg, at))
    print("%d legs checked across %d lanes, %d crossing land"
          % (sum(len(c) - 1 for c in lanes), len(lanes), len(bad)))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
