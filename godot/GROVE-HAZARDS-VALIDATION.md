# Cinnamon Grove authored hazards validation - 2026-11-30

Status: INTERMEDIATE visual replacement, not final visual quality (review,
2026-11-30: "the branch reads mostly as a small crossbar at approach
distance"). The weekly label marks a shipped iteration, not full
acceptance; final art quality remains open for a later polish pass.

W6: the Cinnamon Grove (story level 2) hazard stand-ins are replaced with
authored engine geometry. Level 2 spawns only beam and low kinds, so the
plan's "swinging crystal branches and icy slides" map to those two:
the branch is the SLIDE beam, the icy slide is the JUMP low. No external
art; pure geometry and materials in scripts/visuals/grove_branch.gd and
grove_ice.gd, same authoring pattern as the dunes hazards.

- Beam (SLIDE): two cinnamon trunk posts carry a gnarled bough across
  the lane; a thin frost rime ridge runs along its top, five small
  crystal chips stud the rime, and four frost-cyan crystal pods hang
  below, swinging a few degrees on grove_pod_swing.gd (visual only,
  rotation inside the envelope; collision rule untouched). Cyan crystals
  echo the SLIDE action color, which stays on the cue.
- Low (JUMP): a frozen slick - flat glassy sheet, glazed icy lip,
  three jagged pressure-ridge shards. Keeps the low envelope
  (1.4 x 0.8 x 1.2) so a jumping player clears it.

test_grove_hazards.gd: 60 seeded spawns produce both kinds; rotation-aware
per-child mesh bounds stay inside the collision envelopes (pods sampled
across swing poses); cue text and color per kind asserted; beam hurts
standing and clears on a slide, low hurts on the ground and clears on a
jump (contact rules unchanged). Full regression green: 86 suites
(21/21/22/21 batches plus the new grove suite).

Pixels: seeded L2 captures (390x844) at gameplay distances (branch z=-9,
ice z=-7) and a near pair (z=-4). The branch reads as a frosted bough
with glowing crystals under a clear SLIDE cue; the slick reads as ice
with a glazed lip under JUMP. Visual variety within existing envelopes -
no movement, spawn or contact-rule change.
