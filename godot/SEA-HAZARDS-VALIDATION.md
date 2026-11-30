# Storm Sea authored hazards validation - 2026-11-30

Status: INTERMEDIATE visual replacement, not final visual quality (per the
2026-11-30 review convention: weekly labels mark shipped iterations, not
full acceptance).

W7: the Storm Sea (story level 3) hazard stand-ins are replaced with
authored engine geometry. Level 3 spawns only beam and low kinds, so the
plan's "whirlpools and lightning gates" map to those two: the lightning
gate is the SLIDE beam, the whirlpool is the JUMP low (replacing the
plain cyan wave box). No external art; pure geometry and materials in
scripts/visuals/sea_gate.gd and sea_whirlpool.gd.

- Beam (SLIDE): two storm-dark posts with glowing rod tips carry a
  zigzag violet-white lightning arc; the arc flickers (emission pulse
  plus a 0.06s blink per 1.7s cycle; sea_arc_flicker.gd, visual only,
  cached material + far-distance skip so per-frame cost stays
  negligible). Cyan tips keep the gate readable during blinks.
- Low (JUMP): a whirlpool - three dark water rings with elongated foam
  streaks spinning at different rates around a dark central funnel
  (sea_ring_spin.gd, visual rotation only, inside the envelope), plus
  two spray flecks. Contact rule unchanged: hurts on the ground,
  cleared by a jump.

test_sea_hazards.gd: 60 seeded spawns produce both kinds; recursive
rotation-aware mesh bounds (nested ring/arc children included) stay
inside the collision envelopes; cue text and color per kind asserted;
beam hurts standing and clears on a slide, low hurts on the ground and
clears on a jump (contact rules unchanged). Full regression green:
87 suites (21/21/22/21 batches + grove and sea suites).

Regression note: test_difficulty_matrix.gd hit the 30s batch cap.
Baseline versus changed timing, measured on the same sandbox:
without the sea changes (git stash) 45.3s; with them 45.9s, and 44.9s
after the flicker caching/far-skip optimization. No measurable
sea-visuals cost; the suite simply needs ~45s here now, so batch runs
use a 70s per-suite cap as margin. Raising the cap is not performance
validation - the baseline/changed pair above is the evidence.

Suite accounting (corrected after review): the full list is 87 unique
suites. The W7 regression first ran 86 of them (85 stale batch files
plus the new sea suite; grove was not re-run). A clean re-split
(22/21/22/22 = 87) re-ran all 87 green, including grove and sea.

Pixels: seeded L3 captures (390x844) at gameplay distances (gate z=-9,
whirlpool z=-7) and a near pair (z=-4). The gate reads as glowing posts
with a crackling arc under SLIDE; the whirlpool reads as swirling foam
streaks around a dark funnel under JUMP. Visual variety within existing
envelopes - no movement, spawn or contact-rule change.
