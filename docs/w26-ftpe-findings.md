# W26 first-time-player findings for the Dec 9 list (verified, no changes made)

Verification of step-16 findings against spawn and render code:

## A - VERIFIED: fail-beat advice mentions sliding before it exists
- Current text (story fail beat, scripts/main.gd line ~768): "Your bridge
  pieces are safe. Jump low hazards, dodge tall ones, slide under arches."
- Reality: beam/arch hazards only spawn on L2/L3/L4 (spawn_wave kind rules).
  On L0 and L1 a player cannot slide; nothing to practice it on.
- Proposed wording for Vic (not applied): make the advice match the level,
  e.g. on L0 "Your bridge pieces are safe. Jump the bales, dodge the bees."
  (This is story voice; his call.)

## B - VERIFIED: first dodge moment comes late on L0
- Reality: tall hazards on L0 only become eligible at elapsed >= 4.0s with a
  25% chance per wave; measured first tall arrival ~32s on seed 104729.
- Design idea for Vic (not applied, flag if built): guarantee one bee swarm
  in the first ~12s of L0 so "dodge the bees" is practiced early.

## C - WITHDRAWN: hint words DO match the visuals
- decorate_hazard: L0 lows render as the authored hay-bale mesh
  (MEADOW_BALE_MESH + bale texture), L0 talls render as a three-bee swarm
  (assets/models/meadow_bee/bee.glb). "Jump the bales, dodge the bees" is
  literally what appears. The red gate I flagged is track scenery, not the
  hazard. No mismatch.

## D - VERIFIED: dew gathering requires unexplained lane changes
- Reality: orbs always spawn in a lane the hazard is NOT in (safe lane), and
  the hint never says to steer. Idle bot dies with dew 0.
- Design idea for Vic (not applied, flag if built): a one-time early prompt
  like "Dew glows off the path - steer to gather" the first time dew passes
  uncollected.

## G - VERIFIED (step 22): L1 hint never mentions dodging
- Current text (scripts/visuals/hud_theme.gd LEVEL_HINTS[1]): "Silver Moon:
  long hops over the crater lips."
- Reality: L1 spawns tall (sand serpent, dodge) and low (crater, jump) 50/50;
  measured first hazard is a tall arriving ~4.4s. The DODGE action cue does
  appear on the hazard itself, so the player is not lost, but the hint text
  only teaches jumping. Data: docs/w26-hint-hazard-match.json.
- Proposed wording for Vic (not applied): "Silver Moon: hop the craters,
  dodge the serpents."

## H - VERIFIED (step 22): L4's brand-new collapsing bridge arrives untaught
- Reality: L4's very first wave (t=1.5s, arriving ~5s) can be the collapsing
  star bridge - a mechanic seen nowhere before - on the hardest level, with
  the hint "Gather light. Hits let the shadow closer." saying nothing about
  it. The bridge does telegraph (warn then collapse) and carries a JUMP cue.
- Design idea for Vic (not applied, flag if built): guarantee the first L4
  wave is an ordinary hazard so the bridge always appears second, or add a
  one-time "THE BRIDGE DROPS - JUMP EARLY" prompt on first bridge.
