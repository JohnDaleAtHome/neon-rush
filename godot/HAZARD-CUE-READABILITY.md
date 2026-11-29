# WIP hazard cue readability

Low hazards rotate their cylindrical body90 degrees, which also rotated the old UP label. Counter-rotate the label and transform its position from a world-upright offset into hazard-local space. Low-hazard labels sit slightly above the bale; all labels remain in front of their hazard. Replace UP/DOWN/X with JUMP/SLIDE/DODGE and reduce font size to fit the longer words. Same hazard meshes, spawning, movement and collision rules.

New test checks all three cue words, upright global rotation and intended world placement for normal and sea-wave low hazards. Hazard-cue, jump-buffer, systems and deterministic full campaign suites pass (8911 steps, zero retries). Local production release normal-input start/pause/resume/jump smoke has zero browser errors. Actual390x819 and1280x800 release pixels inspected; separate fixture-only preview places all three hazards at7m for legibility inspection. Fixture code is outside the project and excluded from this patch/export. These checks are not a natural campaign or device-performance certification.

Based on committed d4fee5f82c52. No hosting changes; frozen reviews and official game unchanged. Primitive hazard art remains WIP.

## November 30: action-colored cue words (W4 fix pass)

Cue labels were white text while hazard bodies already carried an action
color (amber low, cyan beam, magenta tall). At chase speed 16 the
offered window is 2.73s, so action recognition should not wait for the
player to read a word. add_cue now modulates the label to the hazard's
palette color: amber JUMP, cyan SLIDE, magenta DODGE (ring cues inherit
amber JUMP via the "low" mapping). Text, placement, upright correction,
scaling and hazard rules unchanged.

Verified with seeded L4 Shadow Comet captures at hazard distances
z=-38/-22/-10 (390x844): cues legible from mid distance before the
change; after the change DODGE reads magenta and SLIDE cyan in the
stacked-cue near frame, matching their hazard bodies. Static frames
cannot measure recognition speed for a human; this is a readability
improvement, not a measured-reaction claim. test_hazard_cues.gd asserts
the cue color per kind; full 84-suite regression green.

## Cue placement fix - 2026-11-30

Review found the DODGE word intersected/occluded by the dunes serpent
body at gameplay distance. Tall-kind cues now anchor at local y 1.30,
just above the 2.5-tall envelope top (the serpent head reaches 1.05),
so the full action word clears tall authored art in every animated
pose. Low cues stay at 0.5 above their pits; beam cues stay centered.
Depth testing unchanged (a recorded contract in test_cue_scale.gd);
test_hazard_cues.gd now asserts tall cues sit above the hazard body.
Verified in seeded 390x844 captures at z=-9 and z=-4: DODGE fully
clear of the serpent at both distances; no other cue hidden.
