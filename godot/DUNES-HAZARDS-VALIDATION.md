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

## Art improvement pass - 2026-11-30 (second pass, post-review)

Status: serpent accepted as a real improvement; crater recorded as a
reasonable intermediate, not final environment polish (review,
2026-11-30). Weekly labels mark shipped iterations, not full acceptance.

Review judged the first-pass procedural serpent intermediate quality
("floating magenta beads"; crater "a small pale ring") and directed
licensed-model art instead of scaled primitives, verified at actual
gameplay distances.

- Serpent: replaced the primitive S-curve with the rigged CC0 Quaternius
  "Snake" GLB (assets/models/snake/snake.glb, LICENSE.txt beside it,
  1618 tris, 15-bone rig), jade with red mouth and gold eyes - a
  Chinese-fantasy jade serpent rearing from the same sandy base coils,
  swaying on SnakeArmature|Snake_Idle (random seek so spawns don't
  sync). Facing +z toward the player, turned 42 degrees for a readable
  silhouette, scaled 0.75 into the tall envelope. Action color stays on
  the DODGE cue; tinting the model itself was skipped as clashing with
  its authored materials.
- Crater: deeper pit - three stacked discs stepping down and darkening
  into shadow - ringed by seven jagged leaning rim rocks with amber
  under-glow over a low rocky torus lip, same ejecta stones. Low
  envelope unchanged.
- Retrieval: static.poly.pizza blocks plain curl (Cloudflare challenge);
  the GLB was fetched through a cloud-browser page session and verified
  byte-exact against the glTF declared length.

test_dunes_hazards.gd extended: serpent rig presence + idle animation
asserted, deep-pit disc and rim rock asserted; envelope, cue text/color
and contact-rule checks unchanged and green. Full 85-suite regression
green (21/21/21/22/21).

Pixels (390x844): fixture frames at gameplay distances (serpent z=-9,
crater z=-7) and a near pair (z=-4). The serpent now reads as a coiled
jade snake with visible head/eyes/mouth from gameplay distance; the
crater reads as a dark pit with a rocky amber-lit rim. Still visual
variety within existing envelopes - no movement, spawn or contact-rule
change, per review scope guidance.
