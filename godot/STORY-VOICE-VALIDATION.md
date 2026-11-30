# W8: story voice lines in the HUD

Source-only work. No deployment or actual-device clearance.

Plan File week 8 (Jan 19-25): "level intro/outro lines from the approved
storyline in the HUD". Lines are quoted verbatim from STORYLINE.md (the repo's
story canon): the six level taglines open each story level, the six spoken
lines from "Lines the game can actually use" close it.

## Design

- `STORY_INTRO_LINES`: level taglines (level 1 "Where the journey begins."
  through level 6 "Home, at last."), shown for 6 seconds at story level start.
- `STORY_OUTRO_LINES`: spoken lines (Mochi, Wu Gang, the turtle, Mochi to the
  shadow, Chang'e), shown during the 5-second bridge-crossing unlock.
- Lines render in the status strip (status_label), not the metrics block:
  an earlier iteration appended a fourth HUD line and broke the existing
  layout guard (test_hud_telemetry "HUD above feedback"), so the story line
  takes the strip instead, with gameplay feedback (shield, magnet, chain,
  pickups) keeping priority. Non-story modes are untouched. The intro level
  gameplay hint banner (NeonHudTheme.LEVEL_HINTS) is unchanged.
- One storyline line keeps its original em dash ("That way - toward the
  Moon." in STORYLINE.md); quoted game text is verbatim.

## Validation

- `test_story_voice.gd`: intro line set+timed at level start, feedback
  priority over the line, line returns after feedback, line clears after its
  window, outro line during unlock, all six intro lines across levels, no
  story line in non-story modes. OK.
- test_hud_telemetry passes serially with the status-strip design.
- Full-suite run: see COMET-BRIDGE-VALIDATION.md (same regression batch).

## HUD wrap fix (post-W9 review)

Parent visual QA found story quotations clipping off the right edge at phone width (390 px).
Fix: the status strip now word-wraps (AUTOWRAP_WORD_SMART, two-line height, clip_text), and
update_hud pushes the unlock message and progress labels below a wrapped two-line strip so the
quote, the unlock text and the crossing progress never overlap. test_story_voice.gd asserts
every intro/outro line fits the strip width and height, the longest outro wraps to two lines,
and the strip/message/progress stack does not overlap. Frames l3-wrap.png and l4-wrap.png
(longest displayed lines, Grove and Sea outros) show full text with clean separation.
