# Neon Rush - Dec 9 update draft (for Vic; parent owns delivery)

DRAFT for review. Plain list of what changed and what needs Vic. Nothing is
deployed; the shipped game is unchanged. All results are machine-measured QA -
no real-device performance claims, and human fun/playability is unvalidated.

## Improved in the game this month (in the repo, not deployed)
- Silver Dunes opening has moon-silver grass tufts along the track (was bare).
- Cinnamon Grove's icy slides are readable from further away (deeper frost
  blues, raised rim).
- The reunion finale's cinnamon tree now looks like a leafy crown, not one
  orange ball.
- Shadow Comet's bare roadside has star-dust crystal clusters.
- Palace scene renders with ~27% fewer draw calls, pixel-identical scenery
  (perf soak: all six worlds inside budget, palace was the outlier).
- New measurement rigs: bot difficulty curves, first-60-seconds new-player
  timeline, retry/pause/viewport edge cases, best-recording edge cases.

## Measured findings (no action taken, they inform the choices below)
- Difficulty: Shadow Comet (L4) is the one real spike - hardest for every
  skill of bot - but provably fair (hand-scripted perfect play clears it).
  The guardian finale never hits even clumsy bots - probably flat.
- New-player first minute teaches jumping well (hint, cue and first hazard
  all agree). Pause is pixel-fair. Small and landscape screens render fine.

## Needs Vic - decisions
1. Easier L4 variant (ready, off): hazards come ~30% less often. Keep or drop?
2. Spicier finale variant (ready, off): faster guardian bolts, more rings.
   Keep or drop?
3. Fail-beat wording: the retry text says "slide under arches" on levels that
   have no arches. OK to make the advice match the level?
4. Dew on retry: dying on the first level wipes all six-dew progress. Keep
   collected dew on retry, or is a full restart the right sting?
5. First-run NEW BEST: a first-ever score on a mode is recorded but never
   celebrated. Show NEW BEST on first runs too?
6. Discard banks best: abandoning a run mid-way still records its score as
   the mode best. Should only completed runs count?
7. L1 hint wording: it teaches only jumping, but half the dunes hazards need
   dodging. Proposed: "Silver Moon: hop the craters, dodge the serpents."
8. L4's collapsing star bridge (a mechanic seen nowhere else) can be the very
   first hazard of the hardest level. A "bridge never first" variant is built
   and ready behind a flag - make it default?

## Needs Vic - try (all ready behind flags, default off)
9. Dew-steer prompt: one-time nudge the first time dew passes uncollected.
10. Early bee: guarantees one dodge moment in the first seconds of the game
    (currently the first one can be ~30 seconds in).
11. Bridge-second: the collapsing bridge never opens Shadow Comet.
To try these he says yes to a local test build (nothing uploaded), plays,
and tells us which to make default. Details: docs/w26-how-to-try-variants.md.

12. Daily completion stamp: the game writes a "daily cleared on <date>" marker
    but never reads it, and it is lost on relaunch. Dead code or the start of
    an "already cleared today" badge - keep, build, or remove?

## Still his call from before
- Release timing for the next public build (we never deploy without his yes).
- A human listen of the W14/W15 per-world music pass.
13. Dew counter overshoot (cosmetic, one frame): if two dew orbs land in the
    same frame at L0, the HUD shows "Dew 7" while the progress line says
    "DEW 6 / 6" - the completion beat fires the next frame, so it is a
    one-frame flash. Cap the HUD display at 6, or leave as is?
