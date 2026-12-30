# Deploy candidate - what shipping would change

Status: **NOT PUBLISHED**. The live game is still `d29f9c26` (Dec 29 20:09 SGT).
Nothing here ships without Vic's word; this page is the standing picture of what a
deploy would carry, refreshed Dec 31 06:17 SGT.

## Numbers

- Live build: `d29f9c26`, Dec 29 2026 20:09 SGT, https://neon-moonbridge-godot-v29.surge.sh/
  (served `index.pck` verified byte-identical after that deploy: 8,341,580 bytes,
  sha256 `c24b0b83...`).
- Candidate tree: `0dd64357`, Dec 31 2026 05:17 SGT. **79 commits since live**, of which
  **8 are validated `[improve]` cycles**; the rest are sweeps, probes, tests and log
  entries that change nothing the player sees.
- Candidate artifact: a fresh Web export of that tree, exported Dec 31 06:17 SGT -
  index.html, index.js, an **8,344,188-byte** pck (2,608 bytes larger than live),
  sha256 `f5dbcf57ad75178e...`, the 39.5 MB wasm, both worklets, the splash image.
- Regression suite: **119/119 passing**, 0 failed on `21394782`, the last commit that
  touches game code; everything after it is docs, probes and shots.

## What a player would notice (8 improvements since live)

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
