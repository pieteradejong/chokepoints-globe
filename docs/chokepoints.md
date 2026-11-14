# Chokepoints

Companion notes to `trade-lanes.html`. Every waypoint prefixed `wp_` in that file
is a real place; this explains which ones carry weight and why.

Status figures are current as of late August 2026 and will go stale. Structural
claims — geography, why a passage exists, what breaks if it closes — will not.
I've flagged which is which.

---

## How to read the model

Three networks, three different logics.

**Container lanes (teal)** optimise for distance and schedule reliability. A
container line runs a fixed weekly rotation; every extra day is a ship it has to
add to the loop. Suez vs. Cape of Good Hope is worth roughly 10 days on
Asia–Northwest Europe, which is why containers were the segment most distorted
by the Red Sea diversions.

**Energy and bulk lanes (gold)** optimise for draft and politics. A capesize ore
carrier or a VLCC often physically cannot use the cheapest route — it doesn't fit
— and its owner may be routing around a sanctions regime rather than around a
landmass. This is why Lombok exists as a lane at all, and why Russian crude takes
absurd detours.

**Air corridors (ember)** are great circles with an altitude bump. They're
uniform-weight in the model because I have no schedule data; treat the air layer
as topology, not traffic.

Line brightness encodes relative volume. The weights are order-of-magnitude
judgements, not measured TEU or tonne-miles. Don't cite them.

---

## Canals

### Suez
**Geography.** 193 km of dug canal joining the Mediterranean to the Red Sea via
the Gulf of Suez. No locks — it's a sea-level ditch. Single-lane over much of its
length, which is why the *Ever Given* grounding in 2021 stopped everything.

**Why it matters.** It removes the entire African continent from the
Asia–Europe voyage. Roughly 3,000 nautical miles and about 10 days versus the
Cape route. Egypt collects the toll, and canal revenue is one of its main sources
of foreign currency — $4.67bn in FY 2025/26, which makes the canal a
fiscal instrument as much as a waterway.

**Current status.** Still recovering from the post-2023 Red Sea diversions.
Suez transits between 20 July and 16 August 2026 were 1,088, against a
January–mid-June four-week average of 946 — about a 14% increase, driven by
containerships and LNG carriers returning. Maersk said in mid-August that
roughly a third of its normal canal traffic was back, covering four of thirteen
services. Not normal, but no longer abandoned.

**Failure mode.** Blockage or war risk pushes Asia–Europe onto the Cape, which
absorbs enormous fleet capacity — the diversion effectively hid two years of
containership overcapacity. Reopening releases that capacity and pushes rates
down, which is why carriers returned cautiously rather than all at once.

### Panama
**Geography.** Locks, not a ditch. Vessels are lifted 26 m to Gatún Lake and back
down. Every transit spends millions of gallons of *fresh* water, which is drawn
from rainfall in the canal watershed and never returned.

**Why it matters.** It's the Asia–US East Coast alternative to the
Suez/all-water route and the only practical link between the Pacific and
Caribbean basins short of Cape Horn. It carries roughly 5% of global maritime
commerce — crude, LPG, LNG, dry bulk and containers.

**Current status.** This is the interesting one. Gatún recovered from the
catastrophic 2023–24 drought — it hit 88.9 ft in early 2026, near maximum — but
El Niño returned. Rainfall across the watershed was 34% below average for
May–August 2026 and inflows 44% below; Gatún stood at 84.1 ft on 21 August.
The canal authority is capping daily transits at nine Neopanamax and 25
Panamax slots from 4 September, with the Panamax figure dropping to 23 on 15
September, against an average of about 35 daily transits through June.

**Failure mode.** Unique among the chokepoints here: Panama is constrained by
*weather*, not geopolitics. Draft restrictions bite before transit caps do — a
Neopanamax vessel limited to 48 ft can't load to capacity, so the canal stays
"open" while the tonnage moving through it falls. The authority has warned
that the 2026–2027 El Niño could reduce inflows further ahead of the January–April
2027 dry season.

### Kiel
**Geography.** 98 km across the base of Jutland, connecting the North Sea to the
Baltic. Locked at both ends.

**Why it matters.** Saves roughly 250 nautical miles versus rounding Skagen, and
more importantly avoids the Skagerrak in bad weather. By vessel count it's one of
the most transited artificial waterways in the world, but the ships are small —
feeders, coasters, bulkers — so its share of tonnage is modest. In the model it
carries a single Hamburg–Gdańsk feeder lane, which is about right proportionally.

**Failure mode.** Low. Traffic reroutes around Denmark at moderate cost. Kiel is
a convenience, not a dependency — the opposite of Suez.

### St Lawrence Seaway
**Geography.** Locks and dredged channel from the Gulf of St Lawrence to Lake
Ontario and beyond, seasonal — it closes for winter ice.

**Why it matters.** It's the only way ocean vessels reach the industrial and
agricultural interior of North America. Grain out, iron ore and steel in. Volume
is small next to any ocean corridor, and the locks cap vessel size at
"Seawaymax," well below Panamax.

**Failure mode.** Regionally serious, globally negligible. Cargo shifts to rail
and to East Coast ports. Included in the model for completeness rather than
consequence.

---

## Straits that are genuinely irreplaceable

### Hormuz
**Geography.** 33 km wide at the narrowest, with the shipping lanes running
through Omani territorial water. Iran holds the northern shore.

**Why it matters.** It is the single most concentrated energy chokepoint on
Earth: roughly a fifth of global oil consumption and a large share of LNG passes
through it, with Qatari LNG having no alternative route whatsoever. Saudi Arabia
has the East-West pipeline to the Red Sea and the UAE has the Fujairah line, but
combined bypass capacity covers only a fraction of normal flow.

**Failure mode.** There is no reroute. Closure isn't a delay, it's a supply
shock. This is the chokepoint where the model's geometry most understates
reality — eight lanes look comparable to Malacca's eleven, but the substitutability
is completely different.

### Malacca
**Geography.** Roughly 2.8 km wide at the Phillips Channel near Singapore, and
shallow — about 25 m controlling depth.

**Why it matters.** The shortest sea route between the Indian Ocean and the
Pacific, carrying most Gulf crude bound for China, Japan and Korea plus a large
share of Asia–Europe container traffic. Tens of thousands of transits a year.
Singapore's entire economic position is built on sitting at the eastern end.

**Failure mode.** Partially substitutable — see Lombok below — at a cost of
several days and a longer voyage. That partial substitutability is exactly why
Lombok and Makassar are in the model.

### Bab-el-Mandeb
**Geography.** 29 km wide between Djibouti and Yemen, the southern gate of the
Red Sea. Suez is worthless without it.

**Why it matters.** It's the failure point that made Suez traffic collapse from
late 2023 — the canal itself was never blocked, the approach was. Its status is
determined by whoever controls the Yemeni coast, which is a fundamentally
different kind of risk from a grounded ship or a drought.

**Current status.** Bab-el-Mandeb traffic remains below pre-crisis levels: at
least 252 transits in a week in mid-August 2026, against a six-month
pre-blockade average of 296 weekly. Crude tanker transits in particular remain
subdued, and some owners still avoid Saudi Red Sea port calls, with tankers
loading at Yanbu while running dark and then exiting via Suez.

### Turkish Straits (Bosphorus and Dardanelles)
**Geography.** Two straits and the Sea of Marmara between them, about 200
nautical miles end to end. The Bosphorus is under 700 m wide at its narrowest,
runs through the middle of a city of 15 million, and has turns requiring 70–80°
of helm. Governed by the Montreux Convention, which guarantees commercial
passage in peacetime and limits warship transits.

**Why it matters.** It is the *only* maritime exit from the Black Sea. Ukrainian
and Russian grain, Caspian crude routed through Novorossiysk, Black Sea steel —
all of it passes here or doesn't move by sea at all. Turkish Ministry of
Transport figures put first-half 2026 transits at 40,218 across both straits —
19,277 through the Bosphorus and 20,941 through the Dardanelles — slightly down
from 40,988 in the same period of 2025.

**Why it's different.** Turkey doesn't need to close the straits to affect
markets; permitting timelines do the work. In early August 2026 Turkey withheld
or slowed transit permits for vessels bound for Novorossiysk and for Ukrainian
ports following drone attacks that wounded Turkish nationals on Turkish-owned
ships, and transits resumed a few days later. A chokepoint with a dial on it
rather than a switch.

**Failure mode.** Total for Black Sea trade. There is no alternative — only rail,
Danube barge, and road through Romania and Poland, all of which have far lower
capacity.

### Danish Straits
**Geography.** Three passages — the Øresund, the Great Belt, the Little Belt —
between the North Sea and the Baltic. Shallow, narrow, near populated coasts, and
pilotage waters. Free passage is guaranteed by the Copenhagen Convention of 1857,
which is why Denmark cannot simply stop ships it dislikes.

**Why it matters.** Everything entering or leaving the Baltic by sea goes
through here: nine littoral states' trade, and above all Russian crude from
Primorsk and Ust-Luga. The EIA measured about 3.2 million barrels a day in 2016;
post-2022 estimates run higher but are analyst figures, not measurements — treat
them as estimates.

**Current status.** The straits have become the main observation post for the
Russian "shadow fleet." Denmark's maritime authority recorded 292 voyages by
EU-sanctioned tankers in Danish waters in 2025. One industry estimate puts
shadow-fleet transits at around 175 a month, on vessels averaging 17 years old,
frequently with AIS switched off or falsified and with insurance far short of
spill-scale liability. That last figure is a trade-press estimate; the Danish
official count is firmer.

**Failure mode.** Not closure — treaty forbids it. The real risk is a grounding
or collision by an uninsured tanker in confined water, which would be an
environmental catastrophe with no solvent party to bill.

---

## Straits that exist because ships are too big

### Lombok and Makassar
**Geography.** Lombok Strait runs between Bali and Lombok, roughly 250 m deep.
Makassar Strait runs north between Borneo and Sulawesi into the Celebes Sea.

**Why it matters.** Malacca's ~25 m controlling depth excludes fully laden
capesize bulkers and the largest VLCCs. Those ships go around: south of Java,
north through Lombok, up Makassar, into the Celebes Sea and on to China, Japan
and Korea. This is the route Australian iron ore from Port Hedland and Brazilian
ore from Ponta da Madeira actually take. It adds a few days and it is not
optional for those hulls.

**In the model.** Five lanes, all in the energy and bulk network, none in the
container network — which is the correct asymmetry. Container ships fit through
Malacca; ore carriers don't.

**Failure mode.** Indonesia has periodically asserted that these are
archipelagic sea lanes under its control. If Lombok closed, the deep-draft trades
would have to route south of Australia — a very expensive detour.

### Torres Strait
**Geography.** Shallow, reef-strewn water between Cape York and Papua New Guinea.
Compulsory pilotage. Genuinely dangerous.

**Why it matters.** Shortcut from Australia's east coast to Asia, avoiding the
long way around PNG. Used by coal and bulk traffic out of Queensland and NSW.
Modest volume, real navigational hazard.

**Failure mode.** Low. It's a shortcut, not a dependency — traffic reroutes east
of PNG at a cost of days.

---

## Capes: the routes that exist when chokepoints fail

### Cape of Good Hope
Not a chokepoint — the opposite. It's the always-available alternative that makes
Suez optional and expensive rather than mandatory. Its existence is the reason
the Red Sea crisis was a cost shock rather than a supply shock. The model keeps a
Cape lane running alongside the Suez lanes for exactly this reason.

### Cape Horn
The equivalent for Panama, and much worse: brutal weather, far south, adds weeks.
Effectively a last resort. One lane in the model, which overstates its use.

---

## What the model still gets wrong

- **Hormuz is visually understated.** Lane count doesn't capture the absence of
  alternatives. A proper model would weight by substitutability, not volume.
- **Air is unweighted.** Uniform density across all 148 corridors. Real traffic
  is far more concentrated on North Atlantic and intra-Asia routes.
- **No Arctic route.** The Northern Sea Route is absent. Growing, seasonal,
  strategically interesting, and I left it out.
- **No pipelines.** Several chokepoints have partial land bypasses — SUMED, the
  East-West pipeline, ESPO to Kozmino. Modelling only sea routes overstates
  maritime dependence for crude specifically.
- **Vehicles bounce at lane ends.** Traffic is symmetric in both directions.
  Real trade is not — the Asia–US Pacific corridor is famously imbalanced, with
  a large share of eastbound boxes returning empty.
- **Weights are judgement, not data.** They encode relative order of magnitude.
  If you want real numbers, UNCTAD, Clarksons and the EIA chokepoint series are
  the places to go.

---

## Validation

Sea routes are checked offline, not eyeballed. Every leg is sampled at 60 points
and tested with even-odd point-in-polygon against the same Natural Earth 110m
coastline the browser renders. Current result: zero crossings, excluding six
whitelisted corridors that genuinely *are* land or sub-resolution water at 110m —
Suez, Panama, Kiel, the Danish Straits, the Turkish Straits and the St Lawrence.

If you add a lane, rerun the check. It caught 33 errors on the first pass,
including routes through Sicily, Hispaniola, the Florida peninsula, Wilsons
Promontory and the Brazilian bulge.
