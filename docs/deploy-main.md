# The deploy target - current main, verified at the moment of the word

Decision (parent, Jan 2 22:25 SGT): when Vic says deploy, **ship current main, not the
pinned `bb7a58aa`**. Shipping the pin would knowingly ship four player-visible bugs that
are already fixed on main: a thumb resting on the screen swallowing the other thumb's
swipe, the tap-to-jump band leaving the lower part of a swipe-mode screen dead, and two
wording fixes (a phone still told to press Space and F).

The mechanics are the pin's, unchanged - `docs/deploy-pin.md` has the commands (export
from a clean tree, then `npx --yes surge`). What changes is which commit they run against.

## Procedure, in order, at the moment the word arrives

1. **Record the commit.** `git -C /tmp/neon-final rev-parse HEAD` and write the full sha
   into the log entry for the deploy cycle. Every later step refers to that sha.
2. **Stop if main moved outside the fix class.** Since the decision, main may only gain
   changes of the same class as the four above - touch response and on-screen wording.
   Anything else (gameplay, balance, art, layout beyond those fixes) means the pin is the
   target again, and the parent is told before anything is exported.
3. **Check out that sha in its own tree.** `git -C /tmp/neon-final worktree add -f
   /tmp/deploy-main <sha>`, then confirm `git -C /tmp/deploy-main rev-parse HEAD` prints
   the recorded sha. Stop on a mismatch.
4. **Build imports and export from that tree only.**
   `godot --headless --path /tmp/deploy-main/godot --import`, then
   `godot --headless --path /tmp/deploy-main/godot --export-release "Web" /tmp/deploy-main-out/index.html`.
5. **Compare the file table, not the hash.** 313 entries, and the path table identical to
   the live build's. The pck hash is not portable across import caches (three exports of
   one commit gave three hashes), so identity is the commit plus the file table.
6. **Boot the export at 390x844 and 1280x800** (headless Chrome, wasm MIME handler) and
   confirm the menu, a started run and a recorded result at both sizes.
7. **Suite green on that commit**: `tools/run_tests.py`, full run, logs kept.
8. Publish only after 1-7 pass. Then run `docs/tools/post-deploy-check.sh` against the
   live URL with the exported pck's sha256 as the expected value.

Any mismatch stops the deploy and goes to the parent. No credential workarounds, ever
(Dec 7 23:33).

## What main carries past the pin at the time of writing

`git diff --stat bb7a58aa..HEAD -- godot/scripts` is `main.gd` (+60/-6) and
`how_to_play.gd` (+5/-1) and `main.gd` again for `60dd9644`: six counted improvements,
`961f19b8` (guide section jump lands with air above the heading), `71dc388d` (resting
thumb hands the gesture over), `e4f73cf7` (tap band follows the pads), `8185df1d` (a
phone stops being told to press Space), `57fff429` (the fight's fire advice stops naming
F), and `60dd9644` (the Settings section jump lands with air above the heading - the same
narrow readability fix as `961f19b8`, ruled inside the class).

`961f19b8` is a layout fix in the guide rather than touch response or wording, so it was
flagged to the parent under the class rule. Ruling (parent, Jan 2 22:29 SGT): it is inside
the class - a scroll clamp that keeps a heading readable is a narrow readability fix, the
same family as the wording work - so it ships with main.

The export from `74ebdbcc` (22:19 SGT Jan 2) was driven in Chrome at 390x844: menu, a
started run, the failure card reading "Hay bale: JUMP as it nears.", and the run written
to storage. Shots: `docs/sprint-shots/c2400dx-*`. That evidence is from before the word,
so steps 1-7 run again on whatever sha the word finds.
