# W18 — Moon Festival dressing

## What landed
- New `scripts/visuals/festival_decor.gd` overlay for the Neon Meadow (theme 0), integrated through `build_level_props` so it builds only in the meadow with light mode off, and is cleared on every world/light rebuild:
  - 10 red lantern poles with warm emissive globes + glow sprites along the track shoulders (alternating sides, z -10 to -131.5; kept inside the 145-unit wrap invariant after test_meadow_light/test_visual_integration caught poles at -138 breaking wrap periodicity).
  - A festival banner across the track near spawn: red cloth, gold trim, full-moon disc, gold jade-rabbit silhouette. Static start-gate landmark (tracked in festival_decor.static_props), NOT a scrolling prop: the first implementation put it in scene_props and it scrolled through the camera as a wall.
  - Mooncake table beside the track: round wooden table, four stacked golden mooncake cylinders.
  - Osmanthus cluster: dark leaf spheres with 12 golden emissive blossoms (Wu Gang's cassia tree tie-in), seeded placement.
- Menu theme: gold frame (ReferenceRect) + "MOON FESTIVAL - lanterns lit for Chang'e" ribbon Label as children of the opening card, so they follow its visibility automatically; journey-menu copy mentions the festival. The card texture itself is untouched (existing test pins the texture instance).
- Dressing is always-on for the meadow, not date-gated: the game's theme is the moon legend, and gating to the literal Mid-Autumn date would hide the work most of the year. Flagged as a judgment call.

## Evidence
- `test_festival_dressing.gd`: meadow-only build, world-change and light-mode stripping, static banner lifecycle, lantern globe count, menu ribbon + frame + copy, banner z stays fixed across gameplay frames.
- Count-expectation updates with inline comments (per standing rule): test_meadow_light.gd and test_visual_integration.gd scene_props 98 -> 149 (+51 festival pieces; banner not in scene_props).
- 4-size captures in /downloads: mochi-w18-festival-{1280x800,768x1024,390x844,1920x1080}.png and mochi-w18-menu-{1280x800,768x1024,390x844,1920x1080}.png.
- Full regression: 98/98 (5 batches 20/19/19/21/19, logs /tmp/w18_r1, r2, r3x, r4, r5).

## Limits
- Intermediate art: procedural primitives, no new licensed assets. Rabbit-on-moon motif reads as a silhouette, not illustration.
- Osmanthus petal drift (animated) was cut from this pass; clusters are static.
- Human eyeball pass on the 4 sizes still open beyond the captured frames.
