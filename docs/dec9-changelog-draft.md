# Neon Rush - Dec 9 update draft (for Vic; parent owns delivery)

DRAFT for review. Plain list of what changed and what needs Vic. Nothing is
deployed: the playable game at the shared link still runs the older November
build, and everything below lives only in the GitHub source, which Vic's link
does not touch. All results are machine-measured QA: no real-device
performance claims, and human fun, readability and playability are
unvalidated - nobody human has played these builds.

Attached screenshots are machine-rendered frames from the current source at
phone size (390x844): Silver Dunes grass tufts, Cinnamon Grove frost slides,
Shadow Comet crystal roadside, the reunion finale's new tree crown, and the
palace guardian telegraph. They show what the renderer draws, not how it
feels to play.

Short digest: a handful of real game changes this month (five visual changes,
one defect fix), then mostly validation and docs. Six decisions are worth
Vic's call (1-6 below); the rest is optional.

## Real game changes this month (in the repo, not deployed)
- Silver Dunes opening: moon-silver grass tufts added along the track (was
  bare).
- Cinnamon Grove's icy slides: deeper frost blues, raised rim (measured as
  pixel changes; whether they read better to a human is open).
- Reunion finale: the cinnamon tree is now a leafy crown shape instead of one
  orange ball.
- Shadow Comet roadside: star-dust crystal clusters added (was bare).
- Palace scene: ~27% fewer draw calls, pixel-identical scenery (perf soak:
  all six worlds inside budget, palace was the outlier).
- Defect fix (Dec 3): a same-frame banner clear could wipe the daily-finish
  beat and the gold-unlock message in the frame they appeared. Fixed, with
  regression coverage.

## Validation and docs (no behavior change)
- Steps 27-75 after the Dec 3 fix were verification-only probes: save/
  continue/retry/pause flows, stats panel, sound gating, feel mechanics,
  guardian fight feedback, banner and retry edges, story line timing, star
  storm, dew counter, eclipse rings, comet bridge, chain windows, near-miss
  scoring, magnet window, mission phases, shield respawn, lag-spike swept
  contacts, guardian aim telegraph, daily-date timezone and rollover edges,
  speed-ramp caps per mode, opening/reunion card layout at four viewport
  sizes, legacy web import (code audit), shadow-gap catch-up math, discard-
  prompt flow edges, story checkpoint save/restore, options round-trip and
  validation. One cosmetic finding (item 10 below).
- New measurement rigs: bot difficulty curves, first-60-seconds new-player
  timeline, retry/pause/viewport edge cases, best-recording edge cases.

## Measured findings (no action taken; they inform the decisions below)
- Difficulty: in scripted bot runs, Shadow Comet (L4) was the hardest level
  for every tested bot profile, and a hand-scripted perfect-input run clears
  it. Whether a human finds it fair is unmeasured.
- The guardian finale never hit even the clumsy bot profiles - possibly too
  flat, but no human has confirmed.
- First-minute scripted timeline: the hint, the hazard cue and the first
  hazard all point at jumping. Whether that teaches a human is open.
- Pause overlay spacing was checked in rendered pixels. Small-screen and
  landscape layouts reflowed as coded in scripted viewport checks. Human
  readability and play on a real phone are still open.
- Guardian aim telegraph: the warning locks the player's lane at warn time,
  the bolt lands 2.4s after the warning (1.0s warning + 1.4s travel), and
  moving lanes after the warning dodges it - dodging is a legal counter, as
  designed. A lag-spike fallback still registers contacts on frames slower
  than ~58ms.
- Shadow-gap catch-up math (chase / Shadow Comet): in scripted runs the gap
  starts at 20, drains 1.1/s, a catch fires at 2.5, and orb pickups push it
  back +1.4 (cap 28). Perfect orb play pins it at the cap indefinitely -
  sustainability is not the risk. A catch is only sealed when no orb is
  within ~(gap-2.5)/1.1 seconds of flight (about 0.45s of slack at gap 3.0),
  and recovering from 3-5m back to 10m takes ~11-13s of steady orb play.
- Bridge jump edge: the collapsing star bridge is clearable across a ~0.33s
  jump window at chase speed, but a jump on the exact collapse frame lands
  0.06 short of the needed height - the edge of the designed 0.45s reaction
  window is tighter than intended in scripted play. Measured only; no human
  has confirmed how it feels.

## Needs Vic - the meaningful decisions
1. Easier L4 variant (built, flag off): hazards come ~30% less often. Keep
   or drop?
2. Spicier finale variant (built, flag off): faster guardian bolts, more
   rings. Keep or drop?
3. Dew on retry: dying on the first level wipes all six-dew progress. Keep
   collected dew on retry, or is a full restart the right sting?
4. Discard banks best: abandoning a run mid-way still records its score as
   the mode best. Should only completed runs count?
5. L4's collapsing star bridge (a mechanic seen nowhere else) can be the very
   first hazard of the hardest level, and its clear window is tight at the
   exact collapse frame (measured note above). A "bridge never first" variant
   is built behind a flag - make it default, widen the window, or leave?
6. Daily completion stamp: the game writes a "daily cleared on <date>" marker
   but never reads it, and it is lost on relaunch. Dead code or the start of
   an "already cleared today" badge - keep, build, or remove?

## Needs Vic - wording and cosmetic calls
7. Fail-beat wording: the retry text says "slide under arches" on levels that
   have no arches. OK to make the advice match the level?
8. L1 hint wording: it teaches only jumping, but half the dunes hazards need
   dodging. Proposed: "Silver Moon: hop the craters, dodge the serpents."
9. First-run NEW BEST: a first-ever score on a mode is recorded but never
   celebrated. Show NEW BEST on first runs too?
10. Dew counter overshoot (one frame): if two dew orbs land in the same frame
    at L0, the HUD shows "Dew 7" while the progress line says "DEW 6 / 6".
    Cap the HUD display at 6, or leave as is?

## Needs Vic - optional, try locally (all behind flags, default off)
11. Dew-steer prompt: one-time nudge the first time dew passes uncollected.
12. Early bee: guarantees one dodge moment in the first seconds of the game
    (currently the first one can be ~30 seconds in).
13. Bridge-second: the collapsing bridge never opens Shadow Comet.
To try these he says yes to a local test build (nothing uploaded), plays,
and tells us which to make default. Details: docs/w26-how-to-try-variants.md.

## Still his call from before
- Release timing for the next public build (we never deploy without his yes).
- A human listen of the W14/W15 per-world music pass.

## Repo housekeeping (transparency, no action needed)
- A repo-only deploy key named "agent-push-sandbox" exists on the neon-rush
  GitHub repo. It was added Dec 7 to restore source pushes after token auth
  broke, and Vic was told on Dec 7. It can read/write this repo only, and it
  can be removed any time under the repo's Settings > Deploy keys.
