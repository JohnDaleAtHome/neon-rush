# W24 portrait camera framing

## Problem
At phone-portrait aspects the gameplay camera (fixed at (0, 4, 8.5), default
75-degree vertical FOV, KEEP_HEIGHT) shows under ~3.0m of half-width at player
depth (8.5m). The outer lanes sit at |x| = 2.2 and the character mesh extends
beyond that, so at 390x844 Mochi clipped the screen edge in the left/right
lanes and looked off the track (track edges at +/-3.6 extend past the visible
area). Pre-existing since v84; gameplay and collisions unaffected.

## Fix
scripts/main.gd: portrait_fov(aspect) widens the vertical FOV just enough that
the visible half-width at player depth covers PORTRAIT_MIN_HALF_WIDTH = 3.3m
(outer lane 2.2 + mesh + margin), clamped to [75, 95]. Landscape and desktop
keep the base 75 degrees. _update_camera_framing() applies it at camera
creation and on viewport size_changed. Camera position and the W16 feel/shake
base are unchanged.

390x844 now renders at fov ~80.1 with player_x = +/-2.2 fully on screen.

## Evidence
- /tmp/w24cap_left.png, /tmp/w24cap_right.png (rendered, xvfb + opengl3,
  390x844): Mochi fully on screen, on the track surface, in both outer lanes.
- tools/w24_lane_capture.gd: synchronous-stepping capture script.
- test_w24_portrait_framing.gd: fov math, clamp, aspect coverage, live camera.

## Regression
103/103 suites pass (5 batches: 21+20+20+22+20).
