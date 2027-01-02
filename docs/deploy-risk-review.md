# Deploy risk review - candidate `bb7a58aa` vs live `d29f9c26`

Written Jan 1 2027 at the parent's request: anything that would argue against
deploying this candidate, checked before the case goes to Vic. Everything here is
machine-verified; no human playtest has happened.

## What actually changes

Three code files, and nothing else (the review was written against `ac089699`; the
only game-code change since is C2400cx, one line in `how_to_play.gd` that asks the
game's `touch_hints()` instead of the DisplayServer directly - same answer in
production, no visual or behavioural change):

- `godot/scripts/main.gd` - the device-aware wording helpers, the pad-owns-its-finger
  guard in `_input`, the stricter Daily-date validation (C2408), and the controller
  East closing every popup (C2409).
- `godot/scripts/visuals/how_to_play.gd` - the guide's text, its section order on a
  touch device, and the one-line device query above.
- `godot/scripts/visuals/hud_theme.gd` - the hint strings the guide and the cards
  share.

`git diff --name-only d29f9c26..HEAD -- godot/assets godot/scenes` is empty: no art,
no meshes, no materials, no scenes, no `project.godot`. No balance constant moved -
the only numeric lines in the diff are part of wording ("2 hits per shield opening").

## Desktop keys: no regression found

The worry is that making strings device-aware quietly dropped the key names a
keyboard player needs. Checked three ways.

1. Every rewritten string that a desktop player sees still reads exactly as it did.
   With the touch path forced off, the candidate prints:
   - "Match its lane: LEFT/RIGHT or ←/→. / Tap FIRE: 2 hits per shield opening."
   - "Match its lane: swipe left/right or ←/→. / FIRE or F: 2 hits per shield opening."
   - the erase warning ends "Cancel: Esc, B / Circle, or switch modes."
   All three are character-identical to the pre-deploy source (`tools/c2400cv-desktop-keys.gd`).
2. A 32-string desktop dump (banners for Story 3-5, Mission, Chase, Daily and
   Classic, their pause cards, the guide's sections and its section order) was taken
   on the candidate. Of the 30 lines the diff removes, only three string literals
   disappear entirely, and all three are the composed strings above - every other
   removed literal still exists in the tree as the non-touch branch.
3. Live against candidate in the browser at 1280x800, same gesture: both read
   "Bales: JUMP/Space." and "Bees: LEFT/RIGHT." (`docs/sprint-shots/c2400ce-candidate-desktop-run-1280x800.png`
   for the candidate, the live frame from the same session on Jan 1).

## What changes inside the package, measured

Both pcks were unpacked and compared file by file: live `d29f9c26` and the candidate
`bb7a58aa` carry the **same 313 entries with the same paths**. Of those, **310 are
byte-identical**. The three that differ are the compiled scripts:

- `scripts/main.gdc` 290,643 -> 292,799 bytes
- `scripts/visuals/how_to_play.gdc` 10,984 -> 11,470
- `scripts/visuals/hud_theme.gdc` 12,927 -> 13,472

No asset, mesh, material, texture, scene or imported resource changes. That is the
whole deploy, at the level of the files a player downloads.

## Visual change: none

No asset or scene file is touched, so nothing on screen looks different except the
words on a touch device. The nine improvements are wording, one input-timing fix and
two correctness fixes.

## Saves: no format change

The save keys and structure are untouched. `apply_stats_data` only got stricter about
impossible dates (2026-13-01, 2026-02-30); a future date is still accepted on purpose
(a device clock can be ahead), and the streak logic fails safe on it. Records,
streaks and the story checkpoint carry over unchanged.

## Performance: no new work in the frame loop worth measuring, one unmeasured angle

No new geometry, materials or textures, so the render cost is identical. The runtime
additions are:

- one rect test per touch press (against at most five visible pads and Pause);
- a `DisplayServer.is_touchscreen_available()` query wherever a hint string is
  recomposed. Those places already rebuild the string and assign it to a Label, which
  forces a text re-layout - a far larger cost than the query.

That query's cost on the web platform has not been measured on its own. If anything
here were to cost frames it would be that, and I would expect it below noise against
the re-layout it sits next to. Stated as unmeasured rather than dismissed.

## What the input fix changes for a player

- A thumb that lands on a pad and slides now moves one lane, not two.
- In swipe mode the pads are hidden, so the whole screen including the bottom band
  still swipes - verified at 390x844 and 320x568.
- Checked at three sizes, pads centred/left/right and both pad heights; a seeded
  840-gesture fuzz across all seven modes found no invariant violation.

## Arguments against deploying, stated plainly

1. A deploy costs a returning player one download of the new pck, about 7.9 MB
   gzipped (measured: the current pck transfers as 7,919,924 bytes). A normal return
   visit otherwise transfers about 3.3 KB.
2. Anyone who reloads mid-run loses that run; that is true of any deploy, and the
   build does not save partial runs.
3. None of this is a human playtest. Two live defects are photographed and fixed,
   but nobody has played the candidate on a real phone.
4. The unmeasured `DisplayServer` query above.

Nothing else argues against it. The suite is 122/122 on the candidate tree, the
artifact boots at both deploy sizes, and the two live defects (phone players told
about the Space key, pads waiting for the thumb to lift) are photographed side by
side with the candidate's behaviour.
