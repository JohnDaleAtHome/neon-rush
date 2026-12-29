# Deploy candidate - what shipping would change

Status: **nothing is published.** The public game is still `f074efc3` (Dec 27 13:21 SGT) at
https://neon-moonbridge-godot-v29.surge.sh/. This page describes what a deploy of the current
tree would ship, so the decision can be made on facts rather than on a commit count.

## Numbers

- Live build: `f074efc3`, Dec 27 2026 13:21 SGT, still serving at
  https://neon-moonbridge-godot-v29.surge.sh/ (checked again Dec 29 15:32 SGT: the page still
  serves the game shell, its title "Mochi and the Moon Bridge", the canvas fallback and the splash
  image).
- Current tree: `478081dc` (Dec 29 16:45 SGT).
- Commits since the live build: **487**, of which **139** are validated `[improve]` cycles.
- Regression suite on the candidate tree: **116/116 passing**, 0 failed at 16:34 SGT
  (`1e1bf13e`; everything after it is docs and probes only).
- Candidate artifact: a fresh Web export of the current tree, exported Dec 29 15:24 SGT from
  `20bd3104`, booted in Chrome at 390x844 (menu and the open mode picker, which shows the new
  single-separator labels: "STORY · Moon Bridge · 6 chapters", "CHILL · gentle", "DAILY · 300m
  goal" - `docs/sprint-shots/c2399fj-candidate-refresh-menu.png` and `-picker.png`), so the
  artifact carries every copy change of Dec 29. The earlier export (Dec 29 12:45, the tree that
  carries C2399en) was driven in Chrome at 390x844, 320x568 and 844x390: menu, all seven modes
  started, pause card, tab switch away and back, a Daily run played to its clear card, a Daily
  replay crashed on a tall block, the run-over card at 320 wide, the stats sheet before and after
  the copy fix, the old-build import, and keyboard-only menu navigation. Shots in
  `docs/sprint-shots/c2399e*.png`; the earliest of those checks is
  `docs/sprint-shots/c2399ec-candidate-tabreturn.png`. It is not uploaded anywhere. Later
  cycles changed only copy (two separator fixes, two guide sentences), so the export still shows
  the same behaviour; a fresh export before any deploy would carry those four text changes.
- Also driven in a real browser since the last refresh: the save warning with storage writes
  blocked (boots to a SAVE WARNING card, dismissible, the game still plays), the two tallest
  cards at 844x390, the mode list at 844x390, and a keyboard-only retry with R on a results card.

## The web bugs the live build still has

These are the ones a player on a phone or laptop can actually hit, and all three are fixed in
the candidate:

1. **A hidden tab fast-forwarded the run.** Switching tabs and coming back handed the whole
   absence to the game as one frame - a 30-second absence advanced the run about 450m and could
   drop the player straight into a hazard. The frame after a gap is now capped at a tenth of a
   second, on the web only. Proved in a real browser: a sixty-second freeze advanced the run's
   clock by about one second.
2. **A click did nothing on a desktop browser.** The tap-to-jump rule only listened for touch
   events, so a mouse click in the play area was ignored. Clicks now run the same rule, and the
   "Tap to jump" setting still turns it off.

3. **A hidden tab never paused the run.** The game already paused when the desktop window lost
focus, but a browser tab switch never reached that path, so a run kept playing behind a hidden
tab. A web-only visibility listener now calls the same pause. Verified in the release export
itself: switching away and back leaves the pause card up with the corner button reading RESUME
(`docs/sprint-shots/c2399dg-release-tabswitch.png`). Confirmed on the live build too, on
Dec 29 11:54 SGT: the same tab switch away and back leaves the run live - corner button still
PAUSE, clock still counting, no pause card (`docs/sprint-shots/c2399ee-live-after-tab.png`).

Two more player-facing fixes landed after this page was first written, both in the candidate:

4. **A saved browser history could grow garbled text.** The browser backup stored the save with
   `atob(base64(utf8(json)))`, so every non-ASCII character came back doubled and doubled again on
   each later save - the Daily replay outcome's middle dot was the one the game writes today. Saves
   now escape non-ASCII before storing, and a save already corrupted in a player's browser is
   repaired on read. Checked in the web export both ways: the same pre-patch save shows
   `Daily replay Â· CAUGHT` on the live build's code and `Daily replay · CAUGHT` on the candidate.
5. **RUN HISTORY printed internal tokens.** Story rows read `Level 1 · Neon Meadow · level
   complete`; the history now shows `Cleared`, `Discarded`, `Reunion`, `Checkpoint retry`. Display
   only - the stored value, the CSV column and the RECENT RUNS tags are unchanged.

One more visible difference on a phone: the live build shows a SLIDE pad on the Meadow, where no
arch ever arrives; the candidate hides it there (C2237) and the guide now says where it appears.
Live Meadow, four pads: `docs/sprint-shots/c2399ee-live-after-tab.png`.

The first three were re-checked in the candidate build itself (Chrome, the export from `ab163816`, driven
over the DevTools protocol with real mouse events): a click on BEGIN JOURNEY starts the run
(`docs/sprint-shots/c2399be-web-begin-click.png`), and a click in the open play area 140ms later
has Mochi in the air with the landing ring under it
(`docs/sprint-shots/c2399be-web-playarea-click.png`). So the mouse path a desktop player uses is
live in this build, not only in the source tree.

## The shape of the rest

More than a hundred validated changes, each with a before/after or a measured probe in
`docs/sprint-log.md`. The ones a player is most likely to notice:

- **Reduced motion and light mode now actually hold the scenery still** - chapter decoration,
  the Dunes serpent, the Meadow's grass and flowers, the swamp scenery, the orbs' spin - and the
  settings text says what it holds still.
- **Action words never print on top of each other.** A queued callout can no longer land on the
  nearer one, far and near words in adjacent lanes no longer overprint, and the arch's SLIDE word
  rides above the bar instead of painting onto the crossbar.
- **The Shadow reads the same in Story and Chase** - the catch card, the in-band treat push, the
  countdown naming what it counts down to, and the treat that buys breathing room.
- **Timed stretches count themselves**: the last three seconds of a Story chapter, the frost
  crossing and the Starlight round ring out; the crossing to the bridge piece counts its own
  seconds in the HUD and on its pause card.
- **Cards say the true thing**: a shield-absorbed hit is credited on the results card, the Guardian
  counter says "Landed" rather than reading as a budget, the Daily card says how long the route
  lasts, and a run's retry button can be reached with R.
- **Two opt-in comfort settings**: softer Shadow dimming and bigger action words.
- **Cards cannot be skipped by accident**: a jump press still in flight when a results card
  appears no longer restarts the run before the player reads their score.
- **A returning player's own data comes across**: the old build's scores, runs, journey and
  gold import once into the new save, the new build's own settings win where both exist, and the
  stats sheet no longer says "no run totals yet" on top of a list of the runs it just imported.

## What the live build still shows that this tree fixes

Checked by playing the live build in Chrome at 390x844 with real touch events (Dec 29 02:52 SGT):
the Meadow run's chip still reads "Bridge 0 / 5" where the current tree counts the dew that
chapter actually awards, and the SLIDE pad still sits on screen on a chapter where no arch spawns
(C2237 hides it where it cannot be used). Screenshot: `docs/sprint-shots/c2399bl-live-build-meadow.png`.

## What a deploy does not include

- The Tide Pearl still has no geometry on screen - the game promises it on the HUD, the clear
  card, the pause card and in the guide, and the crossing ends on empty track. That is a look
  decision waiting on Vic, not a bug fix.
- The menu card's festival ribbon still renders red rather than gold at the narrow size (its
  8px outline against a 13px font). Also a look decision.
- No new worlds, modes or scoring changes: every balance number is exactly what it was.
