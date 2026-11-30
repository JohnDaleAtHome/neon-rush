# Han-street worlds validation (plan week 10, Feb 2-8)

Plan unit: "Carry the approved Han-street look into both worlds; original or openly licensed art only."
Approval trail: Vic Nov 29 15:33:15 WhatsApp ("Implement this. Make progress daily."); parent: execute
continuously. Acceptance per plan: 4-size pixels. Status: INTERMEDIATE visual pass; final art acceptance
stays with the plan's later checkpoints, and human playability/fun remains unvalidated.

## What shipped

- **Silver Dunes**: two batched HanStreet MultiMeshes (8 authored houses per side, the same CC BY-SA
  house as the palace street) recede along both dune edges at x +/-9, grounded on the dune height
  function, slight alternating rotations, outside the running lane.
- **Cinnamon Grove**: two batched HanStreet blocks (6 houses per side at x +/-13) nestled behind the
  near trees, each on a dark ground pad so sloped terrain never shows floating corners.
- **W9 carry-over polish**: lantern footprints brightened and enlarged (emission 1.8 -> 2.6, pad/toe
  scale up) so the prints read against bright sand; still an intermediate visual implementation.
- **HUD compact-layout fix**: a visible story strip now restacks the message/progress labels in
  compact layouts too (the 844x390 acceptance pixels showed the intro line colliding with the hint
  line; fixed and re-captured).

## Validation

- New suite test_han_street_worlds.gd: two bounded batches per world, house counts (8/6), full
  authored topology (1000 faces), stored transforms (non-headless), all transformed house vertices
  finite and beyond |x| >= 4.2, grove pads outside the lane, Light mode omits both streets.
- Updated expectations with inline comments: test_dunes_visual landscape children 12 -> 14,
  test_grove_visual 66 -> 80 (two streets + twelve pads). test_story_voice wrap/stack assertions
  still pass after the compact restack change.
- Full regression, official runner only (tools/run_tests.py, official 4.7.2, --timeout 70, fresh
  isolated logs): **92/92 suites PASS** (30+31+31, logs /tmp/rw10_a,b,c).
- 4-size pixels captured and inspected (xvfb-run, real --resolution): 390x844, 1280x800, 844x390,
  360x640 for both worlds (w10-l2/l3-*.png). Houses read as a moonlit frontier street in the dunes
  and a village edge among trees in the grove; lane, cues, HUD and controls clear at all sizes.

## Explicitly not claimed

- Intermediate visual pass, not final campaign-art acceptance: repeated house models, no interior
  dressing, dunes houses stand on open sand. Art cost not re-measured for this pass (the palace
  study's measured tradeoff covers the same shared-mesh approach; no new performance claim).
- Footprint legibility improved, not declared final. Pearl-calm motion remains unproven from stills.
- Human playability and fun unvalidated; no deployment or device clearance (standing gate).

## Grove placement fix (post-review)

Parent review of the 1280x800 frame found the nearest right-hand tree passing through a house
roof. Grove house placement is now obstacle-aware: bind() records tree/rock world extents and
each house shifts outward until it clears every recorded extent at its depth; the suite asserts
every house clears every obstacle in x or z. Re-inspected at 1280x800 and 390x844: houses sit
behind the near trees on both sides, no intersections. Full regression 92/92 re-run
(30+31+31, logs /tmp/rw10_a,b,c). Still an intermediate visual pass.
