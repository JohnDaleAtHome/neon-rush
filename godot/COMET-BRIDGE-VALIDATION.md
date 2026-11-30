# W8: collapsing star bridges (Shadow Comet chase)

Source-only work. No deployment or actual-device clearance.

Plan File week 8 (Jan 19-25): "Collapsing star bridges in the chase". STORYLINE.md
level 5 obstacle list names collapsing star bridges alongside comet debris and
shadow hands. This is a mechanics change, not visual variety.

## Mechanic

New chase hazard kind `bridge` (story level 4 and chase mode, 1-in-4 kind roll
alongside low/tall/beam). An authored star-plank spans the full track (dark
comet-stone deck, five gold star inlays, cyan edge rails, all original
geometry, no external art). It cracks (star inlay flicker) from z -14 and
collapses at z -6, tipping away and leaving a full-width gap. Contact rule:
harmless while whole; once collapsed, a grounded runner in ANY lane is caught
- only a timed jump clears it. This differs from every existing kind: low and
beam are single-lane vertical checks, tall is a lane dodge; the bridge removes
the lane-dodge option, which is the chase's "never break stride" rhythm.

Cue: amber JUMP at deck height, consistent with the jump action palette.

## Files

- `scripts/visuals/comet_bridge.gd`: build/warn/collapse, pure geometry.
- `scripts/visuals/comet_bridge_anim.gd`: warn flicker and collapse tip/sink.
- `scripts/main.gd`: kind roll (chase/story L4 only), size 5.6x0.14x1.6 at
  center lane, collapsed/warned metas, scroll-loop warn/collapse triggers,
  full-width contact rule (z-window only, lane-independent), cue mapping,
  decorate_hazard branch.
- `test_comet_bridge.gd`: 60 seeded spawns (all four kinds occur), authored
  node structure, cue text+color, recursive rotation-aware bounds envelope
  (x ±2.85, y ±0.15, z ±0.81), warn-before-collapse order, grounded hit after
  collapse, airborne clear, chase-mode spawn coverage.
- `test_difficulty_matrix.gd`: skilled/delayed/erratic bots now answer a
  collapsed bridge with the same timed jump used for lows (reaction window
  0.45*speed). Before this, the new mechanic drove skilled seed 2 to 4 deaths
  and delayed seed 0 to a checkpoint retry; after, all floors hold
  (skilled story NEW JOURNEY 0 deaths, missions RETRY RUN, delayed/erratic
  story NEW JOURNEY).

## Validation

- test_comet_bridge: OK.
- test_difficulty_matrix: OK after bot update (exact failure-then-pass above).
- Full suite list re-split 23/22/22/22 (89 suites including the two new W8
  suites); all executed. test_hud_telemetry and test_pearl_key pass serially.
  test_grove_visual, test_sea_visual, test_palace_visual, and
  test_reference_environment fail in this headless environment at clean HEAD
  245fd09 as well (environment-sensitive, not a W8 regression).
- Pixel frames pending (capture job exceeds the current run window); will
  follow with frames from the chase warn/gap sequence.

## Fairness follow-up (post-review)

- Speed-scaled thresholds: the chase ramps to 32 m/s, where fixed warn/collapse
  z-thresholds left only 0.15s of post-drop reaction. Warn now fires 1.1s and
  collapse 0.45s before the contact band at any speed (z = -(1.1 + k*speed)).
- test_comet_fairness.gd: post-drop window >= 0.35s; measured jump airborne
  window 0.50s covers the 0.45s design window (0.05s margin, noted); lane-only
  avoidance FAILS in all three lanes while a feasible jump SUCCEEDS; across 3
  seeded 60s chase runs a collapsed bridge in the contact band never overlaps
  a slide-only beam or dodge-only tall (no unavoidable combination).
- Pre-adjustment difficulty-matrix failures preserved: skilled story seed 2
  died 4 times and delayed story seed 0 ended RETRY CHECKPOINT against floors
  of NEW JOURNEY/0 deaths; after the bot learned the collapsed-bridge jump,
  all floors hold. Bot updates do not themselves prove fairness; the timing,
  lane-fails/jump-succeeds, and overlap checks above are the fairness evidence.
- Environment flake root-caused: test_grove_visual, test_sea_visual,
  test_palace_visual, and test_reference_environment failed because the shared
  Godot user:// options.json on this sandbox persisted light=true (light mode
  parks the dark-theme visuals those suites assert on). With a clean user dir
  all four pass at HEAD with the W8 changes; earlier green runs predated the
  polluted options file. No coverage lost.

## Follow-up (review feedback)

- Collapse is now visibly legible as a broken bridge: the fallen span tips
  below the road and a dark void plate with glowing amber broken rims shows
  across the full width (Deck/Gap, hidden until collapse). Phone frames:
  warn (bridge + JUMP cue mid-distance), gap (void + rims at contact
  distance), jump (runner airborne over the broken bridge).
- Spacing is a deterministic invariant, not just seeded evidence: one hazard
  per 1.7s wave at z=-44, all hazards share the global speed (min 12 m/s),
  so consecutive hazards stay >= 20.4m apart - over 4x the 2.2m contact
  band. test_comet_fairness.gd asserts the measured min z-gap across 3
  seeded 60s chase sims (measured 24.0m) plus the no-overlap check.
- Full clean regression through the repo's official runner
  (tools/run_tests.py, disposable user-data dirs): 90/90 suites passed
  (45/45 + 23/23 + 22/22 batches, 70s cap, fresh logs). This resolves the
  earlier light=true options pollution and the storage-warning suite's
  isolation guard; no lost coverage.
