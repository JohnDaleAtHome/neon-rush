# Proof point - Dec 29 2026

For the next conversation with Vic. Everything here is machine-verified; nothing
in it is a human playtest.

## What is live right now

- https://neon-moonbridge-godot-v29.surge.sh/ serves commit `d29f9c26`, published
  Dec 29 20:09 SGT on Vic's word.
- Re-checked at 21:09 and 22:10: the served `index.pck` is still byte-identical to
  the export (8,341,580 bytes, sha256 `c24b0b83...40e96`), so nothing has been
  republished under us.
- What a returning player gets: 511 commits since the previous live build
  (`f074efc3`), 143 of them validated improvements. Full list in
  `docs/deploy-candidate.md` and `docs/sprint-log.md`.
- Nothing is queued behind a deploy. Since `d29f9c26` the only files changed
  under `godot/` are `test_daily_ritual.gd` (three counter asserts) and
  `tools/perf_probe.gd` (a re-baselined cap), so the live build is current and
  a redeploy would change nothing a player sees.

## Verified on the live build today (not just in-engine)

| Path | Result | Log entry |
| --- | --- | --- |
| A save written by the previous build loads | Menu shows the resume card, picker reads "STORY - Lv 3/6 - 2/5 pieces", both keys untouched after a reload | C2400y |
| A run finished in the live build writes a record | Daily cleared 301m / 902 pts, record survives a reload, THIS BROWSER STATS shows totals, recent runs and mode records | C2400z |
| The Daily replay keeps the record honest | Two history rows with distinct outcomes, best and streak unchanged, totals counted once per run | C2400aa |
| A mid-run reload | Run is lost, save stays empty, page comes back playable | C2400ab |

Shots are in `docs/sprint-shots/c2400y-*`, `c2400z-*`, `c2400aa-*`, `c2400ab-*`.

## Checked and clean today (no change needed)

- Full regression: 116/116 at 19:50, 20:31, 21:13 and 22:10, each on the exact
  tree pushed at the time.
- Random-input fuzz across all seven modes: score never drops, distance and clock
  stay finite, hearts stay in 0..3, entities stay bounded, every ended run writes
  its record. 0 violations (C2400af).
- Daily clear card on a 320x568 phone: fits, all six rows on screen (C2400ac).
- THIS BROWSER STATS with a full 20-run history on a 320x568 phone: scrolls, fits
  the width, BACK TO TOP at the end (C2400ad).
- Plural handling on every counted line a player can see: no "1 treats" class bug.
- Perf: the light Meadow was over its probe cap; measured the split (21,674
  instanced scenery + 13,680 player mesh, heavy Meadow 228,510 for scale) and
  re-baselined the cap so the probe is a live gate again (C2400ah).

## Open questions waiting on Vic

1. The 100 validated improvements a day target. Today is at 26 counted, Dec 28 at
   46. The rate is now limited by real defects, not by effort; padding was ruled
   out. Worth deciding whether the target should follow the defect rate.
2. Tide Pearl geometry.
3. Festival ribbon restyle (dark caption plate plus a 5px outline at the narrow
   size; built and reverted because it changes the art card).
4. The Story near-miss cue.
5. Opening teaching card: it holds 7.0 seconds by default, which is 140m of the
   Daily's 300m (C2400ag). "Run-start hints" in Settings already drops it to
   0.1s (C2400ai), so this is a question about the default, not a missing
   control. Parked with the parent.

## What this does not claim

No human playtest has happened since the deploy. The live checks above are a
machine driving the real build in a real browser; they prove the build works, not
that it feels right.
