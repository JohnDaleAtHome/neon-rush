# Session proxies (W4 instrumentation, unit 1)

test_session_proxies.gd plays seeded sessions (story 104729/555777,
mission 424242) with the W3 skilled bot and records observable proxies.
These are measurable properties of sessions, NOT human-fun scores; a
proxy outside its floor flags a candidate player-visible gap for
investigation, never proof of a fault by itself.

## Measured proxies (Nov 29, seeds above)

Variety (spawned-hazard kind entropy per level, bits):
- Story: L0 0.00-0.81 (tutorial, mostly one kind by design), L1 0.72,
  L2 1.00, L3 0.89-1.00, L4 1.55 (full low/tall/beam mix), L5 0.92.
  Variety rises monotonically with level.
- Mission: M0 0.00 (low-only opening), M1 0.86, M2 0.75 (fight waves).

Fairness (offered reaction window = spawn-to-contact travel time at
current speed; conflict = same-lane low/beam pair closer than one jump
airtime, 0.69s, in z):
- Wave hazards (spawn z=-44): 2.57s minimum (story L3/L4), mean 3.6s.
- Guardian aimed bolts (spawn z=-18): 1.27s minimum (mission phase 2),
  1.48s (story L5). All windows comfortably above one jump airtime.
- Conflicts: 0 detected on all three seeds, every level/phase.

Clarity: every spawned hazard carries an action cue (nocue=0
everywhere). That is cue PRESENCE only, not proof the cue is readable at
the distance and size it first appears; cue legibility is unmeasured.
Cue lead time therefore cannot be claimed to equal the reaction window.

Scope limits, stated plainly: the reaction window is an UPPER BOUND on
decide time. Spawn-to-contact is not the time a player can see or
recognize a hazard - actual visibility depends on camera, render
distance and cue legibility at spawn distance, none of which is
measured here. These numbers do not establish fairness; they bound it
from above and catch regressions.

Tension (frames with a threat in the player's lane within z in [-15,0)):
0.00-0.16. As designed this measures the skilled bot's lane exposure,
which it minimizes; it is weak evidence about session tension for a
human and is recorded as data only.

## Floors asserted (regression guards)

Story campaign completes (NEW JOURNEY) on both seeds and mission
completes (RETRY RUN) before the step cap; min reaction window >= 1.2s
everywhere; zero same-lane sub-airtime conflicts; zero
hazards without cues. Entropy and threat ratio are printed as data, not
floored (seed-dependent, and threat ratio tracks bot skill).

## Completion

Story completes (NEW JOURNEY, 10360 steps) on both seeds; mission
completes (RETRY RUN, 3827 steps, matching the matrix bot's 3826).
