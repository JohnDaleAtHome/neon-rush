# Bridge-piece payoffs validation (plan week 9, Jan 26 - Feb 1)

Plan unit: "Where still simplified, payoffs become visible in play: lantern footprints, blossom gates, pearl calm."
Plan approval: Vic Nov 29 15:33:15 WhatsApp ("Implement this. Make progress daily."); parent: execute continuously.

## What shipped

- **Silver Dunes footprints** (level 1): during the SILVER LANTERN unlock walk, 14 glowing paw
  prints (emissive pad + three toes, alternating sides, 2 m apart) lead down the crossing,
  matching the outro line "Her footprints. I'm on the right path." (`lantern_footprints.gd`).
- **Wu Gang's blossom gate** (level 2): a cinnamon-bark gate with two posts, a lintel and five
  emissive blossoms spans the CINNAMON BLOSSOM crossing (`blossom_gate.gd`); the lintel rises and
  the blossoms brighten as the walk completes (`update` driven from `update_unlock`), matching
  "Kindness opens more doors than axes."
- **Tide pearl calm** (level 3): the TIDE PEARL crossing keeps its two authored hazards (speed 7),
  and the surrounding storm-wave hazards get a `calm` meta that slows their flicker and spin rates
  to 0.4x (`sea_arc_flicker.gd`, `sea_ring_spin.gd`), so the water visibly settles once the pearl
  is found, matching "the storm slows."

## Validation

- New suite `test_bridge_payoffs.gd`: 14 prints with Pad + three toes each, emissive material,
  alternating sides, 2 m spacing; BlossomGate has posts, lintel and five blooms, is absent in
  other worlds, and its update() lifts the lintel and brightens bloom emission; level 3 keeps
  speed 7 and exactly two calm-meta hazards, and an arc flicker under a calm parent advances
  phase at 0.4x. PASS (headless run).
- `test_crossing_visual.gd`: pre-adjustment failure observed after the change - world-2 crossing
  child count rose from 1 to 2 because the blossom gate adds one container node. Preserved in git
  history (first W9 regression run: 44/45 with this failure); expectation updated with an inline
  comment naming the container. PASS after update.
- Full regression, official runner only (`tools/run_tests.py --godot <official 4.7.2> --timeout 70`,
  fresh isolated user-data dirs): **91/91 suites PASS** (45 + 46, logs /tmp/rw9_a, /tmp/rw9_b).
- Frames (xvfb-run, 390x844): footprints glowing ahead of the player on the Dunes crossing
  (l2-footprints.png), the blossom gate spanning the Grove crossing (l3-blossomgate.png), the
  calm Storm Sea crossing with its two cued hazards (l4-pearlcalm.png). The calm itself is a
  motion/speed change; the still shows the calm crossing layout, not the slowed flicker.

## Explicitly not claimed

- Human playability and fun remain unvalidated (no device, no human session); the payoffs are
  visual/atmospheric and do not change hazards, timing or fairness.
- The pearl calm is an intermediate visual implementation: it slows storm animations around the
  crossing; the storm world itself is unchanged.
- Payoff art is stylized boxes/primitives consistent with the current art pass; final licensed
  scenery/art remains scheduled for later weeks (weeks 10-12).
