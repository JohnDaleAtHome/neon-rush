# The deploy pin - `bb7a58aa`, ready to publish

Written Jan 2 2027. This is the tree the deploy ships if Vic says yes, kept apart
from the sprint's working tree so improvements can continue on `main`.

## Where it is

- Pin tree: `/tmp/deploy-pin` (a git worktree of `bb7a58aa`, imports already built).
- Export: `/tmp/deploy-pin-out` (index.html, index.js, index.pck, index.wasm,
  index.png and both worklets).
- Check the commit before publishing: `git -C /tmp/deploy-pin rev-parse --short HEAD`
  must print `bb7a58aa`. If the tree is missing (a rebuild wipes `/tmp`), recreate it:
  `git -C /tmp/neon-final worktree add -f /tmp/deploy-pin bb7a58aa`, then
  `godot --headless --path /tmp/deploy-pin/godot --import` (about 20s), then export.

## What the export looks like

- pck 8,344,732 bytes, sha256 `11d32090...`, 313 entries, and its path table is
  identical to the live build's.
- **The hash is not an identity.** The same commit exported three times in three
  caches gave `14e4c3fd...`, `828ba50a...` and `11d32090...`, all 313 files with the
  same paths and sizes within a few bytes; the differences sit inside
  `.godot/imported/*.scn` and the exported main scene. Compare the **file table**, not
  the hash.

## Deploy procedure (only on Vic's word, which comes through the parent)

1. `git -C /tmp/deploy-pin rev-parse --short HEAD` → must be `bb7a58aa`. Stop if not.
2. Export from the pin tree if `/tmp/deploy-pin-out` is missing.
3. `npx --yes surge /tmp/deploy-pin-out neon-moonbridge-godot-v29.surge.sh`
   (token in `~/.netrc`).
4. Verify, do not assume:
   - `docs/tools/post-deploy-check.sh` for the HTTP and size check;
   - compare the live pck's **file table** (313 paths) with the export's
     (`python3 pckdump.py` style reader) - any difference means stop and report;
   - `docs/tools/boot-shot.mjs` at 390x844 with touch: the banner must read
     "Bales: JUMP." with no "Space", and the pads must be present;
   - one 1280x800 desktop load: the banner must read "Bales: JUMP/Space."
5. Update `docs/deploy-candidate.md`, this page and the log with what shipped.
