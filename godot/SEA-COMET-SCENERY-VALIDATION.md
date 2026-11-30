# Sea and Comet scenery validation (plan week 11, Feb 9-15)

Plan unit: "Same treatment, including the Comet coherence fix so the celestial chase still
belongs to the Chinese-fantasy world." Approval trail: Vic Nov 29 15:33:15 WhatsApp
("Implement this. Make progress daily."); parent: execute continuously. Acceptance per plan:
4-size pixels. Status: INTERMEDIATE visual pass; human playability/fun unvalidated.

## What shipped

- **Storm Sea Han-street**: two batched HanStreet MultiMeshes (6 authored CC BY-SA houses per
  side) stand on stilts just above the waterline beside the stone causeway - a quiet moonlit
  fishing village. Placement is obstacle-aware (bind records rock world extents; each house
  shifts outward until clear), learned from the grove tree/roof review finding.
- **Shadow Comet coherence fix**: the celestial chase now crosses the shattered star-bridge
  home - eight broken bridge-pylon ruins (two columns, snapped lintel, slipped capstone in
  lifted comet-violet stone with a faint glow) stand on the fractured plates, and twelve warm
  lantern embers drift along the route. The shadow comet keeps its identity (violet stone,
  fractured plates, moons) but now visibly belongs to the same Chinese-fantasy world as the
  star-bridge hazard and the palace.
- **HUD contrast nit (parent review)**: story/hint/progress text now sits on a quiet
  semi-transparent backing panel while running, so centered text stays readable over busy
  scenery (the 844x390 grove nit). Panel hides when no such text shows.

## Validation

- test_han_street_worlds.gd extended: sea batch counts (6/side), rock clearance for every
  house, forty-eight stilts outside the lane; comet ruins (8) and embers (12) outside the
  lane; world isolation; Light mode omits sea/comet scenery and comet Light keeps only the
  14 plates.
- Updated expectations with inline comments: test_sea_visual children 10 -> 60 (stilt
  exemption for the water-mesh and lane checks; MultiMesh blocks exempt from the position
  check), test_comet_visual 27 -> 47, test_sea_light 10 -> 60. Pre-adjustment failures
  preserved in git history (first W11 run: ruins/embers name-suffix misses and sea position
  check on MultiMesh origins, fixed via metas and a MultiMesh exemption).
- Full regression, official runner only (tools/run_tests.py, official 4.7.2, --timeout 70,
  fresh isolated logs): **92/92 suites PASS** (30+31+28+1+3; batch C was re-split after a
  120s harness wall-clock cap, logs /tmp/rw11_a,b,c,c2,c3).
- 4-size pixels captured via xvfb-run at real --resolution and inspected: 390x844, 1280x800,
  844x390, 360x640 for Sea and Comet, plus the grove backing-panel view (w11-*.png). Comet
  ruin tone was iterated once after the first capture showed the ruins unreadably dark.

## Explicitly not claimed

- Intermediate visual pass: repeated house models on simple stilts, ruins are stylized boxes,
  embers are static sprites with no drift animation. No new performance measurement this pass.
- Comet coherence is improved, not declared final; the celestial world's identity still
  differs from the surface worlds by design (story: the Guardian's shadow).
- Human playability/fun unvalidated; no deployment or device clearance (standing gate).

## W11 repair pass (Nov 30, review findings)
- Sea: houses staggered in x (10.4/12.8) with 32 m z-spacing; placement is now
  obstacle-aware AND neighbor-aware. Conflict check is true AABB overlap
  (center distance vs summed half-extents) in both x and z; houses slide along
  the street (+-8/16/24 m) before any outward push, fixing runaway placements
  (x=-51, x=95) caused by ignoring x-overlap. Stilts grounded: 0.32x1.5x0.32
  posts at y=0.1 reach the water; house base 0.75.
- Comet: nearest plates scaled (1.0, 0.55, 0.62) and sunk to y=-1.2 (x never
  scaled toward the lane); twelve lantern embers enlarged (r 0.24/0.30,
  energy 3.2) and repositioned into view at y 1.0-3.0.
- test_han_street_worlds.gd: rock/tree clearance predicate corrected to AABB
  separation (old ray formula wrongly flagged far-from-lane rocks).
- Frames: w11r2-l4/l5 inspected at all four sizes (390x844, 1280x800, 844x390,
  360x640): houses separated, stilts grounded, foreground slabs reduced with
  route edge readable, embers visible at gameplay camera. One transient
  observation: in a first 360x640 comet capture a DODGE cue label clipped the
  left viewport edge (hazard near the edge lane); a second capture at a
  different moment shows all cue labels fully on-screen. Cue-label clamping at
  ultra-narrow widths is a candidate polish item, not a scenery defect.
- Suites: full 92/92 pass via tools/run_tests.py (30+31+31, fresh logs).
