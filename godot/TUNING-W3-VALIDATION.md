# Week 3 tuning pass: readability margins measured as invariants

The roadmap's Week 3 difficulty/tuning pass owns the first-pass ring
cadence/travel numbers from Week 2 (and the star-storm catch geometry).
Rather than tuning by feel, this pass measures the margins a player
actually gets on the live scene and holds them as suite invariants. The
current constants all clear the bars, so no numbers changed; the suite now
guards the margins against future regressions.

## Measured on the live scene (commit at test_tuning_margins.gd addition)

- Jump height band (height >= 0.65, the ring-clear threshold): 0.50s wide.
  Floor for the invariant: 0.40s.
- Ring launch-to-arrival time at fight speed: 1.41s Story, 1.21s Mission.
  Floor: 1.0s. Telegraph itself is 1.2s (floor 1.0s) and never launches
  into an open shield window.
- Bot ring-crossing heights on the patient natural-flow fights: Story min
  0.90, Mission min 1.21, against the 0.65 judgment line. Suite floor for
  every recorded crossing: 0.75. Both fights complete (Story to NEW
  JOURNEY, Mission to RETRY RUN with hearts remaining, seed 424242).
- Star-storm catch geometry: catchable window 0.22s per star (floor
  0.15s), read-ahead 1.88s from spawn visibility (floor 1.5s). Stars are
  always catchable from their own lane (worst lane jitter 0.8 < 1.3 gate);
  misses stay harmless.

## Suite

`test_tuning_margins.gd` (PASS, deterministic across repeat runs):
constant floors for telegraph/duration/spawn pacing, live jump-band
measurement, full Story and Mission patient-bot fights recording every
ring-crossing height, and a live star-storm catch-window and read-ahead
measurement. Adjacent suites (ring_exposure, campaign, star_storm) pass
unchanged.

## Outcome and limits

No tuning changes were needed: every measured margin clears its floor
with room. Ring cadence/travel constants stand. Margins are bot- and
physics-measured on the headless scene; there is still no human-fun,
device, or deployed-web clearance.

## Unit 2: playthrough-data baseline (test_difficulty_data.gd)

The natural-flow bot plays the full six-level Story campaign (seed 104729,
patient Guardian fight windows 0/3/5) and the full Mission (seed 424242,
fight windows 0/3/4/6) while per-level clear steps, hits, deaths and
jump-clear points are recorded. Measured baseline:

- Story: zero deaths, NEW JOURNEY. Per level (60fps steps): L0 885 (dew
  collection), L1 1803, L2 1863, L3 1923 (1 hit), L4 1983, L5 1902
  (patient fight through ring windows 2 and 5 plus the star-storm finale;
  40 jump points = 2 ring clears).
- Mission: completes to RETRY RUN with 2 hearts left; 1 hit, 3826 steps.

Asserts hold the regression floor: Story completion with zero deaths,
per-level step ceilings with headroom, Mission completion with hearts
remaining. Any future retune is validated against this dataset. Limits:
competent-bot data only; no human-fun or device clearance.

## Unit 3: robustness matrix (test_difficulty_matrix.gd)

Three bounded input profiles across three Story seeds (104729, 2024,
555777) and three Mission seeds (424242, 777, 13), full playthroughs, every
hit attributed to the hazard kind and level that dealt it.

What the profiles simulate: "skilled" is a frame-perfect reaction ceiling
(its hits flag candidate unfair or near-impossible combinations, not player
failure). "delayed" queues every input for 9 frames (~150ms, a slow-human
reaction bound). "erratic" drops 15% of dodge inputs from a dedicated rng
stream that never touches gameplay randomness. What they do NOT simulate:
human fun, frustration, learning, or strategy; they bound input
imperfection only, and even "skilled" is a fixed-policy bot, so its hits
are candidates for investigation, not proven game faults.

Measured matrix (60fps steps; all 18 runs complete):

- skilled story: NEW JOURNEY, 0 deaths, all 3 seeds. Hits: 1 in L3 on 2 of
  3 seeds (beam once, low once).
- skilled mission: RETRY RUN, 0 deaths. Hits: 0-3, all "low" waves in the
  phase-2 fight.
- delayed story: NEW JOURNEY all seeds; deaths 2/0/1, hits cluster at L4
  (chase level, speed 16): tall/low/beam.
- delayed mission: RETRY RUN all seeds; exactly 2 "low" fight hits each.
- erratic story/mission: identical completions and hit profiles to
  skilled on these seeds (its dropped inputs never coincided with a
  needed dodge at the critical frame).

Findings, kept separate from bot skill:
1. Failure clustering under input delay sits at L4 (the speed-16 chase) -
  the only place any profile dies.
2. Candidate unavoidable hits (present even for the skilled ceiling):
  story L3 (2/3 seeds) and mission phase-2 "low" waves (all profiles).
  Both need an avoidability replay before any tuning change.
3. Recovery works: 3 hearts absorb isolated hits everywhere; deaths only
  appear when hits cluster (L4 under delay).

No constants changed. Asserted floors: skilled completes zero-death
everywhere; delayed and erratic complete everywhere. Hit counts for the
imperfect profiles are data, not floors.

## Unit 4: avoidability replay of the flagged hits

Every candidate unavoidable hit from the unit-3 matrix was replayed with
50-frame pre-hit buffers (player lane/height/slide, unlock state, and every
threat within z in [-14, 2]). Verdicts, kept separate from bot skill:

1. Mission phase-2 "low" hits (all profiles, seeds 424242/777/13): BOT
   ARTIFACT, fixed. The bots reacted at a fixed z > -9 window, which
   mistimes jumps at speed 14 (liftoff at z=-9 lands h=0.59 at contact,
   under the 0.65 clear bar). Bots now react speed-scaled (z >
   -0.45*speed). Result: skilled mission 0 hits on all 3 seeds.
2. Story L3 hits (seed 104729 beam at step 6404, seed 555777 low at step
   ~6318): BOT ARTIFACT, fixed. The replay shows unlock=true on every
   buffered frame: L3's tide-pearl crossing is a PLAYABLE sea exit
   (input_action only blocks input when `unlock and not
   playable_sea_exit()`), but both bots idled on any unlock. The beam
   advanced from z=-2.8 through the contact plane over 15 frames while
   the bot watched. Bots now keep playing through playable_sea_exit().
   Result: skilled story 0 hits on all 3 seeds; the L3 hit is gone from
   the probe.
3. Delayed-profile residual hits (story L1 tall once; L4 chase cluster,
   the only deaths at 0/0/1 by seed; mission phase-1 and phase-2 lows,
   exactly 2/seed): IMPAIRMENT SIMULATION, not impossible combinations.
   Replays show the same mechanism each time: queued (150ms-late)
   orb-seek or boss-follow lane moves carry the bot INTO the hazard lane
   in the last ~1.5 z-units, and the queued jump fires one frame before
   contact (h=0.14, under the 0.65 bar). The identical sequences are
   cleared by the skilled and erratic profiles (0 hits everywhere), so
   timely input avoids them. This is the intended, measured cost of
   150ms-late control at speeds 14-16; hearts absorb it (delayed mission
   ends with 1 heart left, 0 deaths).

Post-fix matrix (60fps, 18 runs, all complete): skilled story 0 hits,
skilled mission 0 hits, erratic 0 hits everywhere; delayed story deaths
0/0/1 with hits only at L1 (1 tall) and L4 (chase cluster); delayed
mission 0 deaths, 2 low hits/seed.

Conclusion, scoped to what was actually measured: within these 18 seeded
runs, every skilled-profile hit was a bot-policy defect, now fixed, and
every delayed-profile hit is the simulated impairment's expected cost.
18 finite runs over 6 seeds do not establish that no impossible
combination exists generally, and skilled/erratic taking identical paths
does not prove human reaction margins are adequate - those claims need
the W4 observable proxies, not more bot runs. No gameplay constants
changed; the fixes landed in the test bots only
(test_difficulty_matrix.gd, test_difficulty_data.gd). The L4 chase
remains the single stress point for slow reactions and stays OPEN as a
W4 readability/clarity-proxy candidate, not a constants change on
current evidence.
