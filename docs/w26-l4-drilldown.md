# W26 step 14: L4 skilled-bot hit drill-down (fairness verdict)

Parent gate (Dec 2 12:45): a skilled-bot hit that is provably unavoidable with
legal inputs is a fairness defect (fix + regression test); anything only "hard"
goes to a tuning proposal for Vic with the data, no balance change.

## Method
- tools/w26_difficulty_probe.gd extended (this commit): each hit now records
  t-in-level, player lane/height, and a snapshot of all live hazards
  (kind/lane/z); a wave_log records every hazard spawn (t, level, kind, lane).
- tools/w26_l4_replay.gd (this commit): reruns the probe's own play_story for
  one profile/seed, buffers the last 200 physics frames of L4, dumps them on
  each heart drop, and supports a hand-scripted input window to test
  avoidability of a specific wave. Uses the identical bot code path, so no
  replay/probe desync.

## Hit-combo reconstruction (skilled, all 3 seeds)
- Every skilled hit is the same shape: two single-lane hazards about 1.6-1.7s
  apart (e.g. tall in one lane, then low/beam in an adjacent lane). No wave
  covers all 3 lanes at once anywhere in L4.

## Controller variants
- oracle-dodge variant (tall dodge picks the adjacent lane clear of hazards in
  z in (-12,1)): clears seed 223 fully; shifts seed 104729's hits from L4 to L1
  (oracle's own orb-chase limitation on L1). Seed 811's L4 hit persisted.
- early-action variant (jump/slide at z > -8): strictly worse (3 deaths on
  104729, 1 on 811). Discarded.
- Seed 811 frame dump (replay): tall@0 approaches from z=-43.7; low@1 spawns
  ~1.7s later. The bot holds lane 1 (safe from the tall), then chases an orb
  into lane 0 and arrives exactly as the tall does (hit at z=-1.3, hearts 3->2).
  The collider is the tall, pulled in by orb-chasing - a bot limitation.

## Verdict: no provably-unavoidable combo
- Hand-scripted optimal-input replay of the exact seed-811 L4 wave
  (tools/w26_l4_replay.gd, window phys 6400-6900: hold lane 1, jump the low
  when in range): ZERO hits, ZERO deaths, full campaign completes
  (end=NEW JOURNEY). The moment is avoidable with legal inputs.
- Combined with the oracle result for 223/104729: all skilled L4 hits are
  bot limitations, not fairness defects. No code fix, no regression test added.

## Consequence (per gate: tuning proposal for Vic, no change made)
- L4 Shadow Comet is a genuine difficulty SPIKE (hardest level for every
  profile, worst idle survival 7.8s min) but provably fair. Tuning it is a
  taste call for Vic with this data.
- L1 Silver Dunes mild second (one borderline two-hazard combo).
- L5 guardian finale never lands a hit even on 150ms-latency/erratic bots -
  candidate flat stretch at the payoff fight.
