# Deploy candidate - what shipping would change

Status: **PUBLISHED** - the live game is now `d29f9c26` (Dec 29 20:09 SGT) at
https://neon-moonbridge-godot-v29.surge.sh/, deployed on Vic's word ("Deploy", 20:08 SGT Dec 29).
This page now records what shipped rather than what would.

## Numbers

- Live build: `d29f9c26`, Dec 29 2026 20:09 SGT, serving at
  https://neon-moonbridge-godot-v29.surge.sh/ (verified after the deploy: the served `index.pck` is
  byte-identical to the exported build - 8,341,580 bytes, sha256 `c24b0b83...` - and the game boots
  and starts a run in the browser).
- Deployed tree: `d29f9c26` (Dec 29 20:09 SGT) - the whole tree at that commit, nothing held back.
- Commits since the previous live build (`f074efc3`): **511**, of which **143** are validated `[improve]` cycles.
- Regression suite on the deployed tree: **116/116 passing**, 0 failed at 19:50 SGT
  (`8fb7daf8`; the commits after it are docs, probes and tests only).
- Deployed artifact: a fresh Web export of `d29f9c26`, exported Dec 29 20:09 SGT (index.html,
  index.js, an 8.34 MB pck, the 39.5 MB wasm, both worklets and the splash image), published with
  `npx surge` to the live domain. Browser check on the live URL: menu renders, Enter starts Story
  1/6 with the field, chip, teaching card and pads all correct
  (`docs/sprint-shots/c2400w-live-menu.png`, `-live-run.png`).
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

## If Vic deploys now (refresh, Dec 30 13:16 SGT)

The live build is still `d29f9c26` (Dec 29 20:09 SGT). A fresh export of the
current tree would replace it with `1eb98b7e`, exported Dec 30 13:15 SGT:

- artifact: `index.pck` 8,341,084 bytes, sha256
  `aaf79e89a90c08c35aa615a1e68eff3bb442bb634678babe55d83c4c25846895`;
  `index.wasm` 39,514,754 bytes (unchanged engine); index.html, index.js, both
  worklets and the splash image.
- **60 commits since the live build, of which exactly one changes what a player
  sees**: `3b0625a6` - the on-screen pads now answer on the press frame instead of
  the release, so a held pad acts at once and no pad lane change, jump, slide or
  shot carries the player's own hold time. Everything else is docs, probes and
  tests. There is no balance change, no copy change and no art change in this
  range.
- Browser check of the exported build itself (not the source build), 390x844:
  menu renders, BEGIN JOURNEY starts Story 1/6, holding the RIGHT pad moves Mochi
  into the right lane while the finger is still down
  (`docs/sprint-shots/c2400bd-candidate-pad-press.png`), PAUSE opens the frozen-run
  card with RESUME at the top right (`docs/sprint-shots/c2400bd-candidate-pause.png`).
- Regression suite: 116/116 passed, 0 failed on this tree.
- URL: publishing with `npx surge` to the same domain keeps
  https://neon-moonbridge-godot-v29.surge.sh/ unchanged, so links and bookmarks
  keep working. The hosting/compression question (the host sends the 39.5 MB wasm
  uncompressed; the same build boots when gzipped) is still Vic's call and is not
  part of a plain re-publish.

So a deploy today would be a one-change release: pads that answer on touch-down.
