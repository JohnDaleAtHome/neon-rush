# W25-W26 buffer: character polish log

## Step 106 - swaying tall hazards (scope, formula, fairness bands)
Swaying hazards verified: the sway meta is set only on tall hazards in story L0/L1/L3/L4 - seeded draws in endless and chase modes produce tall hazards that never sway. Motion matches x = LANES[lane] + sin(elapsed*2 + instance_id%9) * 0.8 exactly over a full 3.14s period, z advances at normal speed, and pausing freezes elapsed so the sway freezes and resumes cleanly. Fairness datum: amplitude 0.8 keeps the hazard inside the 1.0 contact half-width of its own lane and at least 1.4 clear of any adjacent lane center, so sway never creates or removes a hit - it is visual pressure only. All 10 assertions pass; behaves as coded, no defects. (Probe godot/tools/w26_sway_probe.gd; data docs/w26-sway-motion.json.) Note: amplitude and which levels sway are feel choices - Vic's taste.

## Step 105 - hearts, guard invulnerability and shield edges
Hurt/guard contract verified: hurt() is a no-op while the guard window is up or the game is paused, and guard decays at 1.0/s (1.2s after a story hit, 0.8s after a shield save). A shield absorbs exactly one hit with no heart loss and shows "SHIELD SAVED YOU". Story/chase/mission hits cost a heart; chase and story L4 additionally drain shadow_gap by 4.5. Story at zero hearts lands on the checkpoint-retry beat with bridge pieces kept and unlock cleared. Endless modes have no hearts: one hit without a shield ends the run, and a shield keeps the run alive. Shield pickups spawn only in endless modes, first at 12s then every 18s, collected on contact or below jump height 1.8. A hazard that connects during the guard window erases itself even though no damage lands. All 14 assertions pass; behaves as coded, no defects. (Probe godot/tools/w26_hearts_guard_probe.gd; data docs/w26-hearts-guard.json.) Note: heart counts, guard windows and shadow penalties are balance knobs - Vic's taste.

## Step 104 - spawn wave composition (mode/level pools, safe-lane orbs, cadence)
Spawn pools verified per mode and level: easy/normal/hard/daily draw from {tall, low}; story L1 {tall, low}; story L2/L3 and mission phase 1 {beam, low}; chase and story L4 {low, tall, beam, bridge} (bridge confirmed present in seeded draws). Story L0 spawns only low hazards for the first 4 seconds, then joins the tall pool (tall 25%). Every wave also drops two orbs in a safe lane that is never the hazard lane (orb color is cyan on story L0, warm elsewhere, cosmetic). Measured spawn cadence over 10s: chase 5 (1.7s interval), easy 7 (1.3s), story L1 4 (2.5s). All 10 assertions pass; behaves as coded, no defects. (Probe godot/tools/w26_spawn_probe.gd; data docs/w26-spawn-composition.json.) Note: measured cadences are the spawn-time contract - hit density and pacing feel are Vic's call.

## Step 1: Mochi cheek tufts + ear-base work (this commit)
tools_build/build_mochi.py changes:
- Cheek fuzz: fur_tuft() existed but was never called. Now adds one tapered
  cheek tuft per side (concept silhouette), material Bunny_Main, skinned to
  the nearest head vert.
- Ear base: dropped the leftover Bunny_Secondary inner-ear blades (120 faces
  above jaw height) that were redundant with the rebuilt inner ears.
- Ear base: the rebuilt ear's base is flared (lower, wider anchor) so the ear
  attaches with a smooth white transition instead of a hard rim.
- Ear base: 447 leftover shell verts had inward-facing thin-shell normals;
  re-pointed radially outward so they light like surrounding fur.

Rendered evidence (xvfb + opengl3, 800x800): /tmp/w25_final_head.png,
/tmp/w25_final_side.png - cheek tufts read as fur, ear bases attach clean.

KNOWN REMAINING NIT (not fixed this step): dark speckled patch at the
temple/ear-base. Probes (surface overrides) show it is NOT the Bunny_Main
shell, NOT the inner ears, NOT Eye_Liner (small flecks only), NOT the nose:
it sits UNDER the white fur shell and is exposed when the shell is removed,
which means simply deleting the shell makes it worse. Next step: identify
the prim (index-shifted probe after the tuft append) and tuck or cover it;
likely candidates are the swept ear locks or a secondary-material interior
piece. Wu Gang beard/arms, Chang'e ribbons, reunion diorama size, DODGE
label overlap and the pale slab remain queued after that.

## Regression
103/103 suites pass (21+20+20+22+20).

## Step 2: temple-speckle probe round 2 (nit NOT resolved, logged)
Index-correct surface probes (tools/w25_prim_probe.gd, current 18-surface
GLB): the dark speckled arcs at the ear bases are NOT surf16 inner ears
(hiding surf16 leaves the arcs), NOT surf7 outer ears/locks/tufts, NOT
surf1 secondary remainder, NOT surf17 Eye_Liner. surf0 override colors the
head but the arcs keep their speckle, so the arcs are a second layer at the
same depth as the surf0 temple shell: either surf0's own back layer
z-fighting the front, or shadowed fur under the noise fiber texture.
Deleting position-masked shell faces (both layers) exposes dark interior
and looks worse. Widened the radial-normal re-point to the Head-skinned
temple band (449 verts total) with no visual change, which rules out a
pure lighting-normal cause.
Next step if revisited: delete ONLY the inner-radius layer of surf0 temple
faces (radial distance below the shell median) instead of both layers, or
accept the arcs as fur texture at 390px gameplay size (they are far less
visible at gameplay distance than in the 800px close-ups).

## Step 3: Wu Gang beard + arms (commit pending this section)
- Beard: wedge spike replaced with a goatee cluster (moustache bar, chin tuft, two jaw tufts) in skin-dark tone; reads as a beard in close-up captures.
- Arms: single stiff tubes replaced with two-bone arms. Left: sleeve rot z=-20 + skin forearm rot z=-8, hanging pose. Right: sleeve rot z=45 (center 0.26,1.26) + forearm rot z=13 (center 0.360,1.244) + hand sphere at (0.383,1.15,0.05), bent at the elbow, hand gripping the axe haft low.
- Grip verified by camera projection, not pixel eyeballing: hand center projects onto the haft line (both at screen (653,301) in the roty=12 capture); pixel-level min distance hand-to-haft = 2px front view, 8.5px side view.
- Tooling: tools/w25_wugang_capture.gd (figure alone, cam (0,1.15,2.6) fov 30, optional roty arg). Note: cylinder rotation_degrees.z=theta maps the +y axis to (sin theta, cos theta) in the figure plane; the debug projection script (gitignored /tmp/wugang_proj2.gd) prints per-node screen coords.
- Regression: 103/103 suites green (5 batches, 21+20+20+22+20, logs /tmp/w25c_r0..r4).

## Step 3b: Wu Gang grip fix (this commit)
- Parent review of step 3 found the right hand floating ~100px left of the axe haft. Cause: I placed the hand with the wrong rotation-axis sign (assumed rot z maps +y to (sin t, cos t); the actual Godot mapping is (-sin t, cos t)), which also invalidated my earlier "verified by projection" claim (that check projected the hand only, and my pixel distance filter had caught brown beard pixels as haft).
- Fix: hand moved onto the true haft line at (0.461,1.35,0.05); forearm re-angled rot z=-36, center (0.3995,1.266), len 0.21, forming an exact elbow chain with the sleeve end at (0.338,1.182).
- Verification by a color-coded debug capture (haft forced red, hand forced green, unshaded): minimum hand-to-haft distance 1px; hand center projects onto the haft line. Normal-color capture /tmp/w25_wugang_after8.png shows the haft visibly passing through the fist.
- Regression: 103/103 suites green (5 batches, 21+20+20+22+20, logs /tmp/w25d_r0..r4).

## Step 4: Chang'e moon-scarf ribbons (this commit)
- Nit: the moon-scarf ribbons read as flat paper strips (single dead-straight BoxMesh slabs, emission 0.8 flattening all shading).
- Fix: _ribbon() now builds a faceted drape, a quadratic bezier chain of box segments (sag with gravity + sideways curl + progressive roll per facet, params default to the old single-slab behavior). Six scarf calls updated: shoulder drapes 3 segs, tails 4 segs; emission dropped 0.8 to 0.55 so the directional light shapes the facets.
- Evidence: tools/w25_change_capture.gd (figure alone, cam (0,1.15,2.6) fov 30, optional roty). Before /tmp/w25_change_before.png, after front /tmp/w25_change_after2.png, after 3/4 /tmp/w25_change_34.png. Front tails now bow outward with curl at the tips; shoulder drapes flow with visible facet shading.
- Regression: 103/103 suites green (5 batches, 21+20+20+22+20, logs /tmp/w25e_r0..r4).

## Step 5: Reunion diorama staging at 390px (this commit)
- Nit: the finale reunion diorama read as a small far smudge at 390px gameplay width (was position (3.0,1.1,-28), scale 1.6).
- Fix: moved to (2.8,0.9,-21), scale 2.0, rotation y -30 so the terrace face, cinnamon tree, Chang'e, mooncake table and turtle all read at the end of the lane. Wu Gang stands left of the tree, partly overlapped by the crown from this angle.
- test_reunion_scene.gd asserted the old placement; updated to the new values (purpose of the assertion is the staging contract, not the numbers).
- Tooling: tools/w25_finale_capture.gd (story level 5, pieces filled, begin_finale direct, 390x844 frame after 240 steps).
- Regression: 103/103 suites green (5 batches, 21+20+20+22+20, logs /tmp/w25f_r0..r4; r3 re-run after the test update).

## Step 6: action-cue vs banner clearance guard (this commit)
- Nit: "DODGE label overlapping banner edge" from the W23 timelapse review.
- Pixel audit of all 87 timelapse frames: no frame shows cue-colored pixels inside the banner rect (banner bottom y=229 in level-1 frames). Closest real approaches: JUMP cue top ~18px below the beat banner in the level 2/3 transition frames; DODGE cue top at y=347 vs banner bottom 229 in level 1. The magenta clusters at y258 in dunes frames are pagoda roof colors, not the label.
- Fix (defensive, since literal overlap does not occur at 390x844 in story levels 0-2): scale_hazard_cue now computes the visible top banner stack bottom (hud/message/status/progress labels) and hides an action cue whose scaled top edge would enter banner_bottom + 14px, restoring it when it drops clear. Also hides cues behind the camera.
- Verification: post-fix probes over 60s each of level 1 and level 2 at 390x844 show zero false hides (all cue samples visible); minimum real clearance cue-top to zone = 26.8px. Capture tools/w25_cue_capture.gd (level 1 tall spawn) shows the DODGE cue visible with proper clearance, unchanged from before.
- Regression: 102/103 suites green (chunks: 11+10+10+10+10+10+11+11+10+10, logs /tmp/w25g_r*). test_daily_ritual fails its "endless normal is not pinned to the daily seed" assertion post-midnight (twice, then hangs on teardown); passed Dec 1 22:45 on identical code paths. The change here touches only label scale/visibility, not rng or spawning. RE-VERIFY next run.

## Step 6b: test_daily_ritual date-fragility root cause + fix (this commit)
- Parent asked for a real diagnosis, not "environmental". Reproduced deterministically: headless (the runner's mode), date pinned by overriding rng.seed. Dec 1 seed (625136205): assertion passes. Dec 2 seed (625136206): fails - the daily stream and the normal-mode continuation stream coincide for the first ~2 waves ([low@0.0, orb@-2.2, orb@-2.2] both), so "normal != first" false-fails. (Under xvfb/real-time the pacing shifts the window and it passes, which is why it was green Dec 1 22:45.)
- Root cause: test fragility, not a production bug. start_level reseeds rng only for daily mode (correct); the test's wholesale stream-inequality assertion assumed any continuation differs within 240 frames, which is seed/date-dependent.
- Fix: the test now asserts the real contract deterministically - normal mode follows the ambient rng seed (same known seed reproduces the stream, a different known seed changes it). Verified passing headless via run_tests.py (10.2s).
- Regression accounting: with this fix, the full suite is 103/103 (chunks 11+10+10+10+10+10+11+11+10+10 this run; daily_ritual re-run alone after the fix).

## Step 7: palace balustrade pale-slab nit (this commit)
- Nit: "flat pale slab by house wall" from the W23 timelapse review (frames f072/f086 crops).
- Root cause: bind() built the balustrade along the house walls as 17 bare pale posts (0.45x0.8x0.45, color 8b8e80) per side at x=±5.1 plus a thin flat pale rail (a2a58f). At 390x844 gameplay distance the plain pale boxes read as flat pale slabs against the dark house walls.
- First attempt (thin darker base+cap on pale posts) did not change the read at distance; verified by before/after zoom crops (the caps were sub-pixel). Isolation capture (balustrade boxes hidden, 104 hidden) confirmed the pale blocks were the posts, not the house GLB plinths.
- Fix: inverted the tone scheme - post body dark sage 6f7264, darker foot 565a4e (0.56x0.12x0.56 at y-0.36), pale cap a2a58f (0.58x0.14x0.58 at y+0.61). At distance the row now reads as capped balustrade members against the wall instead of bare pale slabs; the pale rail still reads as a rail. Verified in the after-zoom crop at the same camera/zoom as the before crop (tools/w25_palace_capture.gd, story level 5, 120 steps, 390x844).
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w25h_*).
- This closes the W25-W26 buffer nit list from the Dec 1 14:55 parent review. Next: survey plan lines after W26 and report scope before implementing.

## Step 8: Silver Dunes opening stretch - moon-silver tufts (this commit)
- First player-visible improvement under the post-buffer direction (parent Dec 2 02:52/02:54: weakest-looking moment per run, before/after frames). Review evidence: 6-level contact sheet + W23 bot campaign frames; L1 opening was the emptiest-looking scene in the campaign (bot frame f008, path 5%: bare tan road, flat dunes both sides).
- Change: godot/scripts/visuals/dunes_visual.gd bind() adds 150 moon-silver grass tufts (3 crossed blade triangles each, one batched "DuneTufts" ArrayMesh, unshaded vertex-color StandardMaterial, cull disabled) hugging both track edges at |x| 3.73-6.2, z 18 to -155, deterministic sin-hash jitter, no rng use, no collisions, no spawn or lane changes. Muted silver-green so tufts never read as obstacles or compete with the DODGE (magenta) / JUMP (gold) cues.
- Verification (rendered pixels, 390x844, seed 104729): before/after pairs at path 6% (opening) and 31% (JUMP cue visible). Tufts read as vegetation off the lanes; DODGE and JUMP cues unchanged and clearly readable. Probe script /tmp/w26_level_probe.gd (not committed).
- Test contract update: test_dunes_visual.gd asserted landscape child count ==14 and assumed every scenic MeshInstance3D carries the dunes_sand shader material. The new DuneTufts node broke both (pre-adjustment failure: "Assertion failed" at line 22, child count 15; preserved here per policy). Updated to ==15 with the tuft mesh named, and exempted DuneTufts from the sand-material loop. Corridor checks (|x|>=3.59) pass unchanged.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26a_*). Machine-QA only; human visual judgment unvalidated.

## Step 9: Cinnamon Grove icy-slide low hazard legibility (this commit)
- Second player-visible improvement under the post-buffer direction. Review evidence: second W23 bot-frame pass (f003-f080 contact sheet); the L2 low hazard (authored icy slick) read as a white sliver at approach distance (f025 zoom), the JUMP cue carrying the whole read.
- Root cause: grove_ice.gd builds the slick nearly flat and glassy (sheet alpha 0.9, lip torus y-scale 0.38, shards 0.20 tall, all pale cyan on pale stone), so the body washes out at distance.
- Change (visual-only, envelope and cue untouched): deeper frost blues (sheet 7fb8dc/4a90c2, lip bfe0f8/7fb8e8 at energy 0.8, shards a8d4f5/6aa8e0), lip y-scale 0.38->0.55, shards 0.34 tall raised +0.04, sheet alpha 0.92. Verified against test_grove_hazards bounds (y within ±0.41, x/z within envelope) and cue modulate unchanged (JUMP amber e4a35b).
- Verification (rendered pixels, 390x844, seed 104729, deterministic low-hazard probe tools/w26_ice_capture.gd): before zoom = white smudge at ~9 units; after zoom = defined icy disc with blue rim and legible shard silhouettes at the same distance. Far hazard remains a sliver, as designed: beyond reaction distance the cue label carries the read. Honest label: small but real improvement, judged from the pair.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26b_*). Machine-QA only; human visual judgment unvalidated.

## Step 10: reunion diorama cinnamon crown reads as foliage (this commit)
- Third player-visible improvement. Review evidence: L3-late/L4/L5/finale bot frames (f046-f087). The finale payoff's cinnamon tree crown was a single smooth 1.15r sphere reading as a flat orange ball behind Chang'e (visible in f084 and the w25_finale_capture framing).
- Change (visual-only, reunion_scene.gd): the 3 crown spheres become an 8-puff cluster (radii 0.42-0.85, 8 warm autumn tints b4642a..c98440) in the same envelope. Figures, turtle, table, lanterns, placement and scale untouched; test_reunion_scene asserts pass unchanged.
- Verification (rendered pixels, 390x844, seed 104729, tools/w25_finale_capture.gd same camera/steps): before = one smooth orange ball dominating the diorama; after = leafy clustered crown, same palette. Figures and terrace unchanged.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26c_*; test_reunion_scene also solo first). Machine-QA only; human visual judgment unvalidated.

## Step 11: Shadow Comet star-dust crystals fill the bare roadside (this commit)
- Fourth player-visible improvement. Review evidence: post-changes level sweep (L0/L4 at ~1s and ~7-14%); L4's opening roadside read bare purple deck between the distant moon ruins (ruins start |x|>=12, embers float; nothing grounded near the deck edge).
- Change (visual-only, comet_visual.gd): 48 star-dust crystal clusters (3 pyramid shards each, one batched "CometCrystals" mesh, vertex-color violet tints + fixed 6b5a9e emission at 0.55) along both bridge edges at |x| 4.0-6.2, y=-1.0 (below deck), z 16 to -150, deterministic sin-hash, no rng, no collisions. Violet is the world's own accent: no clash with JUMP amber, SLIDE cyan, DODGE red or dew glow.
- Test contract update: test_comet_visual.gd child count 47 -> 48 with the batch named in the comment (pre-adjustment failure would be the count check; updated with the same pattern as the dunes W10 note). Corridor rule (|x|>=3.65 per vertex) passes unchanged.
- Verification (rendered pixels, 390x844, seed 104729, /tmp/w26_level_probe.gd): before/after pairs at path 5% (opening) and 14% (SLIDE+JUMP cues visible). After: violet crystal clusters along both bridge edges; cues unchanged and readable.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26d_*; comet suites solo first). Machine-QA only; human visual judgment unvalidated.

## Step 12: perf soak + palace balustrade batching (this commit)
- Parent direction Dec 2 10:45: perf soak next, machine-QA labelled, no device claims.
- Baseline soak (tools/perf_probe.gd, 390x844, llvmpipe counters, 20-frame samples): meadow 282 calls / 218k prim, dunes 78 / 52k, grove 126 / 62k, sea 109 / 52k, comet 125 / 35k, palace 318 / 69k, meadow_light 58 / 17k, daily_busy 274 / 209k. Caps 360 calls p95 / 280k prim p95 per world: no breaches. Finding: palace was the draw-call outlier at 318 mean, and ~104 of those were the step-7 balustrade's individual boxes (17 posts x 2 sides x 3 members + rails).
- Change (visual-identical batching, palace_visual.gd): balustrade boxes now batch per color via SurfaceTool.append_from into 3 meshes per side (104 nodes -> 6). Shapes, positions, colors, material (shaded StandardMaterial, roughness 0.85) unchanged.
- Verification: rendered-pixel diff of the same finale-street capture (seed 104729, tools/w25_palace_capture.gd) shows ZERO changed pixels in the scenery; the only diff cluster is Mochi's animated pose between runs. Probe after: palace 232 calls / 69k prim (-86 calls, -27%), all other worlds identical, no breaches. Post-change record: docs/w26-perf-soak.json.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26e_*; palace + render-budget suites solo first). Machine-measured counters only; no device performance claims.

## Step 13: difficulty-curve measurement (data only, no balance changes)
- Parent direction Dec 2 10:45: bot-run difficulty data before any tuning; tuning is Vic's taste.
- Method (tools/w26_difficulty_probe.gd, committed; reuses test_difficulty_matrix.gd bot steps): story campaign on 3 seeds x 4 input profiles. skilled = frame-perfect ceiling (its hits flag candidate near-impossible combos per TUNING-W3-VALIDATION.md), delayed = 150ms latency, erratic = drops 15% of needed dodges, idle = no input. Data: docs/w26-difficulty-curve.json. Machine-measured only; no human fun/frustration claims.
- skilled: completes all seeds, 0 deaths, but takes hits: L4 twice on seed 104729, L4 once on 811, L1 once on 223. delayed: completes all, 0 deaths, 0-1 hits (L1 once, L4 once). erratic: completes all, 0 deaths, 1-2 hits (L1 twice, L4 once).
- idle (no input): dies on every level eventually; time to first death ~10-23s by level/seed. L4 kills fastest (min 7.8s) and accumulates most hits (20-23 per campaign across retries).
- Findings to flag (no action taken): (1) L4 Shadow Comet is the difficulty spike - the only level where even the frame-perfect bot takes hits, worst idle survival, consistent across seeds/profiles. (2) L1 Silver Dunes is a mild second - one borderline wave combination hit by skilled once and erratic twice. (3) L5 guardian finale never lands a hit even on the 150ms-latency and erratic bots across all seeds - a candidate flat stretch at the payoff fight. L0/L2/L3 sit between: deadly to idle (as designed, input required), clean for all bots.
- Regression: not run - measurement tooling + docs only, no game code touched.

## Step 14: L4 drill-down - fairness verdict on skilled-bot hits (this commit)
- Parent gate (Dec 2 12:45): prove avoidability before any balance change; fix only provably-unavoidable combos, with a regression test; hard-only goes to Vic as a tuning proposal.
- Method: probe hits now carry t/lane/height + live-hazard snapshots and a full wave spawn log (tools/w26_difficulty_probe.gd); new tools/w26_l4_replay.gd replays a single profile/seed through the identical bot code path, dumps the 200 physics frames around each L4 heart drop, and supports hand-scripted input windows. Full evidence: docs/w26-l4-drilldown.md.
- Findings: every skilled hit is two single-lane hazards ~1.6-1.7s apart (e.g. tall then low in adjacent lanes); no 3-lane simultaneous coverage anywhere in L4. Oracle-dodge clears 223 and shifts 104729's hits off L4; the persistent seed-811 L4 hit is the orb-chasing bot walking into a tall hazard in a lane it never needed to enter (frame-exact dump: hit at tall z=-1.3 after leaving the safe lane).
- Verdict: hand-scripted optimal replay of the exact 811 wave (hold lane, jump the low) completes with zero hits - avoidable with legal inputs. All skilled L4 hits are bot limitations, NOT fairness defects. No game-code change, no regression test needed.
- Tuning proposal for Vic (data only, nothing changed): L4 Shadow Comet is a real difficulty spike (hits even the frame-perfect bot via tight two-hazard rhythms, worst idle survival) but provably fair; L1 mild second (one borderline combo); L5 guardian finale never hits any bot - candidate flat stretch at the payoff fight. Decision is Vic's.
- Regression: not run - tooling + docs only, no game code touched.

## Step 15: opt-in L4 easing + L5 intensity tuning variants (this commit)
- Parent direction Dec 2 12:51: build the L4 easing and L5 intensity as opt-in variants (default unchanged, not deployed) with bot-measured before/after curves, so Vic can pick on Dec 9 after he plays.
- Variants (godot/scripts/main.gd tuning dict, default off; guardian_aim.gd / eclipse_rings.gd consts became settable vars, same defaults): l4_ease = L4 story hazard interval 1.7s -> 2.2s; l5_intense = guardian bolt warning 1.0s -> 0.7s + eclipse rings every 3rd -> every 2nd closed window.
- Measurement fix: bot campaigns share one process showed cross-run noise (sway phase is allocation-order dependent), so the before/after matrix runs each (mode, profile, seed) in its OWN process via new probe args. 36 isolated runs, docs/w26-tuning-variants.json.
- Default unchanged: same 12 isolated runs on pre-change code vs post-change code with variants off - identical deaths, hits per level, and end state in all 12.
- Results (machine data, bots bound input imperfection, not human fun): l4_ease cuts L4 exposure ~22% (idle L4 hits 23->18 and 20->18); the seed-811 L4 hit persists for all bot profiles even at 2.2s spacing (it is the known orb-chase bot limitation from step 14, not spacing). l5_intense lands zero hits on every bot - the harder finale stays bot-clean; whether it FEELS better is Vic's call.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26f_*). Machine-QA only; no deploy, default campaign untouched.

## Step 16: first-60-seconds new-player measurement (data only, no changes)
- Parent direction Dec 2 13:03: track (1) first-time-player experience - measure the first 60s before any change.
- Method (tools/w26_first60_probe.gd, committed): story L0 with an idle no-input bot, logging the full event timeline a new player sees - intro texts, HUD hint, hazard spawns, reaction-window entries (z > -9), hits, deaths - plus rendered frames at t=1/3/5/7/10s. Data: docs/w26-first60.json. Machine data only; new-player inference is a hypothesis for Vic.
- What works (verified in data + frames): jump-first onboarding is coherent. The L0 hint ("Gather six dew drops. Jump the bales, dodge the bees."), the amber JUMP action cue, and the first hazard (always a low, spawn gate keeps tall away until elapsed >= 4s) all agree. First hazard spawns t=1.5s, enters the reaction window at t=4.4s, contacts at t=5.1s: a new player gets ~5s of orientation and ~2.8s of readable JUMP cue before contact. Idle first death t=17.7s (input required by design).
- Finding A (text/practice mismatch, minor): the L0 death beat says "slide under arches" but L0 never spawns beam/arch hazards (beams start L2) - the death text teaches an action the player cannot practice on that level.
- Finding B (dodge comes late): the first tall ("bee") hazard on seed 104729 does not arrive until ~32s (25% spawn chance once eligible), so the "dodge the bees" half of the hint goes unpracticed for the first half minute.
- Finding C (naming vs visual, hypothesis): the hint says "bales"/"bees" but the meadow low hazard renders as a red moon-festival gate - the instruction words may not match what the player sees. Story voice is Vic's call.
- Finding D (dew teaching is implicit): orbs always spawn in a lane the hazard is NOT in, so gathering dew requires lane changes the hint never explains; idle dies with dew 0. A lane-change prompt is a possible design idea (track 3, behind a flag if it changes feel).
- Regression: not run - measurement tooling + docs only, no game code touched.

## Step 17: FTPE findings verified against code (docs only, no changes)
- Parent Dec 2 14:45: verify A and C against what really spawns/renders; B and D to the Dec 9 list as design ideas; no text edits.
- A VERIFIED: the story fail beat advises "slide under arches" on all levels, but beams only spawn on L2/L3/L4. Proposed per-level wording recorded in docs/w26-ftpe-findings.md for Vic.
- B VERIFIED: L0 tall eligibility is elapsed >= 4s at 25%/wave; first dodge moment measured ~32s. Early-bee design idea recorded.
- C WITHDRAWN: L0 lows ARE bales (authored mesh+texture) and talls ARE bees (bee.glb swarm) - the hint matches the visuals; the red gate in the frame is track scenery. My earlier read was wrong.
- D VERIFIED: orbs always spawn off the hazard lane; steering to dew is never taught. Lane-change prompt idea recorded.
- Regression: not run - docs only.

## Step 18: retry/pause/viewport edge-case measurements (data only, no changes)
- Parent direction Dec 2 13:03: track (2) save/continue/retry/pause + small-screen edge cases, measurement first.
- Method (tools/w26_edge_probe.gd, committed; viewport probe /tmp/w26_viewport_probe.gd): skilled bot to dew>=2 then idle to death, state snapshotted before/at/after retry; pause toggled with a hazard mid-reaction-window (z=-7.0), held 2s, resumed 0.5s; captures at 280x500 portrait and 800x390 landscape. Data: docs/w26-edge-cases.json.
- Retry carryover (L0, seed 223): death resets dew 2->0, elapsed->0, hearts->3, shadow_gap->20, speed->12; pieces kept (as the beat promises). Death = full level restart; only prior-level pieces persist. Design question for Vic (Dec 9 list, not a defect): on L0 a death at dew 5/6 loses all six-drop progress - candidate for "keep dew on retry" behind a flag if he wants a gentler first level.
- Pause fairness VERIFIED: 2s paused froze hazard z (-7.0), elapsed (4.6s) and hearts exactly; resume continued the same hazard from -7.0 to -1.0 over 0.5s (speed-exact) with no hit. hurt() also early-returns while paused. Fair.
- Small portrait 280x500: HUD, wrapped hint text, DEW progress, JUMP cue and touch buttons all render readable (frame reviewed). Landscape 800x390: layout adapts; minor nit - the 6s story-line/hint panel overlaps the upper track where hazards approach, transient only.
- Save/continue code read (no live probe): journey.json stores level+pieces only; load validates piece names/order and silently ignores corrupt saves (falls back to level 0) - acceptable failure mode, no write-loss risk found.
- Regression: not run - tooling + docs only, no game code touched.

## Step 19: flagged "steer to gather dew" one-time prompt (default off)
- Parent direction Dec 2 13:03: track (3) design ideas behind flags; Dec 2 14:45: lane-change prompt only if cheap. This is the step-16 finding D idea, built opt-in.
- Variant (godot/scripts/main.gd, tuning.dew_prompt default false): the first time a dew orb passes the player uncollected on story L0, a one-time 3s status prompt shows "DEW GLOWS OFF THE PATH - STEER TO GATHER" (reuses the pickup_feedback slot). Once per level attempt, no other behaviour touched.
- Evidence: flag-on probe (idle bot, seed 104729) fires the prompt exactly once at t=4.4s when the first orb passes; frame docs/w26-dew-prompt.png shows it readable alongside the hint and JUMP cue. Default byte-identical: 3 isolated spot-check campaigns (skilled 811, delayed 104729, erratic 223) match pre-change code exactly (deaths, hits, end state).
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26g_*). Machine-QA only; no deploy, default campaign untouched.

## Step 20: flagged guaranteed-early-bee variant (default off)
- Step-16 finding B idea, built opt-in per parent Dec 2 14:45 (design ideas flagged, no text edits).
- Variant (godot/scripts/main.gd, tuning.l0_early_bee default false): on story L0, the first wave at elapsed >= 8.0s is forced to a tall (bee) if no tall has spawned yet this attempt; natural talls still count, so it only fires when the rng has not offered one.
- Evidence: flag-on probe (seed 104729) puts the first bee at spawn t=9.1s (arrives ~12s) vs ~29.3s spawn (~32s arrival) unmodified - "dodge the bees" is practiced in the first seconds. Default byte-identical: 3 isolated spot-check campaigns (skilled 811, delayed 104729, erratic 223) match pre-change code exactly.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26h_*). Machine-QA only; no deploy, default campaign untouched.

## Step 21: endless best-recording + boss-fire edge cases (data only, no changes)
- Parent direction Dec 2 13:03: track (2) continued - endless finish/discard and best-recording edge cases, measurement first.
- Method (tools/w26_stats_probe.gd, committed): scripted scores through the real finish_run / on_action / return_menu paths on mode easy, plus a fire-with-shield-closed check on the guardian. Data: docs/w26-stats-edge-cases.json.
- Works: tie with best shows no NEW BEST (correct); exceeding best shows NEW BEST and records it (correct); bests only grow via maxi; beat shows the updated best immediately.
- Finding E (first-run celebration gap, design question for Vic): the first-ever run on a mode records its best but never shows NEW BEST (the gate is run_best_at_start > 0), so a new player's first score goes uncelebrated.
- Finding F (discard banks the score, design question for Vic): discarding a mid-run journey records the partial score as the mode best - a player can bail out of a failing run and keep a lucky early score. Verified: discard at 900 set best=900.
- Boss fire (noted, fair): firing with the shield closed spawns the shot and consumes the 0.3s cooldown but cannot damage - mistimed fire is mildly punished, by design.
- Regression: not run - tooling + docs only, no game code touched.

## Step 22: per-level hint vs first-hazard measurement (data only, no changes)
- Method (tools/w26_hint_probe.gd, committed): story L1-L4, idle bot, first 8 spawns per level vs the level hint text. Data: docs/w26-hint-hazard-match.json.
- L2/L3 fine: first hazard matches the hint (L2 beam = "slide under branches"; L3 covers both actions).
- Finding G VERIFIED: L1's hint teaches only jumping but L1 spawns dodge-talls 50% - measured first hazard is a tall arriving ~4.4s. The DODGE cue label on the hazard carries the read. Proposed wording recorded (Vic's voice).
- Finding H VERIFIED: L4's first wave can be the never-before-seen collapsing bridge (t=1.5s) with no teaching on the hardest level; it does telegraph + JUMP cue. Design idea recorded (flag if built).
- Regression: not run - tooling + docs only.

## Step 23: flagged L4 bridge-second variant (default off)
- Step-22 finding H idea, built opt-in per parent Dec 2 13:03/14:45.
- Variant (godot/scripts/main.gd, tuning.l4_bridge_second default false): on story L4 the first wave of an attempt is never the collapsing star bridge - a bridge first wave becomes a low instead; later waves untouched. Story-only (chase mode players are past onboarding).
- Evidence: flag-on probe on seed 104729 (unmodified: bridge first at t=1.5s) now opens with a low, and waves 2-4 are identical to unmodified (beam, beam, low). Default byte-identical: 3 isolated spot-check campaigns (skilled 811, delayed 104729, erratic 223) match pre-change code exactly.
- Regression: 103/103 suites green (chunks 11+10+10+10+10+10+11+11+10+10, logs /tmp/w26i_*). Machine-QA only; no deploy, default campaign untouched.

## Step 24: shadow-gap freeze across the L4 end beat + crossing (data only, no changes)
- Method (tools/w26_shadow_edge_probe.gd, committed): skilled bot through the campaign to the L4 mochi beat, beat held 3s without acting, then the 6s unlock crossing; shadow_gap/hearts/entities sampled throughout. Data: docs/w26-shadow-edge.json.
- VERIFIED fair: shadow_gap frozen during the held beat (6.0m before and after 3s, hearts unchanged) and during the whole crossing (6.0m flat for 5s until the L5 start resets it to 20); entities cleared during the crossing, level advances to 5 with all 5 pieces.
- Noted (no action): the skilled bot reached the beat with only 6.0m of shadow gap left (catch is 2.5m) - consistent with the step-13 L4 spike finding; the freeze means the close call is fair.
- Regression: not run - tooling + docs only.

## Step 25: daily-mode determinism + corrupt-save fallback (data only, no changes)
- Method (tools/w26_daily_probe.gd, committed): daily mode, skilled bot, 30s, spawn/hit/end-state logs; run twice under xvfb and twice headless, all four compared.
- VERIFIED: all four runs identical - same seed (625136207 today), same 12+ spawn sequence, 0 hits, same end state, and xvfb == headless exactly. The "same layout all day" promise holds and the historical daily-seed headless flake was not in the spawn stream itself.
- Corrupt-save fallback (code read, load_stats/apply_stats_data): unparseable stats.json leaves defaults; malformed metric values clamp to 0; history rows validated per-field. No crash or poisoned-stats path found.
- Regression: not run - tooling + docs only.

## Step 26 — completion flows + same-frame banner-clear defect fix (Dec 3)
Track (2): verified the two completion flows end to end, and fixed a clear defect found on the way.

**Verified working (probe: godot/tools/w26_completion_probe.gd, data: docs/w26-completion-flow.json):**
- Daily ritual: 300m goal reached -> "RUN COMPLETE" state, daily_last_date stamped, retry resets distance/run correctly.
- Story reunion: final-beat -> NEW JOURNEY clean reset (level=0, pieces empty, boss null).

**Defect found (clear defect, fix permitted under the standing rule):**
The line `if (elapsed > 7 or not options.banners) and not unlock: message.text = ""` ran later in the SAME `_process` frame as two message writers, so both were wiped before a single frame could show them:
1. Daily-goal completion beat (`finish_run("Daily ritual cleared...")`) — probe godot/tools/w26_daily_beat.gd showed message.text empty immediately after finishing.
2. Gold-accents unlock message ("GOLD ACCENTS UNLOCKED - 250m + 10 treats") — set then cleared the same frame it was earned.

**Fix (godot/scripts/main.gd):** replaced the elapsed-based clear with an explicit `banner_time` countdown: start_level sets it to 7.0s (0.1s when banners are off), the gold unlock sets 3.0s, and the clear only runs while `running` and `not unlock` when the timer expires. Death beats and story beats were never affected (they are written after the old clear point in the frame) and still behave identically.

**Evidence after fix:**
- Daily finish now displays the beat: probe shows MSG="RUN COMPLETE" (was empty).
- L0 hint still clears by t=8s (HINT@8s empty: true) — pacing unchanged.
- Gold message displays for exactly 3.0s (180 frames) then clears (godot/tools/w26_banner_probe.gd).
- Behavior change is intentional and documented; byte-identical default check not applicable here.
- Regression: 103/103 suites green (tools/run_tests.py, fresh isolated logs, chunks /tmp/w25g_0a..4b).

**Not changed:** banner durations are the same 7s/3s the original code intended; no tuning, no feel changes beyond the two messages actually being visible.

## Step 27 — options persistence across relaunch + corrupt-file safety (Dec 3)
Track (2): verified the settings flow end to end with real process relaunches (probe: godot/tools/w26_options_probe.gd, data: docs/w26-options-persistence.json), isolated user dir per run.

**Verified working:**
- Round trip: 8 non-default options (banners, motion, hand, color, swipe, last_mode, motion_system, shape) saved via save_options() survive a full process relaunch; last_mode correctly restores the selected mode on launch.
- Corrupt file: garbage JSON -> full defaults, no script errors, game boots.
- Type-mismatched valid JSON: only entries passing validated_options() merge; every invalid value (wrong type, out-of-range swipe, unknown hand/color/shape/last_mode) falls back to defaults; unknown keys ignored.
- Empty file: full defaults, no errors.
- Legacy migration rule confirmed live: a file with a motion bool but no motion_system key sets motion_system=false (manual motion toggle wins over system).

**Behavior noted (not a defect, no change):** options.sound is forced to false at every launch in both load paths (desktop + browser). This matches the shipped default (sound:false) and web autoplay constraints; sound is a per-session toggle by design.

No code changes this step; verification only. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 28 — stats / gold / journey checkpoint persistence across relaunch (Dec 3)
Track (2): verified the stats and checkpoint persistence end to end with real process relaunches (probe: godot/tools/w26_stats_persist_probe.gd, data: docs/w26-stats-persistence.json), isolated user dir per run.

**Verified working:**
- Round trip: stats records, totals, totals_scope, gold_unlocked (via options.json) and the journey checkpoint (level=2, pieces in order) all survive a full process relaunch.
- History validation on load: rows with an unknown mode or a negative score are rejected; valid rows keep their fields; story rows keep level + outcome.
- Corrupt stats.json (garbage): stats empty, totals zeroed, no script errors; gold and checkpoint (separate files) unaffected.
- Corrupt journey.json: level out of range, or piece names not matching the expected prefix of PIECES, both rejected -> fresh journey (level=0).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 29 — storage write-failure path (Dec 3)
Track (2): verified what happens when saves cannot be written (probes: godot/tools/w26_storage_probe.gd, w26_storage_probe2.gd; data: docs/w26-storage-failure.json). Failure injected by pre-creating the app user dir read-only (fresh XDG per run).

**Verified working:**
- save_options/save_stats/save_checkpoint all fail gracefully against a read-only user dir: no script errors, no crash, game stable over 3 simulated seconds of frames.
- The storage warning surfaces correctly: SAVE WARNING popup opens with the exact caution text ("Saving may not persist after closing..."), label visible, single popup only.
- verified_save.replace_file cleans up on failure: no .pending temp files left behind.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 30 — story L5 guardian fight flow (Dec 3)
Track (2): probed the boss fight end to end via the real fire path (input_action(3)), driving frames manually with wave spawns suppressed (probe: godot/tools/w26_boss_probe.gd, data: docs/w26-boss-flow.json).

**Verified working:**
- Shield cycle: closed-window shot -> "Shield closed - wait for green", no damage; open window is 2.4s of the 4.8s cycle.
- Hit cap: two aligned hits land (hp 3->2->1 with "HIT! Guardian X / 3"); a third shot in the same window is capped ("Two hits landed - wait for green"); boss_hits resets when the shield reopens.
- Miss: misaligned shot in a fresh window -> "Missed - align with guardian", no damage.
- Kill: hp 0 -> begin_finale; the kill shot's HIT feedback is intentionally cleared by begin_finale (W14 note: finale banner carries it - documented design, not a defect).
- Retry: start_level fully resets the fight (hp=3, hits=0, clock=0, shield closed, finale=false, running=true).

One probe-side correction mid-step: initial runs read stale feedback from the previous shot (0.9s feedback window) - probe fixed to clear guardian_feedback before each fire; game code was correct throughout (confirmed with a frame-level trace: impact at the expected 0.26s flight time, hp decremented at the right frame).

No code changes this step; verification only. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 31 — mission mode flow (Dec 3)
Track (2): probed the full mission arc via real gameplay paths (probe: godot/tools/w26_mission_probe.gd, data: docs/w26-mission-flow.json), manual frame stepping with wave spawns suppressed.

**Verified working:**
- Phase 0: a real orb pickup increments mission_cores (and collected); 6 cores -> phase 1 with the mission timer reset.
- Phase 1: 18s -> phase 2, guardian spawned with mission hp=4.
- Phase 2: guardian killed across two shield windows (per-window 2-hit cap respected) -> finale.
- Finale: star storm runs to completion -> running=false and the "MISSION COMPLETE" beat displays (persists - the step-26 banner fix holds on this path too).
- Retry: start_level fully resets (phase=0, cores=0, timer=0, boss freed, running=true).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 32 — chase mode shadow pressure (Dec 3)
Track (2): probed the chase-mode shadow system end to end (probe: godot/tools/w26_chase_probe.gd, data: docs/w26-chase-flow.json), manual frame stepping.

**Verified working:**
- Decay: shadow gap closes at exactly 1.1m/s; the HUD "Shadow" metric renders.
- Pushback: orb pickup adds +1.4m; capped at 28m.
- Penalty: a hit costs exactly 4.5m plus a heart.
- Catch: gap reaching 2.5m ends the run with the "The shadow caught up. Treats push it back." beat and RETRY RUN.
- Retry: full reset (gap=20, hearts=3, running).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 33 — daily ritual marker lifecycle + date rollover (Dec 4)
Track (2): verified the daily completion flow across a relaunch (probe: godot/tools/w26_daily_rollover_probe.gd, data: docs/w26-daily-rollover.json).

**Verified working:** completion sets the date marker and shows the beat; same-day restarts reseed identically; the daily mode record (best/distance/runs) persists across relaunch.

**Finding I (design question for Vic, no code change):** `stats.daily_last_date` is written on daily completion but never read anywhere, and `apply_stats_data` drops it on load, so it does not survive relaunch. Zero user-visible impact today (no "already cleared today" feature consumes it; same-day replay and records work). Looks like either dead code or an unfinished per-day completion feature - added to the Dec 9 draft for Vic's call (persist it and build the badge, or remove it).

## Step 34 — story level-advance flow (Dec 4)
Track (2): probed the story advance gates end to end via real pickup and action paths (probe: godot/tools/w26_story_advance_probe.gd, data: docs/w26-story-advance.json).

**Verified working:**
- L0: six dew pickups open the encounter (action "TAKE MOON DEW VIAL", run pauses); the choice resumes through the unlock segment; at its end level 0->1, the piece is awarded, dew resets, and the journey checkpoint saves {"level":1,"pieces":["Moon Dew Vial"]}.
- L1: the timed gate (25s) opens the encounter ("LIFT SILVER LANTERN"); unlock completes to level 2 with pieces in order and the checkpoint updated.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 35 — pause edges at story transitions (Dec 4)
Track (2): probed pause/resume at the two story transition states (probe: godot/tools/w26_pause_unlock_probe.gd, data: docs/w26-pause-unlock-edges.json).

**Verified working:**
- Encounter state (pending_advance): pause is a no-op - the choice action and beat text stay intact.
- Mid-unlock pause: the unlock clock freezes while paused; RESUME + frozen message show correctly.
- Resume: message cleared, PAUSE restored, unlock completes (piece awarded, level advances).

**Noted, not changed (not a clear defect):** resuming any paused run clears message.text, so a level-hint banner interrupted by a pause does not return. Pre-existing behavior; borderline UX nit. Not added to the Dec 9 list (too minor); noted here for the record.

No code changes this step; verification only. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 36 — discard-run confirm flow (Dec 4)
Track (2): probed the two-press discard flow for both destinations (probe: godot/tools/w26_discard_probe.gd, data: docs/w26-discard-flow.json).

**Verified working:** discard requests while unpaused are ignored; first press arms the confirm (KEEP RUN + reworded button, run untouched); KEEP RUN unpauses and resets the arm; switching destinations re-arms instead of executing; restart confirm restarts clean and banks the attempt; menu confirm exits to the menu beat with the record banked.

The mid-run best banking observed here is the already-flagged Dec 9 item 6 (Vic's decision); mechanics are as coded.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 37 — story reunion finale via real star catches (Dec 4)
Track (2): probed the L5 finale end to end with real star entities (probe: godot/tools/w26_reunion_probe.gd, data: docs/w26-reunion-finale.json).

**Verified working:** guardian kill shot starts the star storm; steering under real falling stars catches them (8 catches, +10 each through the normal score path); the storm's end runs finish_story - run stops, "The Mooncake of Reunion" beat shows with the NEW JOURNEY action, level and pieces reset, checkpoint saved clean; NEW JOURNEY starts a fresh story run.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 38 — chain / magnet / shield powerup flow (Dec 4)
Track (2): probed the powerup systems on easy mode (probe: godot/tools/w26_powerup_probe.gd, data: docs/w26-powerup-flow.json).

**Verified working:** 3 pickups inside the 4s chain window award the +25 bonus and ~3s magnet; magnet collects an orb a full lane off (2.2m) that is missed without it; the chain restarts after the window (no bonus); the shield pickup spawns on its 12s cycle; a held shield absorbs a hit ("SHIELD SAVED YOU", run continues); an unshielded hit ends the run with the beat shown.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 39 — stats export (Dec 4)
Track (2): probed JSON and CSV stats exports (probe: godot/tools/w26_export_probe.gd, data: docs/w26-stats-export.json).

**Verified working:** JSON export parses and carries records, history, totals and format_version; CSV export writes one row per history entry with correct RFC4180 escaping (quotes doubled, comma/newline fields wrapped); story rows carry level + outcome, endless rows leave those cells empty.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 40 — guardian attack patterns (Dec 4)
Track (2): probed the story L5 attack mechanics through real entities (probe: godot/tools/w26_boss_attacks_probe.gd, data: docs/w26-boss-attacks.json).

**Verified working:** the aimed bolt warns on the player's lane and launches into it after 1.0s (grounded player in the lane is hit); the eclipse ring telegraphs ("READY TO JUMP") on its scheduled window, launches full-width after 1.2s, hits a grounded player in any lane, and an airborne player clears it for the +20 bonus.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 41 — story checkpoint retry flow (Dec 4)
Track (2): probed story death and retry paths (probe: godot/tools/w26_checkpoint_retry_probe.gd, data: docs/w26-checkpoint-retry.json).

**Verified working:** last-heart death shows the silver-bell beat with RETRY CHECKPOINT and preserves level/pieces; retry restarts the same level with pieces intact and hearts at 3; NEW JOURNEY after death resets to level 0 with a clean checkpoint; the L4 shadow catch shows its own bell variant and retry restores level 4 with all pieces and a fresh shadow gap.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 42 — mid-run NEW BEST flash (Dec 4)
Track (2): probed the W20 one-flash rule (probe: godot/tools/w26_newbest_probe.gd, data: docs/w26-newbest-flash.json).

**Verified working:** the run-start best is captured correctly; scores below it never flash; crossing it flashes "NEW BEST!" exactly once per run; the flag rearms on the next run; with no prior best it never flashes (the finding-E behavior already on Vic's Dec 9 list as item 5).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 43 — input edges (Dec 4)
Track (2): probed input handling edges via the real input_action path (probe: godot/tools/w26_input_probe.gd, data: docs/w26-input-edges.json).

**Verified working:** lane clamps at both edges and rapid alternating inputs stay in range; the 0.12s jump buffer refires a late-air press on landing and correctly expires an early one; sliding ducks a beam while the same beam hits not sliding; slide is a no-op airborne and in endless modes (beams only exist in story/mission/chase).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 44 — settings toggles apply live (Dec 4)
Track (2): probed every settings toggle through apply_options (probe: godot/tools/w26_toggles_probe.gd, data: docs/w26-settings-toggles.json).

**Verified working:** large (control sizes), compact (HUD font), contrast (HUD color), guides (lane guide visibility), stars (sky visibility), motion (animator freeze/resume), shape (runner mesh swap), light (world re-apply + sky stars hidden). Each applies immediately and reverts cleanly.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 45 — touch input handling (Dec 5)
Track (2): probed touch input with synthesized touch/drag events through the real _input path (probe: godot/tools/w26_swipe_probe.gd, data: docs/w26-swipe-input.json).

**Verified working:** taps jump only inside the play zone; horizontal drags move one lane per threshold crossing with re-anchor (both 45 and 65 settings respected); diagonal drags with dominant vertical slide instead of changing lanes; swipe up jumps, swipe down slides; a canceled touch suppresses the ghost tap on release.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 46 — keyboard mapping + focus handling (Dec 5)
Track (2): probed keyboard input and focus behavior (probe: godot/tools/w26_keyboard_probe.gd, data: docs/w26-keyboard-focus.json).

**Verified working:** arrows/WASD steer, jump and slide; key-repeat echoes ignored; M toggles sound, P pauses; application focus loss auto-pauses a run; a real popup swallows gameplay keys and ESC closes it (through popup_frame and its tree_exiting cleanup).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 47 — layout reflow (Dec 5)
Track (2): probed adapt_layout across viewport sizes (probe: godot/tools/w26_layout_probe.gd, data: docs/w26-layout-reflow.json).

**Verified working:** the compact breakpoint (650px height) switches panel/message/progress positions and font sizes exactly; left/right hand options pin the touch controls to the correct edge per formula; controls width clamps to viewport-16 on narrow screens; guardian combat with buttons off narrows to the 96px fire pad. All values verified against the live viewport size (the project's 390x844 portrait viewport with expand stretch sets the 390px floor - environment math, not a game issue).

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## Step 48 — story L3 sea exit (Dec 5)
Track (2): probed the playable sea exit (probe: godot/tools/w26_sea_exit_probe.gd, data: docs/w26-sea-exit.json).

**Verified working:** the L3 timed gate opens the turtle encounter; during the sea-exit unlock, lane movement and jumping stay live (the authored crossing); the L2 cinematic unlock blocks input as designed; the crossing completes with Tide Pearl awarded and level advancing.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 49 — stats panel (open_stats) rendering and refresh (Dec 5)
Track (2): probed the stats popup end to end (probe: godot/tools/w26_stats_panel_probe.gd, data: docs/w26-stats-panel.json).

**Verified working:** popup opens with input blocker and "THIS BROWSER STATS" heading; totals line uses totals_scope plus recorded attempts/distance/treats/seconds; records list covers all seven modes (story counts level attempts); JSON/CSV export buttons present; mode filter (8 items incl. all-modes header) isolates story rows; order "Top score" sorts descending; limit toggle raises shown runs from 5 to up to 20; empty mode filter and empty history both show "No saved runs yet."; shown_average math correct; viewport resize repositions the popup inside the visible rect; ESC frees the popup and its input blocker.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 50 — hit-stop and screen-shake feel mechanics (Dec 5)
Track (2)/(3): probed the W16 feel mechanics (probe: godot/tools/w26_feel_probe.gd, data: docs/w26-feel-mechanics.json).

**Verified working:** feel_allowed true by default, false under reduced-motion and under light quality; hit_stop drops Engine.time_scale to 0.05, ignores re-entry while active, and restores 1.0 on its real-time timer; hurt with a shield sets shake 0.5 and fires hit-stop; update_feel clears shake and snaps the camera back to base when feel is disallowed, decays shake at 1.8/s and returns the camera to base when exhausted; hit_stop is blocked while paused and while not running; hurt under reduced motion adds no shake.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 51 — story intro/outro line timing (Dec 5)
Track (2): probed story line display timing and status priority (probe: godot/tools/w26_story_lines_probe.gd, data: docs/w26-story-lines.json).

**Verified working:** story start sets the level intro line with a 6.0s timer shown in the status strip, decaying per frame and clearing on expiry; pause freezes both timer and strip, unpause resumes; begin_unlock swaps in the level outro line for the 5.0s bridge crossing (progress label counts the crossing), after which the next level starts with its own intro; status priority is guardian feedback (story L5 / mission phase 2 only) > pickup > shield > magnet > chain > story line; non-story modes show no story line.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 52 — sound and music gating (Dec 5)
Track (2): probed sound()/music gating under options.sound (probe: godot/tools/w26_sound_probe.gd, data: docs/w26-sound-gating.json).

**Verified working:** sound() is a no-op with sound off and creates a playing one-shot when on; stop_audio clears one-shots and music; start_level starts music only with sound on; toggle_sound off stops music, on resumes only while running and unpaused (paused toggle-on stays silent); apply_music picks the per-level story track (L1 dunes, L2 grove verified) and the base loop for non-story, without reloading the same stream; all referenced sfx and music files exist in assets.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 53 — banner_time expiry edges (Dec 5)
Track (2): probed banner expiry edges, including the step-26 same-frame regression (probe: godot/tools/w26_banner_edge_probe.gd, data: docs/w26-banner-edges.json).

**Verified working:** start banner runs 7.0s with the mode hint and clears on expiry; banners-off clears after 0.1s; pause freezes the timer and message; a gold-unlock message landing on a near-expiry frame survives with the banner re-armed to 3.0s and clears later; a daily-finish completion beat landing on a near-expiry frame survives (RUN COMPLETE shown); the banner timer freezes during the bridge-crossing unlock.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 54 — guardian feedback timing in the L5 fight (Dec 5)
Track (2): probed guardian_feedback in the story guardian fight (probe: godot/tools/w26_gfeedback_probe.gd, data: docs/w26-guardian-feedback.json).

**Verified working:** start_level clears feedback; a shot through a real open-shield window lands ("HIT! Guardian 2 / 3", 0.9s), shows in the status strip and clears the banner zone at L5, then expires back to the story line; off-lane, closed-shield and two-hits-landed shots each give their coded feedback without boss damage; a telegraph-style feedback clears the message line; the final hit starts the finale with feedback cleared; restart resets feedback.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 55 — checkpoint retry starvation edges (Dec 5)
Track (2): probed story checkpoint retry edges (probe: godot/tools/w26_retry_edge_probe.gd, data: docs/w26-retry-edges.json).

**Verified working:** three hits show the "RETRY CHECKPOINT" beat with level and pieces preserved; hurt is ignored while the beat is up; every retry restores the full 3 hearts with no decay across repeated failures and resumes running; losing all hearts during a bridge-crossing unlock resets the unlock flag and offers the retry beat. No starvation path found.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 56 — FIRE mechanic edges (Dec 5)
Track (2): probed the gesture-only FIRE fallback (probe: godot/tools/w26_fire_probe.gd, data: docs/w26-fire-edges.json).

**Verified working:** FIRE is ignored outside guardian combat; at story L5 and mission phase 2 it spawns a shot with a 0.3s cooldown that blocks immediate refire, decays and re-arms; FIRE is blocked while paused and while not running; the FIRE touch button is visible only in guardian combat and stays visible when movement buttons are off; fire_time resets on restart.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 57 — star storm finale catch counting (Dec 6)
Track (2): probed the post-Guardian star storm (probe: godot/tools/w26_starstorm_probe.gd, data: docs/w26-star-storm.json).

**Verified working:** the finale starts clean with stars spawning during the 5s storm; an aligned catch scores +10, increments the starlight count and shows "+10 STARLIGHT"; a missed star is removed at the ground with no heart cost; after 5s the storm ends into the reunion beat with NEW JOURNEY regardless of catch count.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 58 — L0 dew counter cap (Dec 6)
Track (2): probed the dew counter (probe: godot/tools/w26_dew_probe.gd, data: docs/w26-dew-counter.json).

**Verified working:** dew increments per orb with the progress line reading "DEW x / 6"; the completion beat fires at 6; dew_prompt stays off by default and fires once when the flag is enabled.

**Found (cosmetic, recorded as Dec 9 item 13, no code change):** two dew orbs landing in the same frame push the HUD to "Dew 7" for one frame while the progress line caps at "6 / 6". One-frame flash; wording decision is Vic's.

No code changes this step; verification only. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 59 — eclipse ring jump window (Dec 6)
Track (2): probed the eclipse ring state machine and in-game judgment (probe: godot/tools/w26_eclipse_probe.gd, data: docs/w26-eclipse-ring.json).

**Verified working:** no rings before window 2; window 2 telegraphs then launches after exactly 1.2s; an opened shield window cancels a pending telegraph and consumes the window (no surprise launch into the firing window); rings repeat every 3 windows; invalid input rejected; a grounded judgment costs a heart, an airborne clear scores +20 RING CLEAR and is judged once.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 60 — comet bridge warn/collapse thresholds (Dec 6)
Track (2): probed the Shadow Comet collapsing bridge (probe: godot/tools/w26_comet_probe.gd, data: docs/w26-comet-bridge.json).

**Verified working:** the authored bridge builds its Deck/Span structure; warn fires once at the speed-scaled threshold (~1.17s out at L4 speed 16) without collapsing; collapse fires at its threshold (~0.52s out); a grounded runner on the collapsed bridge loses a heart in any lane, an airborne runner is safe, and contact with the still-whole bridge is harmless.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 61 — chain bonus window expiry (Dec 6)
Track (2): probed the chain window edges (probe: godot/tools/w26_chain_probe.gd, data: docs/w26-chain-expiry.json).

**Verified working:** chain builds per orb with the 4s window refreshed each pickup; a lapsed window resets the chain and clears the status; the third orb pays +25, resets the chain and grants 3s magnet; an already-active magnet is left alone (no stack, no overwrite to the shorter 3s); story mode orbs give dew with no chain.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 62 — near-miss scoring edges (Dec 6)
Track (2): probed risk_bonus near-miss scoring (probe: godot/tools/w26_nearmiss_probe.gd, data: docs/w26-near-miss.json).

**Verified working:** a late dodge past a tall hazard (lateral gap inside [1.0,1.8)) pays +15 with "+15 NEAR MISS" feedback exactly once per hazard; a completed dodge pays nothing; an active guard or being airborne blocks payment; story mode is excluded. With 2.2 lane spacing the window only catches incomplete dodges, matching the name.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 63 — magnet pickup window (Dec 6)
Track (2): probed the magnet window edges (probe: godot/tools/w26_magnet_probe.gd, data: docs/w26-magnet-radius.json).

**Verified working:** without magnet an orb at lateral 1.5 passes uncollected; with magnet it is collected (window x 3.4 / z 2.2); dx 3.3 collects, dx 3.5 misses; the widening applies to orbs only - a tall hazard at dx 1.5 with magnet is neither collected nor pulled (it pays the usual near-miss instead); after expiry the window shrinks back and dx 1.5 misses again.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 64 — mission phase progression (Dec 6)
Track (2): probed mission phase transitions (probe: godot/tools/w26_mission_phases_probe.gd, data: docs/w26-mission-phases.json).

**Verified working:** phase 0 counts orb cores (5 orbs = 5 cores, HUD "Mochi x / 6"); the sixth core advances to phase 1 on the next frame (transition check runs before entity processing, same pattern as story completion) with the survival timer reset; phase 1 accumulates time and at 18s creates the guardian, switches the world and adds the Guardian line to the HUD.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 65 — shield pickup respawn timer (Dec 6)
Track (2): probed the shield respawn timer (probe: godot/tools/w26_shield_timer_probe.gd, data: docs/w26-shield-timer.json).

**Verified working:** the first shield pickup spawns at 12s in normal mode with the timer re-armed to 18s; collecting it grants the shield with "SHIELD READY" status; a second pickup arrives 18s later; story and chase modes spawn no shield pickups.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 66 — swept-contact tunneling fallback (Dec 6)
Track (2): probed the skipped-contact fallback under simulated lag spikes (probe: godot/tools/w26_swept_probe.gd, data: docs/w26-swept-contact.json).

**Verified working:** the band detector fires only on a full one-frame crossing in the forward direction; unit rules give grounded contact, airborne jump-clear and magnet-aware orb radius; in-game at a 100ms frame and capped speed (3.8 units/frame, wider than the 2.2 contact band) an orb is still collected, a grounded low hazard ends the hard-mode run, and an airborne pass scores the +20 jump clear. Tunneling cannot occur at 60fps given the speed caps; the fallback covers lag spikes.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 67 — guardian aim telegraph accuracy (Dec 6)
Track (2): probed the Guardian aimed-bolt telegraph in story L5 (probe: godot/tools/w26_aim_probe.gd, data: docs/w26-aim-telegraph.json).

**Verified working:** unit - warn fires on the first closed step with the player's current lane, lane locks at warn time, launch after the 1.0s warning, one warn/launch per window, an opened shield consumes the window (no stale re-arm, open mid-warning cancels the launch), invalid inputs rejected. In-game - warning at window start, bolt spawns as a low hazard in exactly the warned lane, a grounded player in that lane loses a heart, moving lanes after the warning dodges (bolt stays locked), and ring windows suppress the aim and telegraph a ring instead. Measured telegraph lead: 2.4s from warning to bolt arrival (1.0s warning + 1.4s travel); dodging is a legal counter, as designed. Measurement only, no tuning change.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 68 — daily_date timezone and rollover edges (Dec 7)
Track (2): probed the daily ritual's date handling (probe: godot/tools/w26_daily_date_probe.gd, data: docs/w26-daily-date.json).

**Verified working:** daily_date() is the local device date; the daily seed is deterministic (hash of the date string) and differs across dates; two same-day runs spawn identical waves; the HUD shows "DAILY MM-DD - x / 300m"; crossing 300m finishes the run and stamps stats["daily_last_date"] with today's date. Edge notes: rollover is local midnight by design, and a run crossing midnight plays the old date's course but is stamped and labeled with the new date (cosmetic - the stamp is never read, already Dec 9 draft item 6). No new decision items.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 69 — speed ramp caps per mode (Dec 7)
Track (2): probed start speeds, ramp rates and caps (probe: godot/tools/w26_speed_caps_probe.gd, data: docs/w26-speed-caps.json).

**Verified working:** start speeds (easy 10, normal/daily/chase/mission 14, hard 19, story 12 except L4 16); ramp applies only to easy/normal/hard at 0.2/0.35/0.42 per second and holds at caps 23/32/38 with no overshoot (time to cap ~65s/51s/45s); daily, chase, mission and story do not ramp. Values measured, not judged - tuning is Vic's call.

No code changes this step; verification only. No defects found. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 70 — opening and reunion card arrange at viewport sizes (Dec 7)
Track (2): probed both cards' arrange at 390x844, 320x568, 844x390 and 1280x800 (probe: godot/tools/w26_card_arrange_probe.gd, capture: godot/tools/w26_reunion_capture.gd, data: docs/w26-card-arrange.json).

**Verified working:** opening card stays inside the logical viewport at all four sizes, the festival ribbon switches to its narrow variant under 500px card width, and in landscape the message and panel move right of the card while portrait stacks message, card, panel without overlap. Reunion card title/picture/words/actions stay inside and keep their stacking (portrait) or side-by-side (landscape) order; a rendered 390x844 capture was visually inspected - no overlap. Measured notes: logical viewport differs from physical under the canvas_items/expand stretch (320x568 -> 475x844, 844x390 -> 1082x500, so the compact breakpoint does fire in landscape), and an autowrap Label reads back a phantom rect height after size assignment (engine quirk, visually harmless, verified in the render). No defects, no new decision items.

No code changes this step; verification only. Regression not re-run (no game code touched since 2e3e04d, 103/103).
## Step 71 — legacy web import code-read audit (Dec 8)
Track (2): audited the legacy web save import paths by code read (data: docs/w26-legacy-import-audit.json). These paths are web-gated (OS.has_feature("web")), so the desktop sandbox cannot exercise them live - this step is a code audit, not a runtime probe.

**Verified sound:** all four import paths are web-only and one-shot (marker files, and totals_loaded which load_stats sets first); none can clobber engine-owned data (stats-backup check, had_engine_options check, journey existence check, totals order); every JS eval is try/catch wrapped; all imported numbers are typed, bounded and maxi-merged so values never drop; history import is capped at 20 validated rows and only fills an empty history; journey import requires the exact first-N piece names; options mapping is whitelisted on keys and values with gold forced off unless unlocked. One note, no action: legacy_date passes any string containing "T" through as a completed_at date, which is display-only. No defects found.

No code changes this step; verification only. Regression not re-run (no game code touched since 2e3e04d, 103/103).

## W26 step 72: shadow_gap catch-up math probe (chase / story L4)
Probe `godot/tools/w26_shadow_gap_probe.gd` (8 checks, all pass), data `docs/w26-shadow-gap.json`.
- Mechanics verified live: gap starts 20, decays 1.1/s in chase and story L4, catch at <= 2.5, orb +1.4 (cap 28), hazard hit -4.5. Orbs always spawn in the safe lane, 2 per 1.7s wave = max +1.65/s vs -1.1/s decay.
- A: no-input chase catches at 11.5s; pure no-hit decay floor is 15.9s, hits only accelerate.
- B: orb-bot 120s chase: 0 catches, 0 hits, 136 orbs, gap pinned at 27-28 cap. Perfect play is sustainable indefinitely.
- C: story L4 catches trigger RETRY CHECKPOINT; retry restarts the level and resets the gap to exactly 20.
- D: recovery sweep - forced gap 3.0/3.5/4.0/5.0 with an orb 5-7m out all recover (min 2.56); the catch is only sealed when no orb is within ~(gap-2.5)/1.1 s of flight. Recovery to 10m takes ~11-13s of steady orb play.
- Tuning notes recorded in the JSON (recovery slack at low gap, bridge jump edge timing): hard-only cases, no code change (tuning is Vic's taste).
- Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 73: discard-prompt flow edges
Probe `godot/tools/w26_discard_flow_probe.gd` (19 checks, all pass), data `docs/w26-discard-flow.json`.
- Two-step confirm verified: arm relabels (KEEP RUN / DISCARD & RESTART? / DISCARD & MENU?), confirm executes; KEEP RUN resumes with run state intact and prompt reset.
- Confirmed restart: running, unpaused, clock reset, exactly one 'discarded for restart' story attempt. Confirmed menu: mode select back, exactly one 'discarded' attempt.
- Cross-arm (restart then menu) re-arms instead of executing; unpaused requests are ignored; zero-elapsed discards record nothing.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 74: story checkpoint save/restore
Probe `godot/tools/w26_checkpoint_probe.gd` (12 checks, all pass), data `docs/w26-checkpoint.json`.
- Round-trip: save at level 3 with 3 pieces restores exact level and ordered pieces in a fresh instance; level 5 boundary restores.
- Strict validation: corrupt JSON, size/level mismatch, wrong piece names, out-of-range level all ignored with defaults kept, no crash.
- Level-complete flow appends the piece, advances the level and saves the checkpoint atomically; NEW JOURNEY resets and saves the reset.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 75: options round-trip, validation and apply effects
Probe `godot/tools/w26_options_probe.gd` (23 checks, all pass), data `docs/w26-options.json`.
- Round-trip: all changed options (hand/color/shape/swipe/bools/last_mode/gold_unlocked) persist across a fresh instance; sound stays off on load by design.
- Validation: invalid whitelisted values and non-bool bools rejected with defaults kept; legacy motion migrates motion_system=false; swipe whitelist 30/45/65 enforced.
- apply_options effects verified live: large controls, compact hud font, contrast color, guides visibility, shape sphere mesh swap, and restore.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 76: star storm spawn bounds
Probe `godot/tools/w26_star_storm_probe.gd` (14 checks, all pass), data `docs/w26-star-storm.json`.
- Storm lasts ~5s with exactly 14 spawns (5.0s / 0.35s); every star spawns within lane+-0.8 at y=9, z=-25.
- Invalid dt (negative, infinite) rejected without aging; reset zeroes clocks.
- Steering bot caught 8 stars, each +10; the storm never hurts (non-lethal by design); mission finale ends the run; leftover falling stars are freed on the next start_level.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 77: mission phase transitions
Probe `godot/tools/w26_mission_probe.gd` (9 checks, all pass), data `docs/w26-mission-phases.json`.
- Phase 0 -> 1 at exactly 6 cores via real orb pickups (steering bot, 9.3s); mission_time resets at the transition.
- Cores stay frozen at 6 through phase 1; phase 1 -> 2 after the 18s timed phase; hearts carry across all phases; guardian combat active in phase 2.
- Discard-restart mid-phase-2 zeroes phase, cores and timer.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 78: eclipse ring timing
Probe `godot/tools/w26_eclipse_ring_probe.gd` (17 checks, all pass), data `docs/w26-eclipse-rings.json`.
- Unit: invalid inputs rejected; no rings before window 2; telegraph then launch at 1.2s, once per window; an opened window cancels and consumes; ring_every spacing 3 (default) and 2 (intense variant) verified.
- Integration (story L5): telegraph fires in a ring window, launch spawns the full-width ring, a timed jump clears it, a grounded runner is caught.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 79: chain/magnet window interplay
Probe `godot/tools/w26_chain_magnet_probe.gd` (14 checks, all pass), data `docs/w26-chain-magnet.json`.
- Chain of 3 orbs inside 4s pays +25 and starts the 3s magnet; chain resets on payout and on 4s idle expiry.
- Magnet never refreshes while active (chain during an active magnet pays but leaves the remaining time); magnet widens orb pickup radius from 1.0 to 3.4 (verified at dx 2.0 both ways).
- Chain runs in easy/normal/hard/chase only (story verified negative); score breakdown reports the chain line.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 80: near-miss scoring window
Probe `godot/tools/w26_near_miss_probe.gd` (7 checks, all pass), data `docs/w26-near-miss.json`.
- Same-lane tall hazard hits; full lane dodge (dx 2.2) pays nothing; graze inside dx [1.0,1.8) pays +15 once while grounded; dx 1.8 excluded, dx 0.9 is a hit; airborne graze unpaid; story mode has no near-miss scoring.
- Probe lesson: hold-x probes must account for the in-frame lane lerp (post-lerp position is what collision/scoring checks see).
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 81: shield pickup respawn timing
Probe `godot/tools/w26_shield_probe.gd` (11 checks, all pass), data `docs/w26-shield-respawn.json`.
- First shield spawns exactly 12.0s into a run, respawn every 18.0s (easy/normal/hard only; chase and story verified negative).
- Pickup grants shield; shield absorbs exactly one hit (guard 0.8, 'SHIELD SAVED YOU'); the next hit lands and ends the run in endless modes.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 82: guardian bolt dodge window
Probe `godot/tools/w26_bolt_dodge_probe.gd` (6 checks, all pass), data `docs/w26-bolt-dodge.json`.
- 8-trial sweep on story L5: lane moves 0.0-2.2s after the warning all dodge the bolt; 2.4s is too late. Warn-to-hit ~2.5s, so ~2.2s of legal dodge time - comfortable; the lane lock at warn is honest.
- Tuning datum only, no code change. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 83: fire/shot cooldown and bolt travel
Probe `godot/tools/w26_fire_probe.gd` (14 checks, all pass), data `docs/w26-fire-shots.json`.
- FIRE gated to guardian combat; 0.3s cooldown (outlasts 0.26s travel to the z=-18 judgment line at 65 m/s).
- Aligned open-shield shot hits ('HIT! Guardian 2 / 3'); closed shield blocks; misaligned open shot misses; the two-hit-per-window cap holds with its own feedback.
- Probe lesson: boss-fight probes hold boss_clock (last_open is derived) and boss/player x across the trial.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 84: banner timing edges
Probe `godot/tools/w26_banner_probe.gd` (10 checks, all pass), data `docs/w26-banner-timing.json`.
- Start banner holds 7s then clears; options.banners=false collapses it to 0.1s.
- Step-26 regression verified live: the gold-unlock banner fired the same frame the old banner expires survives.
- Banner clock freezes while paused (resume clears the message area by design, clock resumes from the frozen value); message held during the unlock sequence.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 85 - HUD and progress label text edges across modes
Probe `godot/tools/w26_hud_probe.gd` (15 checks, all pass), data `docs/w26-hud.json`.
- Story L0 dew overshoot reproduced exactly as drafted in the Dec 9 notes (item 10): HUD shows raw `Dew 8`, progress caps `DEW 6 / 6`. Cosmetic only, documented, no change.
- Chase appends `Shadow 20.0m` and uses the compact font 14 on the extra metric; story L2 progress reads `PATH TO CINNAMON BLOSSOM: 50%` at half of its 26s scale.
- Daily line carries date and goal; endless flips from `EARN GOLD: x / 250m + y / 10 TREATS` to `GOAL COMPLETE` at run_goal; L3 sea exit shows `TIDE PEARL FOUND - CROSSING 50%`.
- Status priority verified on L5: guardian feedback > pickup > SHIELD READY > MAGNET > chain.
- Mission phase 2 HUD shows `MISSION  3 / 3` plus the Guardian counter.
- Probe lesson: booting story L5 without five pieces trips the game's own `assert(pieces.size() == 5)` in start_level (main.gd:717) - the invariant guard working as intended; real play only reaches L5 with all five pieces. Probe seeds pieces to match the level.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 86 - Stats panel totals consistency
Probe `godot/tools/w26_stats_probe.gd` (24 checks, all pass), data `docs/w26-stats-totals.json`.
- Attempt recording is idempotent per run (campaign_run_recorded guard): finish and game-over paths cannot double-count.
- Mode records keep per-metric maxima while totals accumulate every attempt; history caps at 20 rows, newest first, with totals still counting attempts beyond the cap.
- Story attempts record outcome and 1-based level per history row.
- apply_stats_data validation: negative and >=1e14 values clamp to 0, malformed dicts rejected without clearing state, missing totals key resets scope; save/load round-trips records (all 7 modes), history and totals exactly; legacy import maps orbs to treats and sets the legacy scope.
- Probe lessons: user://stats.json persists across headless probe runs (reset in-memory stats after boot); apply_stats_data fills all 7 modes so round-trip checks compare per-mode.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 87 - Story intro/outro line timing and labels
Probe `godot/tools/w26_storyline_probe.gd` (16 checks, all pass), data `docs/w26-storyline.json`.
- Intro lines wired per level with a 6.0s window at start_level; non-story modes carry no line.
- The clock decays only with run time and freezes while paused, matching the banner timing model verified in step 84.
- Expiry at 6.0s returns the status line to empty; outro line (5.0s) is set by begin_unlock per level.
- Status priority interplay: an active chain overrides the intro, which returns when the chain clears inside the window.
- Both line tables cover all six levels; L5 intro verified.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 88 - Game-over / victory flow edges
Probe `godot/tools/w26_flow_probe.gd` (23 checks, all pass), data `docs/w26-flow-edges.json`.
- hurt() guards verified: no-op when not running, paused, or inside the guard window; shield absorb consumes the shield with a 0.8s guard and the SHIELD SAVED YOU status.
- Endless modes end on the first hit with the RUN COMPLETE beat and exactly one recorded attempt; story keeps pieces on the checkpoint-retry beat and records the 'checkpoint retry' outcome; chase takes 4.5m of shadow gap per hit.
- Level-end beat raises pending_advance with the per-level choice label and the action button routes through begin_unlock.
- NEW BEST appears only when a stored best existed and was beaten; the in-run flash fires once and never on a first run; MISSION COMPLETE requires boss_hp <= 0.
- Probe lessons: options.light keeps feel timers out of flow probes; sequential-hit scenarios clear guard between hits, mirroring the invulnerability window.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 89 - Unlock sequence timing + daily goal/seed
Probe `godot/tools/w26_unlock_probe.gd` (17 checks, all pass), data `docs/w26-unlock-daily.json`.
- update_unlock is gated by unlock && running && !paused; the 5s crossing shows BRIDGE CROSSING % on bridge levels and TIDE PEARL FOUND - CROSSING % on the L3 sea exit, with update_unlock called exactly once per frame on both paths (early-return vs playable sea exit).
- The L0 launch-pad hop fires once at the 1.4s crossing mark (velocity peak just under 13 before decay).
- Level completion at 5s: piece appended, 'level complete' attempt recorded, checkpoint saved, next level starts fresh; the L4 crossing lands on the guardian level with all five pieces.
- Daily: rng seeded from the date hash (stable within a day); the 300m goal stamps daily_last_date, shows 'Daily ritual cleared' and ends the run.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 90 - export_stats JSON/CSV content and csv_cell escaping
Probe `godot/tools/w26_export_probe.gd` (14 checks, all pass), data `docs/w26-export-stats.json`.
- JSON export writes the full state snapshot (title, format_version 2, records, newest-first history with story level, totals, scope label) that parses back exactly.
- CSV export emits the documented header plus one row per history entry; story rows carry level and outcome, endless rows leave those cells empty.
- csv_cell escaping verified for comma, double-quote (doubled) and newline values; plain values stay unquoted.
- Checkpoint/discard flows intentionally skipped (covered by steps 28, 36, 55, 73, 74); this step fills the export gap.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 91 - score_breakdown consistency
Probe `godot/tools/w26_breakdown_probe.gd` (7 checks, all pass), data `docs/w26-score-breakdown.json`.
- Pure travel, live orb +50, full-component formatting, zero-clamp when tracked parts exceed the score, and start_level bonus resets all verified.
- Measured note for Vic's list: finale starlight +10 (story L5 star pickups) has no tracked field, so it lands inside the 'distance' figure of the end-of-run breakdown. Cosmetic label observation only; text is Vic's call, no change made.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 92 - Magnet pickup radius interplay
Probe `godot/tools/w26_magnet_radius_probe.gd` (6 checks, all pass), data `docs/w26-magnet-radius.json`.
- Normal orb reach 1.0m widens to 3.4m (x) while magnet is active; 1.5m off-lane collects only with magnet, 3.6m is missed even with magnet.
- The widened radius applies to orbs only: a shield pickup 1.5m off-lane is not magnet-pulled.
- Reach returns to normal after magnet expiry; same-lane control pickup collects in every state.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 93 - reduced_motion / feel gating
Probe `godot/tools/w26_motion_probe.gd` (10 checks, all pass), data `docs/w26-motion-gating.json`.
- reduced_motion() reads options.motion; feel_allowed() needs both light off and motion off; the two switches are independent.
- Orb spin is visual-only and gated (spins full motion, frozen reduced); apply_options freezes the animator (speed_scale 0) under reduced motion and restores 1 otherwise.
- apply_system_motion is a no-op off the web build.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 94 - Gold unlock flow
Probe `godot/tools/w26_gold_probe.gd` (9 checks, all pass), data `docs/w26-gold-unlock.json`.
- Gold unlocks exactly when an endless-mode run (easy/normal/hard/chase) crosses 250m with 10 treats: run_goal, gold_unlocked, options.gold, GOLD ACCENTS message and a 3.0s banner, firing once per run.
- Both thresholds are required (9 treats or short distance do not unlock); story, daily and mission are excluded; chase included.
- Probe lesson: the banner decays in the arming frame, so assert a range under 3.0.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since 2e3e04d (103/103), no regression re-run.

## Step 95 - Pause/resume edges beyond clocks + reduced-motion animator fix
Probe `godot/tools/w26_pause_probe.gd` (15 checks, all pass post-fix), data `docs/w26-pause-edges.json`.
- DEFECT FOUND AND FIXED (1 line): resuming from pause set animator.speed_scale = 1.0 unconditionally, un-freezing animations for reduced-motion players until the next apply_options. toggle_pause now sets 0.0 if paused or reduced_motion() else 1.0, matching apply_options. Probe S6 failed pre-fix, passes post-fix.
- Pause state verified: frozen run, panel/dimmer, hidden labels/controls, PAUSED copy, RESUME RUN / RESTART RUN buttons, button relabel; resume restores all; guard holds once the run has ended; elapsed frozen, discard prompt cleared; action button resumes; moons follow the stars option.
- Full regression re-run (game code changed): 103/103 suites pass.

## Step 96 - Swipe/tap input thresholds
Probe `godot/tools/w26_swipe_probe.gd` (15 checks, all pass), data `docs/w26-swipe-tap.json`.
- Tap jumps only with options.tap and inside the y band; swipe threshold honored at all three presets (30/45/65); dominant-axis rule between horizontal lane moves and fixed 55px vertical gestures.
- Chained swipes re-anchor the origin; lane clamps at the edge; input gated by pause and run end; swipe down slides only in story/mission/chase.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 97 - Jump buffer, jump arc, slide timing
Probe `godot/tools/w26_jump_probe.gd` (8 checks, all pass), data `docs/w26-jump-slide.json`.
- The 0.12s jump buffer fires on the landing frame when tapped inside the window and expires correctly otherwise.
- Jump arcs measured: gravity 26 apex ~1.34m / 0.60s airtime; story L1 gravity 19 apex ~1.91m / 0.85s (semi-implicit Euler, below the continuous ideal - recorded as the measured baseline).
- Slide ducks under beams while grounded, beams cost a heart standing, and slide input is ignored airborne.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 98 - Guardian shot targeting
Probe `godot/tools/w26_shot_probe.gd` (11 checks, all pass), data `docs/w26-shot-targeting.json`.
- Aligned open-shield shots land with HIT! feedback; closed-shield, misaligned and window-capped shots each give their own guidance line; the killing blow starts the finale; mission guardian max hp 4 (story 3); the 0.3s fire cooldown blocks double-shots; boss_hits resets on each new window.
- Probe lessons: the window-open rising edge resets boss_hits (preset after it); mission boots have no boss until phase 2.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 99 - Finale star storm -> reunion completion path
Probe `godot/tools/w26_finale_probe.gd` (11 checks, all pass), data `docs/w26-finale-reunion.json`.
- begin_finale clears the field and arms a 5s non-lethal star storm; caught stars pay +10 and count; missed stars cost nothing.
- Storm end routes story to the reunion beat (NEW JOURNEY, journey reset, 'reunion' attempt recorded) and mission to the MISSION COMPLETE finish with its own message.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 100 - Shadow catch-up end path
Probe `godot/tools/w26_shadow_end_probe.gd` (10 checks, all pass), data `docs/w26-shadow-end.json`.
- At shadow_gap <= 2.5 the shadow catches up: story L4 shows the RETRY CHECKPOINT bell beat with a 'shadow checkpoint retry' attempt and pieces preserved; chase ends the run with its own finish message and a recorded attempt.
- Above the threshold the gap only decays 1.1/s; hearts do not shield; no decay outside chase/L4.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 101 - Speed ramp curve measurement
Probe `godot/tools/w26_speed_probe.gd` (7 checks, all pass), data `docs/w26-speed-ramp.json`.
- Measured curve (record-only datum for Vic's tuning list): easy 10 -> 23 at +0.2/s (cap 65s); normal 14 -> 32 at +0.35/s (cap ~51.4s); hard 19 -> 38 at +0.42/s (cap ~45.2s). Chase constant 14; story constant 12 (L4 16, L3 sea-exit crossing 7).
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 102 - Comet bridge warn/collapse flow
Probe `godot/tools/w26_bridge_probe.gd` (9 checks, all pass), data `docs/w26-comet-bridge.json`.
- Warn and collapse thresholds verified and speed-scaled (chase 14: warn -16.5 / collapse -7.4; hard 19: collapse -9.65), keeping the 1.1s warn and 0.45s reaction windows constant.
- Collapsed bridge catches a grounded runner full-width; airborne clears; bridges roll only in chase and story L4 pools.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.

## Step 103 - Guardian bolt lane lock
Probe `godot/tools/w26_bolt_lane_probe.gd` (11 checks, all pass), data `docs/w26-bolt-lane.json`.
- Warn fires once per closed window at the player's lane and locks it; later movement does not retarget (verified end-to-end: the bolt spawns on the locked lane after the player moves).
- Launch at 1.0s warning (0.7s under the default-off l5_intense knob, unit-verified); an opened shield consumes the window; new windows warn fresh; invalid inputs rejected.
- Behaves as coded, no defects. Machine-QA-only; no game code touched since step 95's fix (103/103), no regression re-run needed.
