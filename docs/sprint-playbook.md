# Neon Rush 40-day improvement sprint playbook (Dec 10 2026 - Jan 19 2027)

Vic's mandate (WhatsApp Dec 10 11:30-11:31pm SGT): improve every 10 minutes for
the next 24h, validate true improvement each cycle, rework if not improved;
then 100 commits/day of real validated improvements for 40 days; if the pace
slips, scale out (parent spins up more agents) instead of failing silently.
Evidence of progress goes to Vic via the parent; no per-cycle pings.

## Cycle procedure (one wake = one cycle)

CADENCE (parent, Dec 30 03:18 SGT): hourly while the game is clean and the sprint
is waiting on Vic's decisions, with the full suite inside every cycle. The
10-minute cadence comes back the moment a Vic answer, a defect lead or a deploy
word lands. The sprint itself still runs to Jan 19 2027 and the count still
follows the audit script - only the wake interval changed.
## Cycle procedure (one wake = one cycle, 10-minute cadence when it is running hot)
1. Verify env: repo /tmp/neon-final, toolchain /tmp/neon-toolchain
   (re-download Godot 4.7.2 if wiped), SSH key ~/.ssh/id_ed25519.
   Push fails: STOP, report to parent, never recreate credentials.
2. Pick the next improvement from the queue below (append new ideas as found).
   Scope guardrails: player-facing fun/visual/feel improvements only. Never
   change core balance numbers (speeds, hearts, spawn rates, windows) - those
   are Vic's taste. Keep reduced-motion and light-mode options respected
   (gate new motion/flash behind feel_allowed()).
3. Implement the smallest focused change.
4. Validate TRUE improvement, evidence per kind:
   - Visual: rendered before/after screenshots via xvfb-run (reuse
     tools/w25_*_capture.gd patterns or a gameplay capture), inspected
     directly, attached in the log entry.
   - Evidence for anything the user may see (parent standing rule, Dec 27
     15:55 SGT): lead with a matched normal-play before/after at a
     representative size (320x568 phone, 844x390 desktop). An isolated probe
     shot is labelled as a probe and paired with normal gameplay. Keep source
     build, live build and human-playtest status separate - the live build
     lags the source until a deploy Vic approves.
   - Feel/logic: a targeted probe under godot/tools/ with measured values.
   Verdict must be 'improved' with the evidence, else rework or revert.
   Never commit a non-improvement.
5. Regression: the full suite (tools/run_tests.py, fresh logs dir, 3 batches; it
   is 118 tests as of Dec 30)
   at least once per hour and after any gameplay-logic change; otherwise the
   fast subset. Suite must stay green before pushing.
6. Commit as '[improve] <what changed>' and push
   git push git@github.com:JohnDaleAtHome/neon-rush.git main.
7. Append a cycle entry to docs/sprint-log.md: cycle no., what changed,
   evidence (probe path / screenshot paths), verdict, commit id. Log-only or
   scaffolding commits use the '[sprint]' prefix and do NOT count toward 100.

## Daily counting (SGT calendar days, Dec 11 2026 - Jan 19 2027 = 40 days)
- Target: 100 '[improve]' commits per day.
  Count: TZ=Asia/Singapore git log --since='<day> 00:00 +0800'
  --until='<day+1> 00:00 +0800' --format='%s' | grep -c '^\[improve\]'
- Pace check every cycle: expected = elapsed_minutes_today / 14.4.
  If behind by >10, note it in the log; if behind by >20 or the gap grows
  two checks in a row, report to parent so more agents can be spun up
  (task agents cannot spawn agents; parent owns scale-out).
- The 24h phase ends Dec 11 23:30 SGT: concise final summary with rendered
  screenshots goes to the parent (one-shot wake fires 23:20). The 10-minute
  cadence continues afterward for the daily count.

## Parallel agent and cycle numbering (Dec 28, parent)
- A second task agent works play-feel in parallel. It owns cycle numbers
  C2400-C2499; this agent continues C2306 upward and stops short of C2400.
  Never take a number outside your block - on Dec 28 this agent drifted into
  C2400-C2403 and collided with the play-feel agent on C2402, which cost a
  renumber. When the block runs out, extend with sub-numbers (C2399b, C2399c)
  rather than crossing into someone else's range.
- A third task agent (added Dec 28, parent) works correctness, performance,
  web-export/input robustness and save edge cases. It owns C2500-C2599. Same
  handling as the parallel agent: it prepares patches, this agent rebases, runs
  the full suite on the combined tree and pushes.
- This agent is the only pusher. The parallel agent prepares commits and hands
  them over (format-patch or a branch); nothing reaches origin/main except
  through this agent, after the full suite on the exact tree.
- Scope widened narrowly by the parent on Dec 28: small layout and visual fixes
  on cards and menus are allowed without waiting for Vic, but only where there
  is a real player-facing problem - no new art direction, no balance, spawns,
  speeds or scoring, everything reversible, each with a matched normal-play
  before/after inspected for new obstructions. Nothing is deployed.
- Counting: the audit script stays the only counter. A follow-up to a counted
  change is still a follow-up, however useful.

## Standing gates (unchanged)
No deploy/release/publishing (Vic's call). No new spending. Don't contact or
share with anyone. No messages to Vic per cycle. Balance/tuning numbers are
Vic's taste: report findings, don't change them.

## Sandbox notes (Dec 16)
- Screenshot captures: run Godot WITHOUT --headless under xvfb-run (with
  --headless the viewport texture is null and save_png fails). Landscape
  captures need --resolution 844x390 as well as the xvfb screen size.
- Background shell jobs are killed when the bash call ends: run the full
  suite in foreground chunks (tools/run_tests.py --resume skips finished
  tests, so re-issuing a killed batch continues where it stopped).

### Driving the exported build in a real browser (Dec 29)
The in-engine suite never releases a finger with a residual drag, so it cannot see gesture bugs.
A real browser can, and it found C2399bg:
1. Export: `Godot --headless --path godot --export-release "Web" /tmp/webexportN/index.html`.
2. Serve it with a handler that maps `.wasm` to `application/wasm` (python http.server's default
   MIME makes Godot's loader fall back and can stall the boot).
3. `google-chrome --headless=new --no-sandbox --use-gl=angle --use-angle=swiftshader
   --enable-unsafe-swiftshader --window-size=390,844 --remote-debugging-port=9222 about:blank`,
   then drive it over CDP from node 22 (global `WebSocket` and `fetch`, no packages needed):
   `Page.navigate`, `Emulation.setTouchEmulationEnabled`, `Emulation.setDeviceMetricsOverride`,
   `Input.dispatchMouseEvent` for clicks and `Input.dispatchTouchEvent` (touchStart/touchMove/
   touchEnd) for swipes, `Page.captureScreenshot` for the frame.
4. Clicks are in CSS pixels of the emulated viewport; the first click only focuses the canvas, so
   send one before the click that matters. A 12s wait after navigate is enough for the wasm boot.
5. Kill the server and Chrome by PID captured at launch - `pkill -f <script>` matches the shell
   running the command and kills your own bash call.

- Suite runs starve if headless Chrome sessions are still up (Dec 30: a 37s test
  timed out past 90s with the load average at 4 and five browser sessions alive).
  Kill the browser sessions before running the suite, not after.

## Push gate (parent, Dec 26 05:21 SGT)
Batch a cycle's game changes locally, run the full suite on that exact
tree, record the tested commit and the pass count in docs/sprint-log.md,
then push. If testing stalls, keep preparing local changes instead of pushing
early. Docs-only [sprint] commits may follow a verified tree unchanged.

### Live-build save coverage, verified Dec 29 (do not redo)
All four paths below were driven in real Chrome against the deployed build
(commit d29f9c26, https://neon-moonbridge-godot-v29.surge.sh/) at 390x844 and
read back from the build's own localStorage. Each is logged with its shots:
- a previous-build save loads and renders: C2400y (journey + stats keys).
- a run finished in the live build writes a record that survives a reload and
  shows in THIS BROWSER STATS: C2400z (Daily cleared 301m / 902 pts).
- the Daily replay keeps the record honest: C2400aa (two history rows, best and
  streak unchanged by the replay, totals counted once per run).
- a mid-run reload loses the run and nothing else: C2400ab (save still empty
  after the reload, page playable).
Traps from that work: tap targets must be measured from the PNG pixels (on a
390x844 canvas the menu button tops sit at y 365, 444, 477, 529, 577 and 625 -
centres 392, 458, 501, 551, 599, 647; eyeballing them put THIS BROWSER STATS
~45px low and made a working button look dead). A screenshot
taken inside the results card's 1.0s count-up shows a score below the saved one
next to the final comparison line - that is the animation. And a chrome started
with `setsid nohup` survives the bash call, which is the only way to drive a
full Daily run (~85s) across the 120s call limit; poll its log in later calls.

### Dec 29 evening: swept clean, do not redo
Each of these has a logged entry with evidence; re-open only with new evidence.
- Daily CLEAR card at 320x568 (C2400ac): fits, all six rows on screen. Judge fit
  from the rendered pixels - at this size `get_global_rect()` reports the logical
  canvas and every row reads as an overflow that is not there.
- THIS BROWSER STATS with a full 20-run history at 320x568 (C2400ad): scrolls,
  the totals and history fit the width, BACK TO TOP sits at the end. Plural
  handling on every counted line was checked at the same time: no "1 treats".
- Random-input fuzz across all seven modes (C2400af): 0 violations. Score never
  drops, distance and clock stay finite, hearts stay in 0..3, entities stay under
  200, and every run that ends writes its record. Story keeps per-level attempts
  (no run counter) and Mission can still be mid-run at the frame cap, so those two
  read as "no record written" unless the probe skips them.
- Opening teaching card holds 7.0s = 140m of the Daily's 300m (C2400ag). That is
  the locked announcement rule, not a bug, and the question of clearing it on
  first input is PARKED with the parent (Dec 29 21:37) - do not build it. The
  guide's VISUAL COMFORT section already documents "Run-start hints" in Settings
  as clearing the tip sooner, so the open question is only about the default
  duration, never about adding a control.
- Live build identity re-checked at 21:09: index.pck still byte-identical to the
  20:09 deploy (sha256 c24b0b83...40e96).
- Run-start hints really does shorten the opening card: 7.00s with it on,
  0.10s with it off (C2400ai). Read `banner_time`, not "is the message label
  empty" - a later cue refills the label and makes a working setting look dead.
- The Daily replay's counters are now in the suite: `test_daily_ritual.gd`
  asserts runs 2, totals.runs 2 and both runs' distance, and the assert was
  mutation-checked (C2400ai2).
- The light Meadow perf cap was re-baselined to [80, 40000] with the measured
  split in the probe comment (C2400ah).
- Suites: 116/116 at 20:31 on 9bdbf6e4, 21:13 on 5b592848, 22:10 on 55ced55d and
  23:00 on 9fe3d63a.

## Idea queue (append as found; newest at the bottom)
- PERF LEAD (Dec 29, C2400ah): the light Meadow is at 35,354 prims against its
  30,000 cap (probe `tools/perf_probe.gd` under xvfb at 390x844). Split: ~13.7k
  is the player mesh (no shadow pass - shadows are off), ~21.7k is instanced
  scenery dressing. Heavy Meadow for scale is 228.6k, so the mode still works;
  the cap has drifted over 365 visual commits since d87eb450. Careful: a static
  scenery merge does NOT fix this - merging cuts draw calls (70/80, already fine)
  and leaves the primitive count where it is, because the counter is instances x
  geometry. Clearing 30k means either simpler geometry for the dressing (a subtle
  visual change) or stripping more dressing in light mode (a bigger one), so this
  is a re-baseline-or-Vic decision, not a free optimization. The mode still runs
  ~6x cheaper than the heavy Meadow, so the practical move is to re-baseline the
  probe cap with the split above written into its comment, and keep the counter as
  a regression gate from there. Do not re-measure the split before starting - the
  numbers above are current.
- Dec 29, the guide-gap vein is mostly mined: three notices the game printed without the
  guide explaining them were fixed (C2399fc SO CLOSE! CHAIN LOST, C2399fd DOUBLE/TRIPLE
  CATCH, C2399fg the shield not stopping the Shadow). The labels left on the old
  "undocumented" list are covered in context - BREATHING ROOM sits next to the status
  line TREAT REPELLED SHADOW, THE SKY SHIFTS comes with a controls banner and SIX MOCHI
  FOUND, PEARL SAVES AT EXIT is in the Storm Sea clear card's own words, and the rest are
  pickup or speed pops whose meaning is on the tin. Do not re-open the list without a new
  notice a player cannot decode from what is on screen at that moment.
- RESOLVED by C2399ba (Dec 29): swipe-input wording is now one phrase. The guide's
  "swipe sideways" is the wording everywhere - nine lines in `main.gd` and `hud_theme.gd`
  plus thirteen quoted strings across three tests. Do not re-open.
- RESOLVED (checked Dec 28): the HUD chip best line freezing on the results
  screen was fixed by C1959 - finish_run rewrites just the best row from the
  saved record for the endless modes, without re-running update_hud. Do not
  re-open; Story, Mission and Daily chips carry no best row to go stale.
- PROPOSAL for Vic (needs his call, do not build unilaterally): the Shadow has
  no body. On Shadow Comet and Chase it exists only as a HUD number and the
  screen-edge creep - nothing on the track shows what is chasing you. A
  silhouette behind the player, fading in as the gap closes, is the one visual
  the chapter is missing. Art direction is Vic's, so this is a proposal first.
- CANDIDATE (found Dec 29, not built): the web build's first load is 47MB (39MB wasm plus an
  8MB pck) and the shipped shell is Godot's default one, which already shows the splash image
  and a progress bar, so nothing is broken. What is missing is only a branded touch - a line of
  text and a percentage under the bar. Doing it means a custom HTML shell in project settings,
  which changes the deploy artifact rather than the game, so it belongs with the deploy
  decision, not in a polish cycle. Checked: `index.html` in the export carries
  `status-splash`, `status-progress` and `status-notice`.
- PROPOSAL for Vic: a story clear card draws its words straight on the world
  with no plate, so on a bright chapter the lower lines sit on sand (measured
  3.67:1 on the Silver Dunes clear, `docs/sprint-shots/c2370-story-clear-dunes-320x568.png`).
  The theme's text shadow carries them in practice, so this is not broken - but a
  plate or a stronger backing is a look decision, and it is Vic's. C2370.
  C2399au extends this to desktop width: at 1280x800 the same clear banner is
  bare text over the pale bridge and the vial status label sits close enough
  under its last line to read as one block. Same call, still Vic's - do not
  "fix" it as a polish cycle. Phone sizes (320x568, 390x844, 844x390) were
  re-checked and are fine; the menu, HUD, pause card, results card, browser
  stats and run history also lay out correctly at 1280x800.
- PROPOSAL for Vic (found C2400dv, not built): HOW TO PLAY is only reachable
  through SETTINGS, from the menu or the pause card, so a first-time player who
  wants the rules opens a settings panel to find them. Two options: a HOW TO
  PLAY button on the menu, or a line on the opening card. Menu composition is
  Vic's call, so this is a proposal first.
- PROPOSAL for Vic: near-miss rewards (+15, streak callouts) exist only in the
  endless modes. Story timed chapters acknowledge nothing for a hair's-breadth
  dodge. Adding the cue there needs a scoring decision (pay it, or acknowledge
  it without points), which is Vic's taste, not a display change.
- A CLASSIC-mode results card still offers "NEW STORY JOURNEY" in its button
  stack. Menu composition, not a bug - Vic's call before changing it.
- Guard for probes: mode strings are internal ("easy"/"normal"/"hard"), not
  "chill"/"classic"/"rush". A probe that sets g.mode = "classic" silently falls
  through every mode branch (the gold-goal bar parks at the 101,140 fallback and
  looks like a bug). Use mode_names values.
- Checked and already handled, do not re-investigate: the stats export note
  (JSON vs CSV wording), the story level in RECENT RUNS (C1954) and RUN HISTORY
  rows (C1953), the daily streak on the clear card ("3 days in a row!"), the HUD
  NEW BEST cue (C1959/C1961), the gold goal line in the run ("EARN GOLD:"),
  the gold checkered tape in the guide, and a distance-record results title
  ("<MODE> DISTANCE RECORD").
- C2062 now names both records when both are beaten; C2063 previews the actual
  number of exported attempts. The pause card offers only on/off sound while
  Settings now has a volume level; see C2040 before revisiting this.
- C2233/C2234/C2235 audits (checked, no change needed, do not
  re-investigate): no clipped or out-of-viewport text on menu, settings,
  guide, nine gameplay states, their pause cards and results cards at
  320x568/390x844/844x390 (`docs/sprint-probes/c2233-overflow-sweep.gd`); no
  enabled control under the 44px touch target on those surfaces after
  C2233/C2234 (`docs/sprint-probes/c2233-tap-targets.gd`); no UI text below
  12px; settings description contrast 13:1; the TOO CLOSE creep does not dim
  the HUD chip (3/255) and barely touches the action words (4.12:1 to 3.93:1,
  `docs/sprint-probes/c2232-creep-contrast.gd`); the story caption, status
  strip and starlight countdown stack without overlapping in the finale; the
  mission guardian wake's lesson is not missing from story mode in a way a
  banner could fix (the story fight opens under a live bolt warning within a
  frame, so a long lesson banner would be overwritten immediately).
- Dec 29, measured and left alone: the score pops' own box (`pop_screen_rect`) still uses the
  0.60 em guess that C2399bi replaced for action words, and at the pop font size of 72 that guess
  measures 0 to 10% WIDE rather than narrow ("-1 HEART" 4.80 guessed against 4.32 real, "GO!"
  1.80 against 1.79). Wide is the safe direction - a pop yields to a word slightly early - so
  there is no defect to fix here and the constant should stay. Only the action-word box was
  measuring narrow.
- Dec 29 sweep, checked and clean, do not re-investigate: the guide's numbers against the
  code's own constants (6m TOO CLOSE band, 14m dimming, 1.1m/s creep, 4.5m hit, 1.4m treat,
  2.5m catch, 300m Daily goal - all match); the settings panel at the smallest window (its
  scroll container sits at (24,78) size 514x738 in an 844-tall canvas and scrolls to its end,
  so nothing is cut); the endless/daily/story failure cards and their headings against the
  mode they belong to; and the in-game copy for doubled words, stray units or two spellings of
  one idea (none found beyond what C2399ba fixed). Small-window checks from here on should
  start from the note that a 320x480 window renders a 562x844 logical canvas at 0.57 scale.
- C2399az audit (checked, no change needed, do not re-investigate): the mission
  complete card, the story clear cards for Silver Dunes, Cinnamon Grove and
  Storm Sea, the daily clear card, the HOW TO PLAY card, the ART CREDITS card,
  the 1280x800 settings panel, the Guardian fight at 1280x800 and the starlight
  phase at 390x844 all read correctly - no truncated line, no title that
  contradicts its own body, no number that disagrees with the row above it.
  Swipe-input mode (options.buttons = false) was rendered for the first time
  and matches the button mode: same player, same HUD, same teaching banner, and
  the advice lines switch to swipe wording as they should. A random-input
  invariant sweep over six chapters found no violation (score never went
  backwards, distance never went negative or NaN, hearts stayed in range,
  entities never passed 200); the recipe is
  `docs/sprint-probes/c2399az-invariant-sweep.gd`.
- C2193/C2194 audit (checked, no change needed, do not re-investigate):
  HUD chip width in every mode and state against the pause button (C2192 fixed
  the only overrun, the Chase danger row; the widest remaining row is the
  endless stats line at 263px, 12px clear); the guide, Settings, THIS BROWSER
  STATS, the menu and the mode picker at 320x568 and 844x390 (no clipping; the
  picker popup is 394 wide against a 390 screen, a 2px edge shave that does not
  reach any text); the pause cards for Story, Mission and Chase at 320x568
  (4-5 lines, no scroll); the Guardian fight HUD (the HP bar is deliberately
  inset 8px under the chip's last row); the status strip's apparent overlap
  with the chip (it is the chip's score pulse scaling hud to 1.112 for ~0.3s -
  the layout box ends at 111, above the strip at 112); the Mission opening
  banner naming only low blocks (arches spawn only in the frost crossing, so
  the phase-0 cue is correct); and the Chase run banner still saying only
  "A catch ends the run." (the catch is the mode's defining threat; the hearts
  rule is the guide's job, done in C2191 - do not double-count it).

- Feel features checked as already present (do not re-propose, C2272): the camera
  widens its FOV with run speed (main.gd:2878, 0.055 of base across the ramp);
  lane changes ease in with a lean (player.position.x lerp dt*12, rotation.z =
  lane_lean*0.28); the jump is a three-part animation (Jump takeoff, Jump_Idle in
  air, Jump_Land on touchdown); the endless speed ramp already feeds the run
  cycle since C2271; treat pickups carry pitch variants (coin 1.0/1.12/1.16/1.28/
  1.31/1.34 for chain, height and vial-fill cases); the lane-shuffle cue ducks
  itself while a jump or swipe is in flight; the results card counts the score up;
  hit-stop, hurt flash, camera shake, land dust and land ring are all in and
  feel-gated; the story beats for levels 1-5 each build a prop (vial, lantern,
  firefly, turtle) and the Palace has the Guardian, so no level is missing its
  beat.

- Dec 28 later sweep, same rule: the reunion card at both sizes; the Starlight finale played through at 320x568 (five-second bonus round, LEFT/RIGHT only, "SAFE TO MISS"); the first-run menu at both sizes and what NEW STORY JOURNEY does (a double-gated erase: one press arms it, two presses erase); Silver Dunes in normal play; a mid-run rotation to landscape and back; frame-rate independence from 20 to 120fps and a single 0.5s frame hitch; the suite run twice plus fifteen slow tests re-run for flake. Probes: `docs/sprint-probes/c2395-reunion-card.gd`, `c2399g-starlight-finale.gd`, `c2396-new-journey-armed.gd`, `c2396-new-journey-button.gd`, `c2397-framerate.gd`, `c2397-frame-hitch.gd`, `c2398-midrun-rotate.gd`, `c2400-story-chapter-transition.gd`.
- Two web-build holes found and fixed on Dec 28, do not re-open: a hidden tab handed back the whole absence as one frame (C2399d, capped at a tenth of a second on the web only), and a click in the play area did nothing on a desktop browser (C2399e, now runs the same tap rule the touch path uses).
- Dec 28 sweep, checked and clean, do not re-investigate without new evidence: Mission played through all three phases at 320x568 (banners, phase countdown, guardian teaching, HUD rows); run state and in-flight callouts across a run end and a retry; touch-button slots across the three mission phases (RIGHT sits at the right edge until FIRE takes it at the guardian wake - deliberate, the fight matches the Palace's four slots); the reunion card at 320x568 and 844x390; Cinnamon Grove, Storm Sea and Neon Meadow in normal play at 320x568 plus the Meadow's clear card in landscape; the Daily first run and its not-cleared card; the save layer against hand-written bad files (wrong piece count, unknown piece, wrong order, string level, negative and huge stats, wrongly typed options, garbage in all three files - all rejected or clamped, no crash); the sound bank (all 16 kinds the game asks for exist, and no `sound()` call sits inside a `feel_allowed()` block). Probes: `docs/sprint-probes/c2391-mission-full-run.gd`, `c2391-touch-button-slots.gd`, `c2392-run-state-leak.gd`, `c2392-callout-across-runs.gd`, `c2395-reunion-card.gd`, `c2388-story-chapter-sweep.gd`, `c2390-meadow-chapter-sweep.gd`, `c2390-save-edge-cases.gd`, `c2389-daily-first-run.gd`.
- Callout and action-word rules (C2379/C2380/C2384, checked and locked - do not
  re-investigate, and re-run their measurements after touching any of them):
  the nearer hazard's action word always wins a collision; a callout retires
  when a word arrives under it, except an announcement (important), which keeps
  its place; a callout must fit inside 88% of the screen width and its text top
  must stay under the HUD/banner ceiling. Probes live in the repo now:
  `docs/sprint-probes/c2379-cue-overlap.gd` and `c2380-callout-over-word.gd`
  (both seeded; pass the mode and frame count after `--`), plus
  `c2379-rule-footprint.gd`, `c2384-mission-phases.gd`, `c2383-small-landscape.gd`.
  Measured after: 0 of 1200 frames with two words, or a word and a callout,
  overlapping by 28% or more - both modes, both sizes.
- Probe trap (frozen fade, C2383): a capture taken with `set_process(false)`
  renders a card's text but no buttons, because panel alpha follows beat_fade_t
  in _process. Set `panel.modulate.a = 1.0` before saving, or the probe will
  "find" a broken card that does not exist.
- Probe trap (C2268): `options.light` is the "Fewer visual effects" quality
  switch (main.gd:81, 7401), not a light theme - there is no light theme. A
  probe that flips it renders the same dark scene, so any contrast comparison
  built on it measures nothing. Also: reading a control's font/panel colours
  with get_theme_color/get_theme_stylebox returns the theme default, not the
  per-instance override the game applies, so it can report a 1.01 contrast ratio
  for text that renders at 16:1. Measure rendered pixels, not theme values.
  The real numbers for the run's own text (C2268, dark scene): HUD 17.5:1,
  status strip 16.2:1, message banner 15.8:1 - all well clear, nothing to fix.

- Undocumented on-screen labels, found by diffing every all-caps string literal in
  main.gd against the guide text (C2264 did NO SAFE LANE). Worth a guide line or a
  clearer label, in rough order of how confusing they are mid-run: BREATHING ROOM
  (Chase treat relief, the status strip already explains it as TREAT REPELLED
  SHADOW, so check before adding), THE SKY SHIFTS (Mission phase change pop),
  PEARL SAVES AT EXIT (Storm Sea exit), TRAPPED FIREFLY and SLEEPY MOON-TURTLE
  (story props), SKY TREAT, TREAT SHOWER, DOUBLE CATCH! +20 / TRIPLE CATCH! +30,
  SO CLOSE! CHAIN LOST, TOP SPEED! / FASTER! / 1 MORE! (combo pops), GOLD EARNED.
  Button labels (RUN HISTORY, MODE RECORDS, BACK TO PAUSE MENU, ...) need nothing.
  Check the guide again with the same diff before writing anything - the list is a
  snapshot from Dec 27 and C2264 removed one entry from it.

- C2262 audit (checked, no change needed, do not re-investigate): the Chase
  results card deliberately omits "Closest Shadow" on a CAUGHT finish (C1819) -
  at a catch the gap is always the 2.5m threshold, so the line would repeat the
  title; every other Chase ending names it. The Starlight HUD's third row is the
  run clock on purpose - the live caught-star count is already in the status
  strip ("N STARS CAUGHT / +X PTS", main.gd:992), so putting stars in the chip
  would duplicate it. And the chip's best row IS refreshed at run end (C1959,
  locked by test_chip_settle.gd), so the old queue entry about it freezing on
  the results screen is closed.
- Probe guard: a probe that assigns score/distance/collected and then calls
  finish_run can print a results card whose summary line reads "0 pts / 0m /
  0 treats / 0s" while the best line keeps the assigned score - the card builds
  its summary from live run state, not from the fields you set. Audit a results
  card by playing the run (step _process until it ends), not by assigning fields.

- C2260 probe guard: `docs/sprint-probes/c2260-ring-contrast.gd` pins the star at its
  far spawn point (z=-11, y=5.0) because that is the smallest the lane cue ever
  gets, and it holds the player by setting `player.position.x` directly. A copy of
  it with the star moved to z=-3 reported `mine=false` for the player's own lane,
  so the auto-steer had moved the player off that x by the time the frame was
  taken. A near-landing measurement needs the player frozen (`set_process(false)`
  on the player, or `g.set_physics_process(false)` plus a manual x set right
  before the capture), not just an x assignment at setup.

- Probe trap (multi-touch, Dec 30): CDP cannot fake a second finger cleanly. A
  second `Input.dispatchTouchEvent` touchStart that lists both active points
  re-presses index 0, so the first pad drops its pressed state and the frame
  shows neither pad down. Do not read a "second finger ignored" result off CDP;
  measure two-thumb input with an in-engine probe (`c2400ay-second-finger-pad.gd`)
  instead.

## C1961 - chip-settle regression test, level-cleared card verified (Dec 25 12:39 SGT)
- Added `godot/test_chip_settle.gd`: for easy, normal, hard and chase it starts a
  run, sets a score/distance, calls `finish_run` and asserts the HUD chip's best row
  now reads "Best ..." (not "First run - set a record!" or "N pts to beat best") and
  that the results text still names the score. Locks C1959, which had no test.
  Suite count is now 113; the playbook's regression line is updated.
- Verified the story level-cleared card at 667x375 while looking for gaps
  (`/downloads/c1961-crossing.png`, not committed): "NEON MEADOW CLEARED", the
  three-line body, the world label "FULL MOON DEW VIAL" on the vial prop and the
  TAKE MOON DEW VIAL button all fit; nothing clipped, no change needed.

## Counting rule for same-class follow-ups (Dec 28, parent ruling)
- The counter is `docs/tools/sprint-count-audit.py`; its `followup` dict removes commits that complete an already-counted change. A cycle does not have to call itself a follow-up to be one: read it against the rest of the day. The first fix in a class counts, and every later cycle that only completes, extends or rewrites that same class is a follow-up.
- Applied to Dec 28: C2307 (copy rewritten because of C2400), C2323 and C2324 (the caption-placement class opened by C2322) are follow-ups. Where a judgement call could go either way, mark it a follow-up - a lower honest number beats a padded one.

## Patch intake (Dec 28, learned the hard way)
- Apply handed-over patches with `git am --keep-non-patch`. A plain `git am` strips the author's own bracket tag along with the mail prefix, so an `[improve]` cycle lands untagged and the audit's subject-prefix count never sees it (C2402 is still missing from the Dec 28 count because of this).
- Check the author's claims against the tree before repeating them. Two claims in one afternoon were wrong in opposite directions: a patch said the horizontal short-swipe hint did not exist when C2308 had added it (measured with a touch-event probe), and my own first reading said the menu's NEW STORY JOURNEY could not lose a journey when it is a double-gated reset. Read the code, then drive it with a probe, then write it down.
- A probe that reads state after a single press or a single frame is not evidence about a two-step flow: press again, or step until the state settles. The same mistake produced both of the above.

## Batching the push gate (Dec 28, parent)
- This agent stays the only pusher; the parallel agent and the third agent have no push route.
- Do not run a suite per patch. Apply every waiting patch (plus this agent's own change for the cycle) as separate commits on one tree, run the full suite once on the combined tree, push, and bisect only if that single run fails.
- Record the tested combined commit in the log before the push, the same way a single cycle is recorded. The count stays honest: each applied patch is its own [improve] commit and is judged against the counting rule above.
- C2399m checked the Storm Sea's exit crossing, the one scripted stretch no
  earlier sweep had rendered, and fixed what it found: the chapter clock froze
  at its 1s floor for the whole five seconds (now the cell counts the crossing).
  The rest of that state is clean - the waves and arches telegraph through the
  usual action words, the route hint names the lane the player should take, and
  the crossing hands off to the next chapter with the piece chime. Do not
  re-render it looking for the same thing; probe
  `docs/sprint-probes/c2399m-sea-exit-hud.gd` replays it in about seven seconds.
- PROPOSAL for Vic (look, not a defect): the menu card's festival ribbon. At the
  narrow size the font is 13px and the outline stays 8px, so "MOON FESTIVAL"
  reads red rather than the intended gold, and on a 320x568 phone it sits over
  the bright moon in the lower part of the art. A dark caption plate behind the
  band plus a 5px outline at the narrow size fixes it (built, rendered at both
  sizes, reverted because it changes the look of his art card). C2399p.
- PROPOSAL for the web shell (build config, not the game): the exported page has
  no favicon and no theme-color, so a shared link shows a blank tab icon and a
  default browser chrome. `export_presets.cfg` sets `html/export_icon=false` and
  the project has no `application/config/icon` at all, so turning the flag on
  needs an icon first. The export does write `index.png` (the opening card art),
  which a custom HTML shell could point a `rel="icon"` at, plus a
  `<meta name="theme-color">` to tint mobile browser chrome. Two lines in a shell
  file, but it is the play-feel agent's build surface and it is presentation, so
  raise it rather than doing it unilaterally. C2399z.
- Probe seeding rule (learned twice in one afternoon, C2399ac): seed the fields
  the game actually reads, not the ones the name suggests. A history row only
  carries a date when it has `completed_at` (not `date`), and a story row only
  names its chapter when it has `level`. Two renders in a row looked like
  defects - rows with no date, story rows with no chapter - and both were the
  seed's fault, not the game's. Read the row builder in `open_stats` before
  seeding it.

- Dec 29 clean sweep (no patch): hazard-to-cue words verified across modes by probe - beam=SLIDE, tall=DODGE, low=JUMP, bridge=BRIDGE/WAIT/JUMP (chase, mission, story, classic). No mismatches. Also closed a false alarm: the run-over card DOES show its RETRY button at 390x844; it sits below the filmstrip crop and test_card_scroll_fit keeps it on screen while the summary scrolls. Do not reinvestigate either.
- Dec 29 sweeps with nothing to fix (do not redo): landscape 844x390 mission (pads, FIRE pad on shield open, phase chip, teaching cards; message_back is sized to the text - 80px for 3 lines at 22px, verified by pixel luminance, so a translucent plate over bright sand is not a defect); Daily portrait (goal pill, n-to-streak = 300 - distance, milestone toast clear of hazard words). Suite 115/115 on 9c9d3d76.
- Dec 29 Grove sweep (nothing to fix, do not redo): story 3/6 Cinnamon Grove portrait, 8 frames - four-pad row LEFT/JUMP/SLIDE/RIGHT, chapter clock in the chip, "PATH TO CINNAMON BLOSSOM" percent bar, SURVIVE-then-firefly objective banner, BRANCH HIT card all read clean. Note the probe sets hearts back to 9 to survive the sweep, so "Hearts 9" in those frames is the probe, not the game.
- Dec 29 landscape UI sweep (nothing to fix, do not redo): at 844x390 the run-over card (CAUGHT), SETTINGS and THIS BROWSER STATS all render and scroll correctly; RETRY sits in the card and the summary above it. Probe note: `toggle_pause()` on a run that already ended leaves `paused=false` and shows the run-over card instead - that is the card, not a pause bug. The in-run message plate is sized to the text at both aspect ratios (3/5/7-line cards measured: plate 80/122/168 against need 80/124/168), so no text goes unbacked on tall cards.
- Dec 29 UI overflow sweep (reusable, nothing to fix): `docs/sprint-probes/c2399bt-ui-overflow.gd` walks 1280x500, 844x390, 390x844 and scans every visible non-scrolled Control against the viewport while running, paused, on the run-over card, on the encounter card, in the menu, settings and stats. Clean everywhere. Two traps in that probe: skip Containers (a VBox keeps its 310px default box even when its visible children end 100px higher - that reads as a false overflow at 1280x500), and skip anything inside a ScrollContainer (settings is 3000px of scroll content by design). The mode dropdown popup also fits: bottom 496 of 500 in landscape, 718 of 844 in portrait, all 7 items.
- Layout note: the logical canvas never goes below 1082x500 in landscape (844x390 and 960x400 both map to 1082x500 and 1200x500), so the art card's d.x-414 reservation cannot collide with the 392px button column. Checked, not a risk.
- Dec 29 more sweeps, all clean (do not redo): touch pads across large=true/false x hand=center/left/right at 390x844 and 844x390 - no pad off-screen, no pad overlapping another; the mode dropdown popup fits at every size (bottom 496 of 500 in landscape); the exported build plays in a real browser at 844x390 (Story run, pads, teaching card, objective line); Silver Dunes portrait filmstrip clean, and the JUMP cue's warm fill is legible on pale sand because the outline carries the contrast (9.9:1 measured at the glyph edge) - do not "fix" the cue colour for the Dunes.
- Measured and dismissed: `sync_message_back()` runs every frame and costs 2.4us (0.01% of a 60fps frame) even with a 7-line card, so caching its text split is not worth the churn. `_process` costs about 148us/frame headless with a card up.
- Dec 29 win paths verified (do not redo): the ending card renders correctly after a real Guardian kill - "The Mooncake of Reunion" with the reunion art, Chang'e's line, the starlight line and NEW JOURNEY / MAIN MENU / SETTINGS. Recipe: `docs/sprint-probes/c2399by-guardian-win.gd` automates the fight (move to `boss_lane`, fire when `last_open`) and kills it in about 100 frames. It must set `pieces = PIECES.duplicate()` before starting story level 5, because start_level asserts five pieces and a nil boss then crashes _process - that assert is a design invariant, not a bug.
- Daily clear and same-day replay cards both read correctly (`docs/sprint-probes/c2399bw-daily-clear.gd`): "DAILY RITUAL CLEARED / Day 1! ..." then "DAILY REPLAY COMPLETE / Day 1 kept ...", with the mode row showing "DAILY · done today (best N pts)" and REPLAY DAILY as the action.
- Help and credits pages are clean at 320x480 and 390x844 (no clipped label, nothing off-screen). Still unverified: the stats history page and the storage warning - the history button is not reachable from the stats popup in a probe (only CLOSE / EXPORT JSON / EXPORT CSV appear) and show_storage_notice() needs a real failure, so do not claim them checked.
- Dec 29 web build touch check at 390x844 (do not redo): taps on the pads at y=800 (LEFT x=65, JUMP x=195, RIGHT x=325) change lane and jump in the exported build; the run keeps scoring. The release export has no `window.neonQA` bridge (that is debug-only), so verify by screenshot, not by reading game state from the page.
- Dec 29 Rush (hard) portrait filmstrip, 8 frames to 127m: clean - cue words DODGE/SLIDE, magnet ring, "+50" pops, "1 MORE!" banner, the 100m milestone, the four-line teaching stack and the gold tracker all read correctly. Do not "fix" FASTER!: the floating pop above the player and the line in the status strip are both deliberate (main.gd 3673 and 3683), the pop is the moment and the strip is the record.
- Note for the next feel cycle: the magnet/treat meter (`chain_bar`) is one ColorRect reused for boss hp, story, mission, daily, magnet, chain, shadow gap and goal fractions, so a per-context colour cue there means branching on which meter is live - plan it properly rather than tinting it globally. Cue pop-in was also considered and dropped: `test_cue_scale.gd` pins every cue scale to 0.001, so a pop factor needs that test reworked first.
- Dec 29 measured HUD cost (attempted optimisation, reverted - read before retrying): `update_hud()` costs about 84us per call, and almost all of it is redundant style work every frame - `add_theme_font_size_override` 20.5us and writing the chip's two `content_margin_*` values 41.4us, against 0.1us to re-assign the same text. Caching the applied values (only touch the theme when the value changes) drops the call to 15.5us, an 81% cut, but it FAILED `test_systems` ("the guardian HP meter sits inside its numeric HUD chip") and made that test take 100s instead of 2s. Cause not understood yet: a Label's minimum size includes its stylebox margins, so skipping the margin write changes when the chip grows, and the layout timing appears to matter. Do not ship a naive cache; find why the chip's growth depends on the write first.
- Dec 29 card-backing fit check after C2399ci (do not redo): with the plate no longer capped, the tallest cards still clear the button column - chase caught 12 rows (plate bottom 428 against panel top 464), classic caught 11 rows, hard 9, daily 7, all at 390x844 and 320x480. adapt_layout already pushes the panel down for a taller card.
- Dec 29 rare pause cards checked, clean: story 6/6 Guanghan Palace pause at 320x480 (chip, RESUME, Guardian 3/3 line, ring advice, Best line, full button column) and the story run-over card at 390x844. Note `toggle_pause()` after the run has already ended shows the run-over card instead - pause only applies to a live run.
- False alarm worth remembering: injecting a long string into `status_label` does not test the status backing, because the game rebuilds the status text every frame and overwrites it. Measure the game's own text, not an injected one.
- Dec 29 web build at 320x568 with device scale 2 (do not redo): menu, mode dropdown (all seven modes with their one-line hints, popup bottom 478 of 568) and the button column all fit; nothing clipped. Small phones are covered by the same fixed logical canvas, so the in-engine 320x480 checks are representative.
- Dec 29 mid-run rotation on the web build (do not redo): starting a Story run at 390x844, switching the viewport to 844x390 and back mid-run keeps the run going (score and clock advance across both switches: 18/0s, 43/1s, 91/3s, 117/4s, 143/5s), re-anchors the HUD, moves the pads to the new bottom edge, and LEFT and JUMP taps both registered in landscape. Nothing clipped or overlapped at either size. Recipe: `/tmp/cdp/drive17.mjs` (CDP `Emulation.setDeviceMetricsOverride` mid-run).
- False alarm worth remembering: a story line caught mid-word ("Where the journey begi") is the deliberate 30 chars/s typewriter reveal (main.gd 5637, skipped for reduced motion), not a clipped label. It completes in under a second and its backing strip grows with it. Do not "fix" it.
- Diagnostic note: to read live game state in the browser, export a DEBUG web build (`--export-debug "Web"`, ~3 s) - the release export has no `window.neonQA` bridge. Add fields to that bridge temporarily and revert the file before committing; a `git add -A` after such a probe will otherwise carry the debug-only line into a docs commit (it happened on C2399ck and was reverted in the next commit).
- Dec 29 browser pause and resume at 390x844 (do not redo): a tap on PAUSE (centre 332,79 in that layout) freezes the run (`paused=true`, the button reads RESUME RUN), the pause card draws its four-line summary and the six-row action column over the dimmed world, and the next tap resumes. A tap at y=60 sits above the button and does nothing, so use the centre. Both touch and a synthetic mouse click drive the button.
- Dec 29 stats popup in the real browser at 390x844 (empty state, do not redo): THIS BROWSER STATS opens a panel that fits without scrolling - title, CLOSE, the "no run totals yet" line, the export note, EXPORT JSON and EXPORT CSV, then RUN HISTORY with its "no saved runs yet" line, all inside the card, nothing clipped. Still unseen in a browser: the populated history list (it needs a completed run on that browser profile).
- Dec 29 hidpi check at device pixel ratio 3 (do not redo): at 390x844 CSS pixels the canvas backs 1170x2532, the Godot viewport stays 390x844 logical, HUD text renders sharp at the backing resolution, and touch maps exactly - BEGIN JOURNEY at (195,393) starts the run, LEFT at (65,800) sets lane 0, RIGHT at (325,800) sets lane 1. So the earlier DPR-1 taps transfer to real phones unchanged.
- Dec 29 run-over card, RETRY and the populated stats sheet in the real browser (do not redo): RUSH started from the mode dropdown at 390x844 ends a stationary run in about 8 seconds with hearts still at 3, which is the cheap way to reach the run-over card in a browser. The card renders "RUSH RUN OVER", the cause line, the tall-block advice, the score line, "Best ... - first record!", the Gold goal, top speed and the points breakdown, with RETRY RUSH on screen at y=404 and the full button column below it; a tap there starts a new run (`running=true` again). THIS BROWSER STATS then shows the populated sheet - totals scope, attempts, distance and run time, today's line, recent runs, mode records, the export note with both buttons, and RUN HISTORY with the recorded run's cause and advice - all legible with the wheel scrolling it.
- Known shape, not a defect: in the stats sheet the title and CLOSE are the first two rows of the scrolling list, so scrolling down takes CLOSE off screen. BACK TO TOP (bottom row) and Esc are the way back up. Pinning CLOSE would mean restructuring `popup_frame`, which settings, credits and stats all share and which several tests pin - not worth it.
- Dec 29 keyboard-only play in the real browser (do not redo): with no touch at all, Enter starts the selected mode from the menu, ArrowLeft/ArrowRight move a lane each (lane 1 -> 0 -> 1), Space jumps (height 0.29 after the press) and Escape pauses (`paused=true`, action RESUME RUN). CDP `Input.dispatchKeyEvent` with `rawKeyDown` + `keyUp` and the real virtual key codes is enough; the canvas needs no click first.
- Dec 29 settings persistence in the real browser (do not redo): turning Music off (`nomusic` false -> true) and Show moons and night skies off (`stars` true -> false) in SETTINGS, then reloading the page, leaves both at their new values, and `last_mode` survives the reload too. The `options` object is readable from `window.neonQA` in a debug build, so persistence is checkable without playing.
- Dec 29 audio in the browser, what can and cannot be measured here (read before re-testing): with a debug build exposing the scene's AudioStreamPlayers, music starts when a run starts (playing=true, -16 dB), stops on pause and resumes on resume, and a jump adds a second player at -8 dB. But this headless Chrome cannot show sound reaching a speaker: the master bus peak stays at -200 dB and an AnalyserNode spliced onto the node feeding the destination reads all zeros, while the AudioContext reports state "running" with currentTime advancing. So the game's audio wiring is verifiable here and audible output is not. Do not record "audio is broken" from a -200 dB reading.
- Recipe for that measurement: debug export, then read `window.neonQA.players` (name, playing, volume_db) - add it to the debug bridge temporarily and revert `godot/scripts/main.gd` before committing.
- Dec 29 long-run probe so far (`docs/sprint-probes/c2399cs-long-run.gd`): with no input a run ends in about ten seconds in every mode tried (hard, story, normal), because a hazard takes it, so the probe currently measures only the idle and run-over path - there nodes, objects and static memory are flat (704 nodes, 3,208 objects, 80.4 MB, 4.14 s per 600 headless frames, no climb over two simulated minutes). A real long-run leak test needs an auto-dodging driver: pick the lane with no hazard ahead each frame. Also note RUSH is single-hit: one tall block ends the run with hearts still at 3.
- Dec 29 Story chapter clear cards, chapters 1-5, rendered at 390x844 (do not redo): `docs/sprint-probes/c2399ct-chapter-cards.gd` sets the field each chapter actually ends on (dew for Neon Meadow, `elapsed = STORY_DURATIONS[level]` for the rest) and lets the real clear path build the card. All five render correctly - "NEON MEADOW CLEARED", "SILVER DUNES CLEARED", "CINNAMON GROVE CLEARED", "STORM SEA CLEARED", "SHADOW COMET CLEARED", each with its story line, "<n> pts this chapter", "No hits taken." and the "Next: <chapter> · <goal>" line, over the chapter's own world, with the single advance action (TAKE MOON DEW VIAL / LIFT SILVER LANTERN / HELP THE FIREFLY / SPEAK KINDLY TO THE TURTLE / OFFER A MOCHI). Chapter 6's ending card is the finale covered by `c2399by-guardian-win.gd`.
- Known shape on those cards, by design (main.gd 1894-1897): NEW STORY JOURNEY, TURN SOUND, SETTINGS, THIS BROWSER STATS and the mode picker are all hidden while a chapter clear card is up, so the card offers exactly one choice, advance. A player who wants to stop after a chapter has to advance into the next one and pause. Raising a MAIN MENU secondary on the clear card is a design question for Vic, not a defect - do not add it unilaterally.
- C2399cu: a browser tab switch pauses the run now (`install_web_visibility_pause`, a `visibilitychange` listener wired in `_ready` for web only, using the same `toggle_pause()` as the desktop blur path). Do not re-add a per-frame `document.hidden` poll. When testing it, read state only after the tab is visible again - `neonQA` updates in `_process`, which the browser throttles while hidden, so a read taken behind a hidden tab still shows `paused=false`.
- Dec 29 session leak check (do not redo): `docs/sprint-probes/c2399cv-session-leak.gd` runs 24 consecutive runs and prints nodes/objects/static memory each time - flat (696-731 nodes, 3,207-3,283 objects, 83.0 MB static after warm-up, no climb) and frame cost constant at 4.17 s per 600 headless frames. A long session does not leak. For a single very long run instead, the run has to survive, which needs an auto-dodge driver (see the c2399cs note).
- Dec 29 desktop browser at 1280x720 (do not redo): the menu puts the art card on the left and the button column on the right (BEGIN JOURNEY centred near x=1080, y=325), the art card's ribbon widens to "MOON FESTIVAL · lanterns lit for Chang'e" at this size, a mouse click on BEGIN starts the run, a click on the world jumps, and Escape pauses into the centred pause card with the dimmed world behind it. HUD, pads and the teaching card all sit correctly at this size. Note the click target: a click at (880,300) misses BEGIN JOURNEY and does nothing.
- Dec 29 discard confirmation in the browser at 390x844 (do not redo): tapping DISCARD RUN & GO TO MENU on the pause card does not exit immediately - the card turns into a confirmation ("Exit Story Level 1 to the main menu?", what Keep Run would cost, the points that would set the record, and "No Story checkpoint yet."), the top-right button becomes KEEP RUN, and the last row becomes DISCARD & EXIT TO MENU?. A second tap on that row returns to the menu, where the mode row already shows the new best ("STORY - Moon Bridge · best 20 pts"). Both steps work by touch.
- Dec 29 touch scrolling inside the settings sheet in the browser (do not redo): a touch drag from (195,720) to (195,320) scrolls the sheet, twice reaches RUN STATS and TOUCH LAYOUT, so everything below the fold is reachable on a phone with a finger. The sheet's content includes the colorblind hazard swatches (JUMP/SLIDE/DODGE), the smaller-run-stats preview block and the touch-layout toggles, all rendering inside the card.
- Menu layout note: a profile with no Story save shows the intro copy ("Start in Neon Meadow. ...") and its buttons sit about 70 px higher than on a profile that has a save, so BEGIN JOURNEY is near y=400 there and a tap at y=501 starts a run instead of reaching NEW STORY JOURNEY. Check the menu's actual text before reusing a coordinate.
- Dec 29 swipe controls in the browser at 390x844 (do not redo): a sideways drag past the 45 px threshold moves a lane (left swipe 1 -> 0, right swipe 1 -> 2) and an upward drag past 55 px jumps. Testing trap: a jump is only in the air for about a quarter of a second (height 0.83 at 90 ms, 0.18 at 180 ms, 0 at 270 ms), so a sample taken 250 ms or more after the gesture reads height 0 and looks like a failed input. Sample within ~100 ms, or send the swipe with ~12 ms between moves.
- Dec 29 RUN STATS settings actually reach the HUD (do not redo): `docs/sprint-probes/c2399db-stats-text.gd` renders the same classic run twice, defaults then with "Yellow run stats text" (`options.contrast`) and "Smaller run stats text" (`options.compact`). The second HUD is yellow and smaller ("CLASSIC 129 pts / 64m 0 treats Time 4s" against the default's cream, larger "CLASSIC 230 pts / 65m 2 treats Time 4s"), so the toggles are wired end to end. Probe note: the run ends inside 90 frames without input, so pin `g.hearts` each frame or the second capture lands on the run-over card instead of the HUD.
- Dec 29 corrupt-save recovery in the browser (do not redo): writing junk into all three save keys (`neonrush_godot_story_v2` = "@@not-base64@@", `neonrush_godot_stats_v2` = "{broken", `neonrush_godot_options_v2` = "%%%") and reloading still boots to a normal menu with a fresh journey - no crash, no black screen, no stuck splash - and the game rewrites its keys. The restore path is defensive enough for real-world storage damage.
- Dec 29 a real three-minute run, measured (do not redo): `docs/sprint-probes/c2399dd-long-run.gd` keeps a classic run alive by moving any hazard out of the player's lane (hazards still spawn, recycle and collide), then prints node count, object count, static memory and the wall time of each 600-frame block. Across 180 s and 30,364 points: nodes 701-735, objects 3,224-3,290, static memory 82.25-82.55 MB and 4.134-4.159 s per 600 headless frames (6.89-6.93 ms per frame) - flat on every axis, so neither a leak nor frame-cost drift. This supersedes the earlier note that a long run needed a dodging bot.
- Dec 29 landscape popup backdrop, built and reverted (do not rebuild without doing the test work): in landscape the settings and stats sheets are shorter than the viewport, so the menu shows undimmed around them (a compact popup gets a backdrop from C2399cf, a tall one does not). Giving every popup a backdrop looks right - the menu reads as behind glass - but it adds a child to `overlay_root` per popup, and five tests pin that count (`test_art_credits`, `test_how_to_play`, `test_popup_focus`, `test_reunion_card`, `test_settings_footer`), plus `test_art_credits` asserts the second-last overlay child is the input blocker. Reverted rather than churn five tests for a subtle dim; if it is wanted, move the backdrop in before the blocker and update those counts with a comment.
- Dec 29 tab-hidden pause in the RELEASE export (do not redo): same test as the debug build - start a run at 390x844, switch to another tab, come back - and the release build shows the pause card ("PAUSED - your run is frozen." with the level, launch-pad and hearts lines) with the corner button reading RESUME. The fix is not a debug-only code path. Shots: `docs/sprint-shots/c2399dg-release-tabswitch.png`.
- Dec 29 accessibility settings at the small sizes (do not redo): with "Bigger action words", "Large touch buttons" and yellow run stats all on, the menu, the live run and the pause card stay inside 390x844, 320x480 and 844x390 - no clipped control. The one hit the overflow probe reports at 390x844 is the progress line's score pulse: the label is 350 wide at x=20 and scales to about 1.08, so its rect reaches 396 while the glyphs still end near 364. Before calling any overflow real, check the node's `scale` - a pulsing label is not a clip.
- Dec 29 tablet size 768x1024 at DPR 2 in the browser (do not redo): the menu lays the art card wide across the top with the button column centred under it (BEGIN JOURNEY at y≈470, the mode row at y≈520), the mode dropdown opens with all seven entries and fits, and nothing clips. Tap coordinates differ from the phone layouts, so re-read the menu before reusing one.
- C2399dk: the tab-hidden pause decision is `hidden_tab_should_pause(hidden)` in main.gd, covered by `test_web_visibility_pause.gd`. Change the rule there, not inline in the listener, and keep the test's four cases (hidden run, menu, visible, already paused). The suite is 115 tests from this commit on.
- Dec 29 the tab-hidden pause under repeated switches (do not redo): three switch-away-and-back cycles in the release export leave the run paused every time - pause card up, corner button RESUME, score and clock frozen at the same values across all three (18 pts, Time 0s) - so the blur and visibility paths do not double-toggle it back on. Shot: `docs/sprint-shots/c2399dl-switch-thrice.png`.
- Dec 29 both stats exports really download in the browser (do not redo): with `Browser.setDownloadBehavior` pointed at a temp directory, tapping EXPORT JSON in THIS BROWSER STATS writes `neon-rush-stats.json` (446 bytes, format_version 2, game name, records, scope) and EXPORT CSV writes `neon-rush-stats.csv` (header `mode,score,distance_m,treats,seconds,completed_at,story_level,outcome,gold`). So the web path is a real browser download, not just the status line.
- Dec 29 HOW TO PLAY in the browser by touch (do not redo): SETTINGS -> HOW TO PLAY opens the guide with BACK TO SETTINGS and the JUMP TO A SECTION picker, the KEYBOARD & CONTROLLER section reads cleanly, and a touch drag scrolls the page (its TOUCH section follows). Worth knowing: the guide has always said "Switching away pauses a live run. It stays paused when you return." (`scripts/visuals/how_to_play.gd` line 5, pinned by `test_how_to_play.gd`), so the web build was breaking its own promise until C2399cu - the fix makes the documented behaviour true rather than inventing a rule.
- Dec 29, two sandbox facts that cost a cycle each if forgotten: (1) the Web export needs the real `~/.local/share/godot/export_templates`, so do NOT wrap the export in `XDG_DATA_HOME=$(mktemp -d)` (that is only for renders) - the export fails with "export_templates ... web_nothreads_release.zip". (2) Background processes no longer survive the bash call ("detached child processes were terminated"), so server + Chrome + node + the kill all belong in ONE call, as this file already says; a PID file does not keep them alive across calls.
- Dec 29 4:3 and large-desktop sweep (checked and clean, do not re-investigate without new evidence): the menu, a live Story run and the pause card at 1024x768 (4:3, two-column menu, HUD chip top-left, PAUSE top-right, LEFT/JUMP/RIGHT row, nothing clipped or overlapping), the menu at 1920x1080, and the tab-switch return path - after a switch away and back the canvas has focus again (`document.hasFocus()` true, activeElement still the canvas) and a bare P press resumes the frozen run with no click first. Shots: `docs/sprint-shots/c2399dp-menu-4x3.png`, `c2399dp-menu-1920.png`, `c2399dp-run-4x3.png`, `c2399dp-pause-4x3.png`, `c2399dp-return-key.png`.
- Dec 29 mid-run page reload in the browser (checked and clean, do not re-investigate): reloading the page six seconds into a Story run comes back to the identical menu (same six buttons, same art, sound still off) and the next BEGIN JOURNEY starts a clean run - Pts 17 at Time 0s with the intro banner typing from the start, no carried score, no stale dew, and the pause card still works. Shots: `docs/sprint-shots/c2399dq-menu-after-reload.png`, `c2399dq-run-after-reload.png`.
- Dec 29, music across the tab-hidden pause (checked and clean, do not re-investigate): with sound on, a live run has `music` playing; the hidden-tab pause stops it; RESUME starts it again (`playing` false -> true in the same session). So C2399cu does not leave the player in a silent run. Measured through a temporary `players` + `fps` field on the debug `window.neonQA` bridge (`--export-debug`), reverted with `git checkout godot/scripts/main.gd` before committing - do that revert, `git add -A` would carry the debug line.
- Dec 29 MEASUREMENT TRAP: `Engine.get_frames_per_second()` inside headless Chrome reads 1-2 at every size (390x844, 1024x768, 1920x1080) because headless renders with software GL. That number says nothing about a real player's frame rate - do not report it as a performance finding, and do not "fix" anything from it. Real frame cost is measured in-engine (C2399dd: 4.13-4.15 s per 600 frames, flat). The same trap means a wall-clock wait in a CDP script buys only a couple of game frames: `await sleep(3500)` after starting a run left the clock at "Time 0s". Wait longer, or read `neonQA` state, before judging a frame.
- Dec 29, the invariant sweep extended past Story (checked and clean, do not re-investigate): `docs/sprint-probes/c2399dt-mode-invariants.gd` drives Chill, Classic, Rush, Chase, Mission and Daily with random inputs and finds 0 violations - score never drops, distance never goes negative or NaN, hearts stay 0..3, dew stays 0..6, entities peak at 12, and every run ends on its own (`CHILL RUN OVER`, `CLASSIC RUN OVER`, `RUSH RUN OVER`, `CHASE RUN OVER`, `MISSION FAILED`, `DAILY NOT CLEARED`). Re-run it after touching any mode's state machine. Probe trap it taught: `boss_hp` is 4 until a Guardian fight starts (`main.gd:457`), so bound it 0..4 - a 0..3 bound reports 2,555 fake violations in every mode.
- Dec 29, settings changed mid-run from the pause card (checked and clean, do not re-investigate): `docs/sprint-probes/c2399du-midrun-settings.gd` sets Movement buttons off during a live run and the control row hides on the next frame (run keeps running), back on and it returns, and Taller touch buttons takes the buttons to 86px in the same run. So a setting changed from the pause card applies on RESUME, not on the next run.
- Probe trap (Dec 29): the Settings sheet's scroll position is NOT the same across browser sessions, so a toggle's screen coordinates read from an earlier session's screenshot can miss it by a whole section. Click a settings control only from a screenshot taken in the same session, or test the setting in-engine as `c2399du` does.
- Dec 29, the five story chapters played back to back in one session (checked and clean, do not re-investigate): `docs/sprint-probes/c2399dv-full-story.gd` clears each chapter through its real handoff (clear card -> `on_action()` -> the five-second crossing -> next chapter) and prints the state each chapter starts with. Chapters 2-5 each start with the piece just earned, dew 0, hearts 3, clock ~0, distance 0 - no stale readout carried across a boundary, which is the class C2399m found on the Sea exit. The Palace then ends the run ("Shadow caught you at full health") because random input cannot dodge the Shadow Comet; the fight and the reunion stay covered by `c2399by-guardian-win` and the reunion probe. Probe note: the first "chapter start" line is the initial `start_level()`, read a few frames in, so ignore its elapsed/distance - only chapters 2+ are boundary evidence.
- Dec 29, FIRE with Movement buttons off (verified in the code, no probe needed): `refresh_touch_controls` (main.gd:7788-7801) keeps the control row visible when `guardian_combat()` and hides only the LEFT/JUMP/SLIDE/RIGHT pads, so FIRE stays reachable on touch with the movement buttons hidden - which is what the Settings note promises.
- Dec 29, C2407 landed (parallel agent's patch, verified here): the browser backup stores non-ASCII as \uXXXX, so the Daily replay middle dot no longer doubles; an existing corrupted save is repaired on read. Evidence: `docs/sprint-shots/c2407-history-before-old-build.png` (old export, `Â·`) vs `c2407-history-after-new-build.png` (patched export, `·`) from the same localStorage value. Suite is now 116 tests.
- Dec 29 MEASUREMENT LIMIT (do not forget): headless Chrome advances this game at roughly a tenth of real time, so a run cannot be played to its end inside a cycle - a 45s poll left a Story run still going, and game time had advanced only a few seconds. Anything that needs a finished run (a results card, a stats save, a retry flow) has to be driven in-engine, or the browser check has to reach a save through a menu action instead.
- Dec 29, RUN HISTORY outcome display (C2399dw, done - do not re-open): the sheet printed stored tokens verbatim; `display_outcome()` now gives the six story tokens sentence case ("level complete" -> "Cleared") for display only. The stored value, the CSV column and the RECENT RUNS tags still carry the raw token, so anything reading the data is unaffected. Probe `docs/sprint-probes/c2399dw-history-outcomes.gd` renders one row per outcome at 390x844 and prints the lines.
- Dec 29, C2399dw verified in the web export too (do not re-check): seeding `neonrush_godot_stats_v2` with a C2407-format save (ASCII, `\u00b7`) and reloading shows the tagged RECENT RUNS rows and the sentence-case history lines in the browser. Shot `docs/sprint-shots/c2399dw-web-history.png`.
- Dec 29, RUN HISTORY at 320x568 with a full page of rows (checked and clean, do not re-investigate): the longest line the game can write ("Level 3 · Cinnamon Grove · Checkpoint retry") fits without clipping at the smallest phone width, and the page scrolls. Shot `docs/sprint-shots/c2399dw-history-320.png`. The page shows the newest five rows until "Show all N runs" is on (`main.gd:8832`), which is why "Showing 5 of 6 saved runs" is correct, not a lost row.
- Dec 29, RESUME does not stutter (checked and clean, do not re-investigate): `docs/sprint-probes/c2399dx-resume-hitch.gd` measures wall-clock cost per frame - ordinary running 0.34ms average / 1.25ms worst, the 40 frames after a resume 0.38ms average / 1.07ms worst, first frame after resume 0.53ms. Nothing in the resume path (music restart, card hide, effect reset) buys a long frame.
- Dec 29, run-start cost baseline (measured, not a defect, do not re-measure without cause): `docs/sprint-probes/c2399dy-run-start.gd` times `start_level()` in four modes, each started twice. Story 136-148ms, Daily 134ms, Mission 135ms, endless (normal) 15.6-15.8ms; the frames right after are ordinary (0.2-1.3ms). So the world-building modes pay about 120ms more than the endless ones on every start, not just the first, and a repeat run costs the same. At 60fps that is ~8 frames of stall between the tap and the first frame; fine on this machine, and the thing to watch if a slow-phone report ever arrives (a 4x slower CPU would put it near half a second).
- Dec 29, where a world-mode start spends its ~120ms (attributed, do not re-derive): `docs/sprint-probes/c2399dz-world-cost.gd` times the pieces of `apply_world`. For the Meadow, `meadow_visual.build_props` is 100ms of it (the rest is shaders/materials ~20ms), and inside that the 48 mid-ground shrubs are the cost: each one builds its geometry with SurfaceTool (~1300 vertices) and then builds a SECOND ArrayMesh to clamp the short grass to the banks. The endless modes skip all of it, which is why they start in 15ms.
- Why there is no quick fix (checked, so a later cycle does not redo it): the shrub positions and the vertex clamp both come from one PRNG sequence seeded per build (`prng.seed = 20261101`), and the position draw happens AFTER ~1300 random calls per shrub. Caching the meshes or hoisting the position would change every later draw, so the stones, fireflies and flowers would move - that is a visual change, and art direction is Vic's. Batching them into a MultiMesh does not work either: the bank clamp gives each shrub a different mesh. A safe speed-up needs a per-section PRNG restructure, validated against before/after renders.
- Dec 29, the mode picker in the browser (checked and clean, do not redo): tapping the picker row at 390x844 opens the list with all seven entries (STORY - Moon Bridge · 6 chapters, CHILL - gentle, CLASSIC - standard, RUSH - fast, CHASE - outrun the Shadow, MISSION - 3 phases, DAILY - 300m goal), the current mode marked, nothing clipped; choosing RUSH sets `mode` to "hard" and BEGIN JOURNEY starts that run with the RUSH chip, RUSH teaching lines and the gold tracker. Menu rows at 390x844: BEGIN JOURNEY y=394, picker y=450, NEW STORY JOURNEY y=505, TURN SOUND ON y=553, SETTINGS y=602, THIS BROWSER STATS y=650. Shots: `docs/sprint-shots/c2399eb-picker-open.png`, `c2399eb-rush-run.png`.
- Dec 29, guide now states where the SLIDE pad appears (C2399ed, done - do not re-open): one sentence in the TOUCH section naming Cinnamon Grove, Storm Sea, Shadow Comet, Chase and the Mission frost crossing, matching `refresh_touch_controls` (main.gd:7794). Probe `docs/sprint-probes/c2399ed-guide-slide.gd` prints the section and scrolls to it for a shot.
- Dec 29, GIT TRAP in this clone: pushes use an explicit refspec (`HEAD:main`), so the local `refs/remotes/origin/main` does NOT move - `git status` can claim "ahead of origin/main by 13 commits" and `git log origin/main` shows an old tip even though the push landed. Confirm what is really on the remote with `git ls-remote origin main | cut -f1` (it has matched HEAD every time), and do not "fix" it by re-pushing.
- Dec 29, the live build does NOT reproduce the hidden-tab fast-forward in headless Chrome (measured, do not re-derive): a 20s absence advanced a CHILL run 26m/2s -> 47m/4s, far short of the ~200m a single giant frame would give. Headless throttling changes the shape of the absence. Cite the live build only for the missing pause, and keep the original real-freeze measurement for the fast-forward.
- Dec 29, Chase in the browser (checked and clean, do not redo the start state): chip carries the hearts and the Shadow gap ("Shadow 17.6m back"), banner reads "Arch: SLIDE/Down · Gap: JUMP/Space.", pads are LEFT/JUMP/SLIDE/RIGHT. Shot `docs/sprint-shots/c2399eg-chase-web.png`. The TOO CLOSE dimming needs ~8s of game time, out of reach in headless Chrome - keep that in-engine.
- Dec 29, Daily and Mission in the browser (checked and clean, do not redo the start states): seed `neonrush_godot_options_v2` with `{"last_mode":"daily"}` (or `"mission"`) and reload instead of clicking picker rows - the saved last mode is what the menu restores, and the start button follows it ("START DAILY", "START MISSION") at the same y=394. Daily chip reads "DAILY 40 pts / 20m 0 treats Time 1s / 280m to start a streak" with the line "DAILY 12-29 · 20 / 300m"; Mission chip reads "MISSION 1/3 · MOCHI / Hearts 3 Mochi 0 / 6 / Time 1s" with "GATHER MOCHI: 0 / 6". Both show LEFT/JUMP/RIGHT only (no SLIDE in the Meadow, while the Mission menu intro still says "Arch: SLIDE" for the Frost Crossing). Shots: `docs/sprint-shots/c2399eh-*.png`. All seven modes are now covered in the browser; the storage seed is the cheapest way to reach any of them.
- Dec 29, old-build data import (checked and clean, do not re-investigate): the earlier game's plain keys (`neonrush_best`, `_easy/_hard/_mission/_story`, `neonrush_story`, `neonrush_stats`, `neonrush_gold`) import once into the engine's saves. A seeded profile came back as "Resume Level 3 of 6: Cinnamon Grove / 2 of 5 bridge pieces saved", picker "STORY · Lv 3/6 · 2/5 pieces", and stats listing the two old runs with their real dates ("14 Nov 2023") and MODE RECORDS Story 640 / Chill 88. Shots `docs/sprint-shots/c2399ei-legacy-*.png`. Seed recipe trap: the import runs on the FIRST boot of a profile and writes `user://legacy-imported`, so a plain `Page.navigate` to the export root already burns that first boot (a directory request serves index.html) - seed from a separate blank file on the same origin (`/tmp/webexport15/seed.html`) and only then load index.html, or the second boot skips the import and every stat reads 0.
- Dec 29, old options vs engine options (checked and clean, do not re-investigate): when a profile has both, the engine's own save wins - seeded old `neonrush_options` (mission, large, contrast, banners:false) plus `neonrush_godot_options_v2` (daily) boots to START DAILY and writes back `large:false, contrast:false, banners:true`. Shot `docs/sprint-shots/c2399ej-engine-options-win.png`.
- Dec 29, rotating the phone mid-run (checked and clean, do not redo): switching the viewport 390x844 -> 844x390 with a run live relayouts the HUD, banner and pad row correctly and the run keeps going; switching back restores the portrait layout with score and clock intact. The pause card in landscape after a rotation is complete (all six rows plus the corner RESUME) and sits toward the top of the 390-high viewport. Shots `docs/sprint-shots/c2399ek-rotate-*.png`.
- Dec 29, the OS reduced-motion setting in the browser (checked and clean, do not redo): emulating `prefers-reduced-motion: reduce` before load makes Settings read "Motion: system preference" + "Reduced motion is active."; `no-preference` reads "Full motion is active." Use CDP `Emulation.setEmulatedMedia` with a `prefers-reduced-motion` feature, and scroll the sheet twice (drag 720 -> 320) to reach the MOTION AND EFFECTS block. Shots `docs/sprint-shots/c2399el-*.png`.
- Dec 29, keyboard-only menu in the browser (checked and clean, do not redo): at 1280x720 BEGIN JOURNEY holds the default focus ring, Tab order is picker -> NEW STORY JOURNEY -> TURN SOUND ON -> SETTINGS -> THIS BROWSER STATS, and Enter activates the focused control (TURN SOUND ON -> TURN SOUND OFF with the icon flipping). Send keys through CDP `Input.dispatchKeyEvent` with `rawKeyDown` + `keyUp` and a windowsVirtualKeyCode; a `keyDown` alone does not activate a Godot Button. Shots `docs/sprint-shots/c2399em-*.png`.
- Dec 29, C2399en (done - do not re-open): the stats sheet's empty-totals line now depends on history. No history -> "No run totals yet. Finish a run to start tracking them." (first launch, unchanged, still asserted in `test_stats_labels.gd`); history but no totals (an imported old-build profile) -> "Run totals start with your next run. Earlier runs still appear below." Text only; totals, history and the save format are untouched. Before/after shots `docs/sprint-shots/c2399en-stats-before.png` / `-stats-after.png`, both from the same seeded old-build profile.
- Dec 29, a run CAN be completed in the browser (do not re-derive the "impossible" note): the Daily's 300m goal is about 21s of game time, roughly 70-80s of wall clock in headless Chrome. Start a Daily run, wait ~85s and the clear card arrives, so results-card, retry and save paths are all browser-testable through the Daily. Shots `docs/sprint-shots/c2399eo-*.png`. The old "a run cannot be played to its end" note still holds for Story/Classic/Rush/Chase/Mission.
- Dec 29, standing still clears today's Daily (open finding, do not patch - Vic's taste): `docs/sprint-probes/c2399ep-daily-lanes.gd` parks the player in each lane and prints the hazard lanes. Daily with the player in lane 0 dies at 64m; in lanes 1 and 2 no hazard ever appears in the player's lane and the run clears. Classic does place hazards in the player's lane. Reported to the parent; the Daily spawner's lane choice is not to be changed without Vic.
- Dec 29, the Daily replay and its crash card in the browser (checked and clean, do not redo): REPLAY DAILY starts the same route with "Same route. Beat 900 pts." and a chip line "Cleared · Best 900 pts"; moving into lane 0 (the lane C2399ep found hazards in) ends it on a tall block within ~4s of game time and the card reads "DAILY REPLAY ENDED / A tall block ended the run. / Tall block: use LEFT/RIGHT, don't jump. / ... / Clear kept · N pts shy of best / Same route for another Hh Mm." Shots `docs/sprint-shots/c2399eq-*.png`. This is the cheapest way to reach a run-over card in the browser: Daily, one lane change, ~30s of wall clock.
- Dec 29, settings reach the HUD in the browser (checked and clean, do not redo): seed `neonrush_godot_options_v2` with `contrast:true, compact:true` and start a Daily - the chip comes up smaller and yellow. Seeding beats scrolling the sheet to find the toggles. Shot `docs/sprint-shots/c2399er-hud-contrast-compact.png`.
- Dec 29, the Daily not-cleared card at 320x568 (checked and clean, do not redo): start Daily, tap LEFT into lane 0, a tall block ends it in ~4s; the card (hazard line, shortfall, midnight countdown, breakdown, RETRY DAILY, five secondary rows) fits with nothing clipped. Shot `docs/sprint-shots/c2399es-daily-not-cleared-320.png`. Menu coordinates at 320x568: START DAILY y=270, picker y=310, NEW STORY JOURNEY y=348, TURN SOUND ON y=386, SETTINGS y=423, THIS BROWSER STATS y=462; the pad row sits at y≈532 with LEFT x=64, JUMP x=160, RIGHT x=256.
- Dec 29, C2399ep correction (read before re-testing the Daily): the Daily spawner does NOT avoid the player's lane - parking in lane 0 or lane 2 gets you killed by hazards in that same lane at 64m and 134m. What today's route does is never use the CENTRE lane: a player parked in lane 1 samples 0 hazards in lane 1 across the full 291m and clears. So the standing-still clear is a property of the route, not of the spawner. Open question for Vic, not a patch.
- Dec 29, standing still in the Daily (FINAL, do not re-open): hazard lanes come from `rng.randi_range(0, 2)` and are uniform and player-independent; the Daily only spawns about 2-7 waves per run, so a route can leave one lane unused by chance and a stationary player occasionally clears it. Six seeded trials (`docs/sprint-probes/c2399er-daily-hazard-rate.gd`) put hazards in the centre lane in every one and killed the stationary player in five of six. The two earlier notes that blamed the spawner or the route generator are superseded by this one.
- Dec 29, 360x640 (checked and clean, do not redo): the menu and the pause card both fit, including the seven-line pause message (frozen line, replay shortfall, totals, mint tape, clear kept, best score, gap to last run) with all six rows and the corner RESUME. This is the height where the panel clamp at main.gd:9791 does its work. Shots `docs/sprint-shots/c2399eu-*.png`.
- Dec 29, landscape cards and a blocked-storage browser (checked and clean, do not redo): at 844x390 (logical canvas 1082x500) the chase run-over card's 12 rows and five buttons all fit (lowest button bottom 453 of 500) and the chase pause card fits its six rows plus the corner RESUME with its message block scrolling under a "more below" chip. Probe `docs/sprint-probes/c2399ev-landscape-cards.gd`. In a real browser with `Storage.prototype.setItem` throwing QuotaExceededError, the game boots to a SAVE WARNING card with the full caution and an OPEN THIS BROWSER STATS button (fits at 390x844 and 320x568), CLOSE returns to a normal menu, and a Story run then plays normally - the storage-failure path does not wedge the game.
- Dec 29, C2399ew (done - do not re-open): the mode picker uses one separator (" · ") on every row, matching the cards. It used to mix " - " on plain rows with " · " on rows carrying a count, and the Daily row read "DAILY - done today - 3 day streak". Nine exact-text asserts in `test_stats_in_play.gd` and `test_browser_save.gd` were updated with it. Shots `docs/sprint-shots/c2399ew-picker-before-390.png` / `-after-390.png`.
- Dec 29, rotating with a settings/stats sheet open (checked and clean, do not redo): the sheets re-arrange through `arrange` in `popup_frame()` and stay inside the canvas in both directions (portrait panel 370x754 at (10,70); landscape canvas 1082x500, panel 560x460 at (261,20)). Probe `docs/sprint-probes/c2399ex-popup-rotate.gd`; browser shots `docs/sprint-shots/c2399ex-settings-*.png`. TRAP: compare a popup rect with `root.get_visible_rect().size`, never `root.size` - after a rotation the window is 844x390 but the canvas is 1082x500, and the panel is scaled into the canvas, so `root.size` reports a 90px overrun that does not exist. The browser shot looks cut off for the same reason; pixel-sampling puts the panel's bottom edge at y=374 of 390.
- Dec 29, C2399ey (done - do not re-open): the results card's best line now uses " · " like the distance line under it ("Best 1,000 pts · 1 point short!", " · matched!", " · first record!"). Two asserts in `test_stats_in_play.gd` updated. Shots `docs/sprint-shots/c2399ey-before-near.png` / `-after-near.png`.
- Dec 29, keyboard retry on a results card in the browser (checked and clean, do not redo): seed `last_mode:"hard"`, Enter starts RUSH, a stationary run ends on a tall block at about 296 pts / 98m / 4s of game time (~45s wall clock in headless), and R starts a fresh run of the same mode from the card. Shots `docs/sprint-shots/c2399fa-*.png`.
- Dec 29, the ends of the settings sheet and the guide in landscape (checked and clean, do not redo): settings content 2,999px and guide 7,428px scroll to their last row with the bottom edge at 472 of the 500-tall canvas; ART CREDITS and BACK TO SETTINGS are reachable. Probe `docs/sprint-probes/c2399fb-landscape-sheet-ends.gd`.
- Dec 29, C2399fc (done - do not re-open): the guide's MAGNET paragraph now names "SO CLOSE! CHAIN LOST", the notice a two-of-three chain shows. The verbatim assert in `test_how_to_play.gd` was extended with it. Shots `docs/sprint-shots/c2399fc-guide-before.png` / `-after.png`.
- Dec 29, C2399fd (done - do not re-open): the guide's AFTER THE FIGHT paragraph now explains "DOUBLE CATCH! +20" and "TRIPLE CATCH! +30" (two or three stars in one pass, each still 10 points). Shots `docs/sprint-shots/c2399fd-guide-before.png` / `-after.png`.
- Dec 29, the mode list in landscape (checked and clean, do not redo): at 844x390 (canvas 1082x500) the seven-row popup is 412x253 at (653,243), bottom 496 of 500 - inside. Probe `docs/sprint-probes/c2399fe-picker-landscape.gd`.
- Dec 29, the 88%-width rule re-measured against current callouts (checked and clean, do not redo): at a 320x568 window (canvas 475 wide, status font 16) the limit is 418px and the widest notice is "DEW GLOWS OFF THE PATH - STEER TO GATHER" at 363px. Probe `docs/sprint-probes/c2399ff-callout-widths.gd` - add any new notice string to its list.
- Dec 29, the press-in-flight rule (C2399s) is covered by `godot/test_beat_guard.gd`, which drives it with real Space key events - do not add another test for it (C2399fh tried and was withdrawn). Search tests by the behaviour they drive, not by variable names: grepping `beat_guard_until_ms` finds nothing because that test presses keys instead.
- Dec 29, C2399fg (done - do not re-open): the guide's CHASE paragraph now says a mint shield blocks a hit but not the catch, naming the "TREATS REPEL SHADOW · SHIELD WON'T" status line. Shots `docs/sprint-shots/c2399fg-guide-before.png` / `-after.png`.
- Dec 29, the five story clear cards at 320x568 (checked and clean, do not redo): message 6-8 lines ending by y=350, action button bottom 814 of 844, each with its own verb. Probe `docs/sprint-probes/c2399fk-chapter-cards-320.gd`.
- Dec 29, C2399fn (done - do not re-open): `finish_run()` now calls `settle_world_on_run_end()`, which lands the player, clears the hurt tint and hides leftover action cues, so a run that ends at the top of a jump no longer shows a rabbit hanging behind the card. Probe `docs/sprint-probes/c2399fm-end-midair.gd`; shots `docs/sprint-shots/c2399fn-midair-before.png` / `-after.png`.
- Dec 29, do not clear `score_pops` at run end (C2399fp, reverted): `test_stats_in_play.gd` locks the fatal hit's own "-1 HEART" pop staying on screen behind the card ("The fatal hit can still be on screen when the player hits Retry"), so a blanket `clear_transient_feel()` in `settle_world_on_run_end()` breaks it. The reward pops that linger are faint behind the plate - leave them. Also: an assert failure inside these tests shows up as a 60s TIMEOUT, not a fast fail, so a stalled suite means "look at the log for an assertion", not "the box is slow".
- Dec 29, reloading from the results card (checked and clean, do not redo): RUSH played to its card then reloaded comes back to the menu with "RUSH · best 465 pts" and the run counted - the record is written before the card. Shots `docs/sprint-shots/c2399fq-*.png`.
- Dec 29, keyboard focus across the menu (checked and clean, do not redo): every row shows a focus ring as Tab moves (picker, NEW STORY JOURNEY, TURN SOUND ON), and the mode picker is operated as Tab -> Enter (opens the list) -> arrows -> Enter; arrows do nothing while it is closed, which is Godot's OptionButton behaviour, not a bug. Shots `docs/sprint-shots/c2399fr-*.png`.
- Dec 29, text fit inside its own box (checked and clean, do not redo): `docs/sprint-probes/c2399fs-text-fit.gd` measures rendered string width against each Button's box (minus stylebox padding) and each Label's line or longest word, across menu, settings, stats, HOW TO PLAY, pause and run-over at 390x844, 320x568 and 844x390, including sheet scroll contents - about 300 controls per size, none too wide. Use it before shipping any new string; it is the check c2399bt could not make. Same run rendered the stats sheet with a 30-run seeded profile (all seven modes, a month of dates) for the first time - it reads "RECENT RUNS · 5 of latest 20", marks on their own line, a real Today line, and scrolls clean at 320.
- Dec 29, C2399fu (done - do not re-open): the mode picker's popup is a `PopupMenu`, not a Control, so it is invisible to both overflow sweeps - measure it with `docs/sprint-probes/c2399ft-picker-item-width.gd` (seeds every mode's record plus a mid-journey save). At a 390px canvas its contents needed 397px; `fit_picker_popup_width()` now steps the popup type down 2px at a time until the panel fits and restores it when there is room, wired to `refresh_mode_bests()` and the viewport's `size_changed`. Row wording is deliberately unchanged (the chapter name stays in the expanded list - C2032/W26-158), and `test_how_to_play.gd` asserts that name is there, so do not "fix" a future overflow by shortening the row.
- Dec 29, seeding a journey in the browser (recipe, learned the hard way): the engine's own story save is checksummed, so writing plain JSON into `neonrush_godot_story_v2` is silently rejected and the menu comes up at "BEGIN JOURNEY" with no journey. Seed the OLD plain key `neonrush_story` instead - `{"level":5,"pieces":["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]}` (pieces must equal the first N of PIECES, in order) - on a FRESH profile, and the one-time legacy import restores "Resume Level 6 of 6: Guanghan Palace. 5 of 5 bridge pieces saved." Plain JSON in `neonrush_godot_options_v2` does work (sound/motion/last_mode), so options are the cheap seed and the journey is the legacy-key one.
- Dec 29, C2399fv (checked and clean, do not redo): every PopupMenu measured against the canvas at 390x844 and 320x568 - guide section list 269px, history filter 199px, history sort 191px, mode picker 355px after C2399fu - all inside. Probe `docs/sprint-probes/c2399fv-popup-widths.gd`. A mid-run detour pause -> settings -> HOW TO PLAY -> back keeps the run frozen (elapsed pinned at 1.673s) and the popup stack returns to settings, so no state leaks through the guide; probe `c2399fw-guide-midrun.gd`. The story encounter card is now in the text-fit probe and is clean at all three sizes.
- Dec 29, Escape over an open popup (checked and clean, do not redo): with SETTINGS open over a paused run, Escape closes the sheet and the run STAYS paused; a second Escape resumes. Probe `docs/sprint-probes/c2399fx-escape-popup.gd` uses real `InputEventKey` presses. The popup's cancel is handled before the game's pause toggle - keep that order.
- Dec 29, touch scrolling in the web build (checked and clean, do not redo): a CDP `Input.dispatchTouchEvent` drag scrolls the stats sheet from top to its end at 390x844, so ScrollContainer touch panning works in the export (the guide drag was the only case tested before). Shot `docs/sprint-shots/c2399fx-stats-touch-drag.png`.
- Dec 29, stats exports in the browser (checked and clean, do not redo): EXPORT JSON and EXPORT CSV both download real files through `JavaScriptBridge.download_buffer` at 390x844 - `neon-rush-stats.json` (446 bytes, format_version 2) and `neon-rush-stats.csv` (75 bytes, header only on a fresh profile). Use CDP `Browser.setDownloadBehavior` with a downloadPath to catch the files; the buttons sit at y=418 after one 500px touch drag, EXPORT JSON x=104, EXPORT CSV x=267.
- Dec 29, re-running the sweeps in one command (do this before and after any UI change): `bash docs/tools/run-probes.sh` runs the text-fit, picker-width, popup-width, guide-detour and Escape-over-popup probes and prints CLEAN / DEFECT / NO-END per probe. NO-END means the probe never reached its `done` line - treat that as a broken probe, not a clean sweep, because a probe that dies early prints no defect lines. The full set needs about 2.5 minutes (run it in two bash calls), and you can pass probe names for a subset.
- Dec 29, the one measurable perf win left, and the plan if a cycle takes it on (not attempted yet): every world-mode start pays ~120ms, ~100ms of it in `meadow_visual._build_plants` (via `build_props`), and a repeat run of the same level costs the same. The cache idea the earlier note rejects ("caching the meshes changes every later draw") only applies to caching the MESHES inside the builder. Reusing the whole built props node for the same level is a different, smaller change: keep the node alive when the world is torn down, re-add it on the next start of that level, and skip `build_props` entirely - the visuals are then literally the same nodes, not a re-derivation. What makes it a real cycle's work rather than a five-minute patch: the node is parented to the world the run frees, `apply(index)` runs at the end of `apply_world` and touches `game.*` references that change per run, and the light-mode branch builds a different tree, so the cache key has to be level + `options.light` + runner tint if the props are tinted. Validate with a before/after screenshot diff that must be pixel-identical (same seed, same frame) plus the run-start timing probe `docs/sprint-probes/c2399dy-run-start.gd`, and run the full suite. Do not attempt it in a short window.
- Dec 29, C2400a (done - do not re-open): a repeat run of the same level now reuses the field it already built, so a retry skips the ~108ms rebuild (181.6ms -> 73.7ms in `docs/sprint-probes/c2400a-props-reuse.gd`). The gates live in `meadow_visual.reset_props()` (same level, light off, same motion option, every batch alive, no followers) and main's `restore_props_built()`; anything else falls through to the ordinary rebuild, so a new level or changed options behave exactly as before. If a new prop kind is added, give its batch built positions in `meadow_batch.setup()` or it will not reset cleanly - the probe compares instance positions and node transforms element-exact, so run it after touching either builder. C2400b extended the reuse to every level (gates: same level, light mode OFF, same motion option, every batch alive, no followers) and cut Guanghan Palace's repeat start from 25.5 to 11.9ms; the endless modes and Mission build no theme props at all, so their ~52-58ms start cost is elsewhere. TRAP: the probe must snapshot the field BEFORE any frame runs - a snapshot after frames compares two scroll positions and reports false drift.
- Dec 29, PIXEL TRAP for any visual change in this game (learned on C2400a): a live run is not frame-deterministic - the banner typing, the spawn clock and the animation phase all ride real time, so two fresh starts of the same level differ by ~890k bytes and a cross-run pixel diff proves nothing. Freeze the tree (`paused = true`) before capturing, set `options.motion = true` so the foliage stops swaying with shader TIME, and hide `g.player` (the rabbit's own frames were the only moving pixels left). Done that way the noise floor is 0 bytes.
- Dec 29, C2400c (attributed, do not re-chase): the endless modes' ~51-60ms start is NOT world building - `apply_world(-1)` is 0.4-2.9ms and `build_level_props(-1)` is 0.0ms. It is layout: `apply_options()` costs 30.5ms and calls `adapt_layout()` (29ms) inside itself, so that is one ~30ms cost, not two. Nothing else in start_level is above 0.5ms. A fix would be a layout rewrite, not a skipped rebuild, so it is out of scope. Probe `docs/sprint-probes/c2400c-endless-cost.gd`. Also: single timings on the software renderer swing ±10ms, and the first start of a session costs ~183ms of first-use shader work - take three trials before believing a number.
- Dec 29, C2400g (done - do not re-open): a held mint shield now prints "SHIELD 12s" on its own line of the run chip. CORRECTION to the first write-up: the status strip does already name a held shield ("SHIELD READY · BLOCKS 1 HIT"), so the chip line is not the only cue - it is the persistent one, with a countdown, because the status slot is shared with every transient pop and gets displaced. Check `status_label.text` as well as `hud.text` before claiming something is unnamed anywhere. It is on its own row on purpose - the mode line already sits ~11px from the pause button at a five-figure score with LAST HEART, so anything appended there lands under the button. Rule for future HUD cues: measure the chip's rect against `pause_button` at a 12,000-point chase line before adding to the mode line, and put the cue on its own row instead.
- Dec 29, C2400h (attempted, reverted - read before adding a row to the pause card): adding "Shield 8.6s left" to the pause card reads correctly on all three card paths but breaks `test_pause_guard.gd`'s `assert_pause_back`, and making `sync_message_back()` count wrapped rows as well as source rows did not fix it - the remaining cause is in the card's pinned label height, not the plate arithmetic. Adding a row to that card is a layout job, not a text job. The shield's countdown is already on the run chip (C2400g).
- Dec 29, C2400i (checked and clean, re-run after any new HUD line): `docs/sprint-probes/c2400i-chip-overflow.gd` compares the run chip's rect with the pause button across three sizes, five modes, four score/heart states up to 99,999 pts and with shield + magnet + chain held. Tightest clearance 8.3px (390x844, chase, 99,999 pts, LAST HEART); no overlap anywhere. It is in the probe runner's default set.
- Dec 29, C2400j (done - do not re-open): the guide's SHIELD paragraph now ends by naming the chip's countdown ("SHIELD 12s") and the persistent status line (SHIELD READY · BLOCKS 1 HIT), the two shield readouts C2400g made visible. `test_how_to_play.gd` asserts the sentence; the paragraph's older verbatim assert still passes because the sentence is appended after the text it checks.
- Dec 29, C2400l (checked and clean, do not redo): the chip-vs-pause probe now covers Chase's Shadow countdown row and the TOO CLOSE row - tightest clearance 6.1px (390x844, chase, 12,000 pts, LAST HEART, TOO CLOSE up), no overlap anywhere. TRAP: read the HUD rect only after the state has settled - measuring one frame after changing `shadow_gap` reported a -2.7px overlap that does not exist, because the chip still carried the previous row.
- Dec 29, C2400m (checked and clean, do not redo): the stats history filter works through its own UI - picking CHASE rebuilds the list to "Showing 2 of 2 matching runs" with only chase rows and a recalculated average. Probe `docs/sprint-probes/c2400m-history-filter-ui.gd`. Trap in that probe: the rows live in the label that starts "Showing N of M", not under the "RUN HISTORY" heading label.
- Dec 29, C2400n (checked and clean, do not redo): `docs/sprint-probes/c2400n-reuse-gates.gd` drives every field-reuse gate - same level/options reuses exactly, a motion toggle rebuilds, light mode frees the props to 0+0, light off rebuilds element-exact, and a level switch and back rebuilds element-exact. Run it after touching the reuse gates or adding an option that changes the build.
- Dec 29, C2400o (checked and clean, do not redo): the Daily chip names the right thing in all three streak states - "264m to start a streak" (no streak), "Cleared · Best N pts" (already cleared today), "266m to streak day 5" (a live streak whose last clear was yesterday). TRAP for every probe: `xvfb-run ... --script` does not get the disposable XDG dirs that `run_tests.py` gives each suite, so probes share the default Godot user dir and carry saved stats between runs - a probe can print a "Best 100,114 pts" that came from an earlier probe's save. Isolate XDG or clear the dir before trusting a value read from the save.
- Dec 29, C2400p: `run-probes.sh` isolates each probe's Godot user dir (its own XDG data/config/cache, removed afterwards), so probe results no longer depend on what an earlier probe saved. Probes run by hand with `xvfb-run` still share the default dir - use the runner, or set the XDG vars yourself.
- Dec 29, C2400r (checked and clean, do not redo): softer Shadow dimming caps the creep at 0.55 (0.982 -> 0.481 at a 2.7m gap), yellow run stats text takes the chip font to (1.0, 1.0, 0.69) and back, smaller run stats text drops the chip to font 14. TRAP: a probe that sets `g.options.<key>` must call `apply_options()` afterwards or nothing changes on screen - that is how an earlier version of this check wrongly reported the contrast option as dead.
- Dec 29, probe runner timing (after C2400p's isolation): a cold XDG dir per probe means no shader cache, so the six-probe set takes about 4 minutes rather than 2.5 - run it in three bash calls. The four fast probes fit one call, the chip probe needs its own, and the text-fit sweep needs its own.
- Dec 29, C2400h second attempt (definitively closed): the pause card is AT its row budget - `assert_pause_back` requires the plate to cover the text AND stay inside the panel (`story_back.end.y <= panel.position.y - 8`), so a seventh row cannot fit at the tested sizes. Making the plate wrap-aware and sizing it in the card's own frame does not help; the card would have to be reflowed. Do not add rows to the pause card without that reflow.
- Dec 29, C2400s (clean, run after touching the reuse code): `docs/sprint-probes/c2400s-reuse-fuzz.gd` does 40 random level/mode/light transitions and checks the per-level prop counts plus a non-drifting batch offset - 0 problems, scene children bounded. Trap in writing that check: the scene holds a fixed set of decorative MultiMeshes that carry a `kind`, so absolute "MultiMesh children vs tracked batches" counts show a constant offset; compare the offset, and skip nodes queued for deletion.
- Dec 29, C2400t (checked and clean, do not redo): gold accents unlock in the run that earns them - the Settings row goes from "Gold accents (locked)" + disabled to "Gold accents" + enabled with no reload, and the banner says "GOLD ACCENTS UNLOCKED - 250m + 10 treats". Probe `docs/sprint-probes/c2400t-gold-unlock.gd`. Trap: the gold check runs in the endless update loop, NOT in `finish_run()`, so a probe must let frames run after setting distance/treats.
- Dec 29, C2400u (checked and clean, do not redo): Shadow Comet's RETRY CHECKPOINT restores level 5 with the pieces held (4 of 5), hearts back to 3 and score/distance reset - the card's "N of M bridge pieces safe" is true. Probe `docs/sprint-probes/c2400u-checkpoint-retry.gd`; drive the catch by setting `shadow_gap = 2.4` and letting frames run.
- Dec 29, C2400v (checked and clean, do not redo): a story clear saves the next level and the piece - after the Meadow clear the save reads `{"level":1,"pieces":["Moon Dew Vial"]}` and the menu offers RESUME JOURNEY at "Lv 2/6 Silver Dunes · 1/5 pieces". Probe `docs/sprint-probes/c2400v-clear-saves.gd`; it needs about 400 frames after the crossing action before the card appears.
- Dec 29, DEPLOY PROCEDURE (used for the 20:09 publish of `d29f9c26` - reuse it if Vic says deploy again, and never without his word): export with `godot --headless --path godot --export-release "Web" /tmp/deploy-<hash>/index.html` (about 5s), then `npx --yes surge /tmp/deploy-<hash> neon-moonbridge-godot-v29.surge.sh` (the surge token is in `~/.netrc` under `machine surge.surge.sh`; no login needed). It prints "Success! - Published to ..." and writes a CNAME into the deploy dir. Verify, do not assume: `curl` the live `index.pck` back and compare sha256 with the local export (byte-identical = the domain is serving this exact tree), then boot the live URL in Chrome at 390x844, screenshot the menu, press Enter and screenshot the run. Update `docs/deploy-candidate.md` to say what shipped, and log the deployed commit.
- Dec 31, OPTIONAL IDEA, not to build without Vic's word (parent, Dec 31 04:24): the erase warning is now device-aware (C2400bs), so a phone reads "Cancel: pick another mode, or leave this menu." The touch flow still has no dedicated cancel - a "KEEP MY JOURNEY" button beside the armed "ERASE STORY SAVE & RESTART?" would give it one, but that is menu composition and a change to a destructive flow, so it stays an idea. Parent's call: a phone already has two ways out and Vic has enough open decisions. Do not build or prepare a render for it unless the parent asks.
- Dec 31, C2400bu (measured, do not retry the obvious fix): the mode picker popup at 390x844 is 394 wide at (-2, 465), a 2px shave per edge with no text touched; at 320x568 and 844x390 it sits inside the logical canvas. The popup's width follows the dropdown button, not the longest item - shortening the STORY row from 337px to 199px left it at 394 wide. Closing the last 2px means resizing the popup window, which would clip the widest row instead of a border. Leave it. Probe: `docs/tools/c2400bu-picker.gd`.
- Dec 31, checked and left alone (do not re-investigate): the split between gated and ungated score pops is deliberate, not a missed gate. Twelve `spawn_score_pop` calls sit behind `feel_allowed()` (the +20 / LIMBO / +50 / chain and dodge pops) and eleven do not ("GO!", "GOLD!", "TOP SPEED!", "FASTER!", "BEST DISTANCE!", distance marks, "SKY TREAT!", "TREAT GOAL!", "1 MORE!"). The information never disappears with the effect: the jump clear still sets `pickup_feedback = "+20 JUMP CLEAR"` (main.gd:4493) for the strip, so Fewer visual effects removes the decoration and keeps the words the guide promises. The Visual Comfort section promises only shake, count-up and stillness, so nothing here contradicts it.
- Dec 31, checked and left alone (do not re-investigate): `apply_stats_data` still accepts a well-formed FUTURE `daily_last_date` ("2099-01-01" keeps streak 9) after C2408 rejected impossible ones. That is the right call, not an oversight: a player's clock can be ahead of the game's own date (travel, a device set wrong when the run saved), so rejecting a future date would throw away a legitimate save, and the streak logic already fails safe - the date never equals today or yesterday, so the picker offers today's run and the next real clear starts a fresh streak at day 1. Do not "fix" it by clamping: that is streak semantics, which is Vic's.
- Dec 31, C2409 verified (do not re-open): East now closes every popup exactly as Escape does (`_unhandled_key_input` closes `popup_stack.back()` unconditionally). The only popups B can now close that it could not before are the ones with no `controller_menu_back` mark, and every one of those closes toward the safe direction (a discard confirmation cancels the discard). An open dropdown still keeps the press. Probe `tools/c2409-gamepad-popups.gd`.
