# Guardian eclipse rings

Checked November 29, 2026. Source checkpoint only, not deployed.

## Change

The Guardian fight gains its second authored mechanic: eclipse rings. Every
third closed shield window from the third window on, the Guardian telegraphs
for 1.2 seconds and then launches an eclipse ring that spans all three lanes.
Lane dodges do not help; only a jump clears it, so safe ground shrinks to
airborne for that window. Rings fire in both the Story Palace fight and the
Mission guardian phase.

`godot/scripts/eclipse_rings.gd` is the scheduling state machine, mirroring
`guardian_aim.gd`: one telegraph and one launch per ring window, an opened
shield cancels a pending telegraph and consumes the window, and
`start_level` re-arms everything. Ring windows replace the aimed bolt rather
than stacking both attacks into the same dodge window; the aim loop is held
reset during ring windows and re-arms on the next ordinary window.

`godot/scripts/visuals/eclipse_ring.gd` builds the ring from primitives and
emissive materials only: a low ink-dark shadow bar across all lanes (the part
the runner jumps), a great upright purple eclipse ring matching the closed
shield rim, an eclipsed amber moon in the upper arc, and jade end-caps marking
the bar edges. No external art, no network resource, no paid asset. Art quality note: the ring and bar read
clearly but are still engine-primitive flatness, not final Chinese-fantasy
art; a visual polish pass stays open for the Month 3 worlds work. A jade
inlay strip runs along the bar's top edge.

Judgment is one hit window when the ring reaches the runner: airborne (the
ordinary low-jump height) clears for +20 RING CLEAR, otherwise exactly one
hit, in any lane. Telegraph and flight cue the player through the existing
channels: status banner, message line, progress label and the standard JUMP
label chip riding the ring. Shield timing, HP, the two-hit window, pickup
RNG, saves, other worlds and other modes are unchanged.

## Checks and limits

- New suite `test_eclipse_rings.gd` verifies: no ring activity in the first
  two windows; telegraph then launch in the third closed window; pause freezes
  the telegraph; ring structure (RingBar/RingTorus/RingMoon/RingMoonGlow/
  RingCap), emissive eclipse-purple torus and unchanged JUMP cue; a jump
  clears for +20 with no damage; a stationary runner takes exactly one hit;
  an opened shield cancels a pending telegraph with no ring spawned; fresh
  fights re-arm; Mission phase 2 runs the same ring phase with its own HUD
  cue. PASS.
- `test_campaign.gd`'s scripted player now jumps approaching rings during the
  fight, modeling real play; the full six-level campaign still completes with
  zero deaths. Coverage note: the campaign bot plays to win and finishes the
  Story fight inside window 1, so its zero-death run never meets a ring -
  completion is not exposure. Natural-flow exposure lives in
  `test_ring_exposure.gd`: patient play (one shot per chosen open window,
  unforced clocks, the real entity pipeline) crosses ring windows 2 and 5 in
  both the Story fight (zero damage, NEW JOURNEY) and a full Mission run from
  phase 0 through the guardian (seed 424242, both rings jumped for RING
  CLEAR, run completed with hearts remaining). Existing guardian, HUD, cue,
  pickup and feedback suites all PASS on the changed tree; their fights stay
  inside the first two windows, which have no rings by design.
- Mission design rule, same as Story: ring windows replace the ordinary
  hazard wave in Mission phase 2 instead of stacking an all-lane jump on top
  of random lanes. Before this rule, seeded natural playthroughs of the
  Mission fight regularly died in ring windows; after it, a documented seed
  completes the full Mission with both rings jumped.
- Full tree: 79/79 suites pass, including the new suites.
- Actual rendered frames inspected at 390x844 and 1280x720 under software
  rendering: telegraph banners read clearly, the ring/bar/moon are
  unambiguous mid-flight at both sizes with the JUMP chip riding the bar, and
  the post-hit state (heart down, ring cleared, shield reopened) reads
  cleanly. Synthetic capture script kept out of the committed tree, matching
  prior practice.
- Software-rendered captures are not physical-device, other-browser or
  performance acceptance. Ring cadence and travel time are first-pass tuning;
  the Week 3 difficulty pass owns data-driven retuning, including whether
  ordinary Mission waves in non-ring windows crowd the fight. Human
  fun/fairness and the deploy decision remain open as recorded in
  PORT-STATUS.md.

## Reproduce

From the repository root, restore assets as ASSET-RECOVERY.md describes,
import, then:

```
python3 godot/tools/run_tests.py --godot /path/to/godot --logs /tmp/neon-tests-rings \
  test_eclipse_rings.gd test_ring_exposure.gd test_guardian_aim.gd \
  test_shadow_bolt.gd \
  test_guardian_pickups.gd test_guardian_feedback.gd \
  test_guardian_inflight_hud.gd test_campaign.gd test_systems.gd
```
