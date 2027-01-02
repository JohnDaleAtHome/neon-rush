# Deploy candidate - what shipping would change

Status: **NOT PUBLISHED**. The live game is still `d29f9c26` (Dec 29 20:09 SGT).

**The deploy target is pinned at `bb7a58aa`** (Jan 2 09:23 SGT). Main has moved past
it since - the sprint resumed improvements on the parent's Jan 2 decision - so the
tree at HEAD is NOT what a deploy would ship. The pinned tree, its export and the
exact deploy procedure are in `docs/deploy-pin.md`; the numbers below describe that
pin unless they say otherwise.
Nothing here ships without Vic's word; this page is the standing picture of what a
deploy would carry, refreshed Jan 1 14:23 SGT.

## Numbers

- Live build: `d29f9c26`, Dec 29 2026 20:09 SGT, https://neon-moonbridge-godot-v29.surge.sh/
  (served `index.pck` verified byte-identical after that deploy: 8,341,580 bytes,
  sha256 `c24b0b83...`).
- Candidate tree: `bb7a58aa`, Jan 1 2027 14:22 SGT. **121 commits since live**, of which
  **9 are validated `[improve]` cycles**; the rest are sweeps, probes, tests, two
  correctness fixes (C2408 impossible Daily dates, C2409 controller East closing every
  popup) and log entries that change nothing the player sees.
- Candidate artifact: a fresh Web export of that tree, exported Jan 1 14:22 SGT -
  index.html, index.js an **8,344,748-byte** pck (3,168 bytes larger than live),
  sha256 `14e4c3fd8fe5eb34...`, the 39.5 MB wasm, both worklets, the splash image.
  This supersedes the `ac089699` export (8,344,796, `48e92466...`): the only game-code
  change since is C2400cx, where `how_to_play.open()` asks the game's `touch_hints()`
  instead of the DisplayServer directly - the same answer in production, and now
  testable.
  A changed pck is fetched whole, not by its difference: a returning player
  re-downloads the pck and nothing else, because index.js, index.wasm, index.png
  and both worklets are byte-identical to what the host serves today (checked
  file by file on Jan 1). On the wire that pck is gzip: the live host answers with
  `content-encoding: gzip`, and the current 8,341,580-byte pck transfers as
  7,919,924 bytes, so the new one lands near 7.9 MB rather than 8.3 MB.
  IMPORTANT - the hash is not portable: Godot's importer writes different bytes for
  the same source in a fresh cache. Exporting `bb7a58aa` from a clean worktree
  produced pck `828ba50ac727c7c5...` (8,344,732 bytes) with the identical 313-file
  list and sizes, differing only inside `.godot/imported/*.scn` and the exported
  main scene. So `14e4c3fd...` identifies the export made in this tree, not the
  commit. Identity of a deploy is: the git commit, plus a byte comparison between
  the live pck and an export made at deploy time. A normal
  returning visit, with no deploy behind it, transfers about 3.3 KB - measured at
  3,346 bytes, page plus 304 revalidations - so the pck is the only real cost and
  only when it changes.
- Regression suite: **125/125 passing** on the pin's tree, and 125/125 on main too
  (Jan 2). The
  newest suites are `test_pad_drag.gd`, `test_touch_targets.gd` (every visible button at
  least 40px and inside the canvas, on six screens plus a live run, at three sizes),
  `test_how_to_play_touch_order.gd` (a phone opens the guide on TOUCH) and
  `test_slide_pad_scope.gd` (the SLIDE pad only where arches can arrive).

## What a player would notice (9 improvements since live)

1. `3b0625a6` pads answer on the frame the finger lands, not on release - the delay
   between touch and lane change is gone. Proven in-engine and in Chrome.
2. `042752e4` in-run hints drop the keyboard half on a touch device ("Bales: JUMP."
   instead of "Bales: JUMP/Space.").
3. `f4e7c8f6` HOW TO PLAY opens on the TOUCH section on a phone instead of
   "KEYBOARD & CONTROLLER".
4. `bcfc8f87` cards name only the controls the device has - a paused Mission on a
   phone says "Low blocks: JUMP." and the retry card says "Low block: JUMP as it nears."
5. `b6ec3f4d` the run banner and the status strip do the same ("Arches: SLIDE.",
   "STAY GROUNDED · THEN JUMP").
6. `3ca20f99` no key names left on a phone: "or Down", "or Left/Right", "Down key" are
   gone from every touch string.
7. `69da5eb9` the guardian fight's opening line reads "Match its lane: LEFT/RIGHT."
   without the arrow keys.
8. `21394782` the erase-story-save warning names a way out a phone has: "Cancel: pick
   another mode, or leave this menu."

Plus two correctness fixes that ship with it: a corrupt save's impossible Daily date
(2026-13-01, 2026-02-30) is no longer accepted, so a streak can no longer be hidden or
faked by one, and a controller's East button now closes every popup the way Escape
does, including the save warning it used to be stuck on.

Nothing touches balance, speeds, spawns, scoring or art direction. No save-format
change: a player's records, streaks and story checkpoint carry over untouched.

## How to deploy (only on Vic's word)

1. `godot --headless --path godot --export-release "Web" /tmp/deploy-<hash>/index.html`
   (about 5s).
2. `npx --yes surge /tmp/deploy-<hash> neon-moonbridge-godot-v29.surge.sh` - the surge
   token is in `~/.netrc`; it prints "Success! - Published to ...".
3. Verify, do not assume: curl the live `index.pck` back and compare sha256 with the
   local export (byte-identical means the domain serves this exact tree), then boot the
   live URL at 390x844 and 1280x800, screenshot the menu, start a run, pause, and check
   the phone wording reads with pads only.
4. Update this page and log the deployed commit in `docs/sprint-log.md`.

The URL stays `https://neon-moonbridge-godot-v29.surge.sh/`. Hosting/compression is a
separate open question with Vic (Cloudflare Pages was the recommendation); a surge
deploy does not foreclose it.
