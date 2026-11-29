# Silver Dunes authored hazards validation - 2026-11-30

W5: the Silver Dunes (story level 1) hazard stand-ins are replaced with
authored engine geometry, matching the "crater lips" the level text
already names. No external art, no network resources; pure geometry and
materials in scripts/visuals/dunes_serpent.gd and dunes_crater.gd, same
authoring pattern as shadow_bolt.gd / eclipse_ring.gd.

- Tall (DODGE): a vermillion sand serpent - two sandy base coils, five
  tapering S-curve body segments, head with sandy snout and crest and
  two amber-glow eyes. Magenta body matches the DODGE action color.
  Keeps the tall envelope (1.4 x 2.5 x 1.2) and the level's sway meta.
- Low (JUMP): a crater pit - dark pit disc flush with the ground, raised
  amber lip (the JUMP action color), three ejecta stones resting on the
  ground. Keeps the low envelope (1.4 x 0.8 x 1.2) so a jumping player
  clears it visually as well as mechanically.

test_dunes_hazards.gd: 60 seeded spawns produce both kinds; serpent and
crater child geometry stays inside the collision envelopes; cue text and
cue color per kind are asserted; tall hurts at ground/jump/slide poses
in-lane, low hurts on the ground and clears on a jump (contact rules
unchanged). Full 85-suite regression green.

Pixels: seeded L1 captures (390x844) at hazard distances z=-38/-22/-10
before and after, plus a fixture frame with the serpent at z=-9 and the
crater at z=-7. After: the DODGE hazard reads as a coiled serpent with
head and crest, the JUMP hazard as a lipped crater; both match the dunes
palette and their cue colors. This is geometry replacement within
existing envelopes, not new mechanics; no difficulty or spawn change.
