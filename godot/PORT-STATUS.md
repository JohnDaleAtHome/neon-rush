# Godot rewrite work in progress

November 29 shadow-bolt source checkpoint replaces the Story Palace aimed hazard's placeholder low block with an original engine-authored shadow bolt (dark core, purple eclipse rim, amber eyes, ink wisps). Aimed timing, warning semantics, the JUMP cue, collisions, HP and Mission behavior are unchanged. New shadow-bolt suite plus the eight guardian/hazard suites pass; actual 390x844 and 1280x720 rendered frames inspected. No human-fun, device or deployment clearance. See SHADOW-BOLT-VALIDATION.md.

November 14 opening-art source checkpoint adds an original static Chinese-fantasy menu illustration, separate from gameplay. Candidate passes 74 isolated suites and Web export; actual four-size native/Web pixels and exact earned-profile startup backup strings checked. It does not fill unfinished Story hazards or natural late-campaign/human-fun/device gaps. No public deployment. See OPENING-ART-VALIDATION.md.

Latest November 13 runtime/test checkpoint `a6246dfacc83eb1b3f5bf46419c7bf01a6606de8` adds Story Palace lane-snapshot warning and a delayed aimed low hazard, replacing the old random Palace hazard while preserving pickup RNG and Mission behavior. The existing low body remains placeholder art, not finished shadow-bolt visuals. Candidate, fresh reconstruction and untouched committed archive pass asset recovery/import, all 73 isolated native suites and release export. Four-size controlled Web and native Full/Light pixels inspected; the open-window in-flight warning preserves the fire instruction. Ordinary earned Shadow checkpoint copy survives discard/reload exactly. No new natural late-campaign, human balance, device/performance, listening or deployment clearance. See GUARDIAN-AIM-VALIDATION.md. Earlier checkpoints below remain historical evidence.

Prior November 12 runtime/test checkpoint `7a1c4ca9cea45f97f66eb5b730b7606cb8841128` prevents canceled touches from becoming taps, including the Godot 4.7.2 Web template cancellation gap. An untouched archive passed documented asset restoration/import, all 70 isolated native suites in two bounded runs, exact-source listener tests and release export. Fresh ordinary cancellation/next-tap and earned Shadow checkpoint discard/reload pixels were inspected. Saves, assets and Story progression are unchanged. Single-main-scene scope; no physical-device, other-browser, full-natural-campaign or deployment clearance. See TOUCH-CANCEL-VALIDATION.md. Earlier checkpoints below remain historical evidence.

Prior November 11 runtime/test checkpoint adf4c3512dd21de57b335c7761c04d9031605a6d adds native-only verified save replacement. Pending writes must match exact UTF-8 readback before replacing the prior file; failures use the existing caution. Web virtual writes/backups, schemas and gameplay are unchanged. Untouched runtime archive restoration/import/all 69 isolated suites/separate Linux truncation regression/release export pass. Candidate ordinary earned Shadow/Bridge4 discard/reload and native caution pixels inspected. No fsync/crash-proof atomicity, Windows/concurrency, browser durability, physical-device or full-natural-campaign claim. No public deployment. See NATIVE-SAVE-VALIDATION.md; earlier checkpoints below remain historical evidence.

This is a native Godot 4 project, not a completed rewrite. This document describes development source, separately from the public hosted checkpoint. No Three.js code is included.

## Run
Run `python3 godot/fetch-assets.py` from the repository root, then open godot/project.godot in Godot 4.7.2, import resources and run. GDScript and Compatibility rendering. Export preset Web uses single-threaded WebAssembly/WebGL 2.

Command line:
```
godot --headless --path godot --editor --import
python3 godot/tools/run_tests.py --godot /path/to/godot --logs /tmp/neon-tests-1
mkdir -p build
godot --headless --path godot --export-release Web "$PWD/build/index.html"
```
Install matching web export templates first. Serve build over HTTP(S), not file://. Debug web exports expose read-only neonQA test state; release exports do not.

## Verified source checkpoint - November 10, 2026

The latest verified source checkpoint is `2d00c0c1522553b887dd1febc1306cad4a9d3394`. Opening hints and Story help now explicitly name the Silver Moon, Cinnamon Moon and Storm Moon while retaining level titles, saves and mechanics. A fresh archive completed documented bootstrap, clean import, all 68 isolated native suites and release Web export; its three changed source/test files match the candidate byte-for-byte. Controlled four-size Full/Light hint pixels and four-size Story help were inspected. A fresh ordinary release with a copy of the genuinely earned Bridge1 profile showed the Silver Moon hint and normal Settings/Help scrolling, with no page errors or QA hook. This is not later-level natural progression or device acceptance. See MOON-NAMES-VALIDATION.md.

The prior Meadow bee runtime checkpoint is `395ac3f7ff9cc87e03fecd1eb94863ca3db677b3`. An untouched prior archive plus the eight changed runtime/recovery/license/test files completed documented asset bootstrap, clean import, all 67 isolated native suites and release Web export. All eight files match the committed runtime byte-for-byte. Its production PCK has 206 paths and 7,735,368 resource bytes, including the unchanged complete Han-house notice, with no QA/test/fixture/oracle paths. Fresh ordinary 390x844 release start/pause pixels were inspected, with no page errors or debug QA hook. See MEADOW-BEE-VALIDATION.md.

The new ordinary Meadow follow-through earned six dew, claimed the vial, completed the launch-pad crossing and visibly entered Silver Dunes / Bridge 1 of 5 with only screenshot-derived pickup targeting and normal controls. No seeded or injected progress was used. A separate fresh browser process loaded a copy of that actually earned profile at the same origin; Begin and Pause visibly restored Silver Dunes / Bridge 1 at Time 0, with no page errors or QA hook. The earning run saved its Dunes pixels/profile before the harness time limit cut off its final log, so it does not have a complete error-log or exact death-count claim. This is Meadow objective/exit/checkpoint evidence, not later-campaign, human-balance or physical-device acceptance.

The earlier `6166c1c9802dc909b5624c1f0b66a0aff8c522f7` save-warning checkpoint separately passed an untouched archive's bootstrap/import/66 suites/release export. Its pack had 202 paths and 7,691,568 resource bytes. Its successful save-warning checks remain historical evidence for that bounded change.

Detected save failures now update open Settings/Stats and show one shared acknowledgment per session at a stopped/paused moment, never interrupting running movement or stacking over an existing popup. The caution distinguishes stats exports from journey backups. Controlled quota-failure pixels at four sizes, dynamic Settings updates/focus return, and fresh ordinary success/live-deferral/manual-pause pixels were inspected. Checkpoint and preference file-open failures now use the same caution as stats. Disposable native failure/success tests and actual native caution pixels were checked. Post-open write errors and asynchronous browser filesystem persistence are not covered; storage reliability is not guaranteed. Save schema and gameplay are unchanged. See BROWSER-SAVES.md.

Base and Meadow setup now reuse the scene-owned Sky. Matched rendered native menu and five-instance cleanup checks no longer show the prior two-texture retention per scene; five post-cleanup readings stay at 3,502,662 bytes rather than rising by 699,048 bytes per scene. A settled controlled campaign is also clean, but immediate synchronous campaign cleanup still reports two matching warnings. This is a bounded Linux software-rendering resource result, not a general leak-free, browser-memory or device-performance claim. Candidate ordinary release pixels at four sizes and controlled full/Light six-theme sky continuity were inspected. See SKY-RESOURCE-LIFECYCLE.md.

Settings now includes read-only HOW TO PLAY using the shared modal. Keyboard/touch mappings and mode limits match the input handlers. The text explains whole-level checkpoints, treats versus pieces, and that stats exports are not restorable journey backups. Actual ordinary release pixels were inspected at 390x844, 320x568, 844x390 and 1280x720, including bottom-close reachability and nested Escape/Enter reopening. Gameplay, settings, save schema and existing story progression are unchanged. See HOW-TO-PLAY-VALIDATION.md.

Settings, Stats and nested credits now share modal focus and pointer isolation, with Escape closing only the top popup. Ordinary release checks also verified background Sound/Begin clicks do not act through Settings, and a changed contrast option survives reload. A subsequent bounded layout repair recalculates popup bounds and scroll area on resize, keeping lower Settings/Stats controls reachable after rotation. Contents and options are unchanged. See POPUP-FOCUS-VALIDATION.md and POPUP-RESIZE-VALIDATION.md.

Latest source adds Settings ART CREDITS with the Han author/license/adaptation/full notice and existing CC0 art contributors. Credits responds to resize and blocks background pointer and keyboard activation. A late ordinary Enter check found stacked panels; the fix suspends/restores background focus and focuses credits close. The final archive includes that fix, the ui_accept regression, and ordinary Enter/Tab close verification. See ART-CREDITS-VALIDATION.md.

Earlier November 9 source adds the original static Shadow kindness offering illustration, gesture-only Guardian FIRE access and Shadow capture retry bell parity. Both quality options and four screen sizes were inspected for the illustration. Its words/action and running 3D remain unchanged. See SHADOW-OFFER-VALIDATION.md, GESTURE-FIRE-VALIDATION.md and SHADOW-BELL-VALIDATION.md.

Ordinary unseeded release play earned Storm Sea / Bridge 3 of 5 and recovered that earned checkpoint across fresh browser processes. It reached the turtle action and entered the Tide Pearl exit, but did not complete the exit, Shadow Comet, Guardian or reunion. Full natural campaign acceptance remains open. The controlled campaign's 8,892 fixed steps / zero deaths / six worlds and reunion is separate automated evidence. Neither establishes physical-device performance, listening quality or human fun acceptance.

These are source checks, not a new deployment. Later documentation-only commits do not by themselves change the tested runtime.

## Implemented, with evidence limits
Six-level finite Story, five ordered bridge pieces, kindness interactions, short unlock crossings, guardian/reunion text, validated whole-level checkpoint saves. Chill/Classic/Rush/Chase/Mission, keyboard/touch controls, pause/menu, shields/chains/magnet, local stats/history/JSON+CSV exports, settings and generated WAV music/cues exist; on November 29 the 3.84 s legacy music loop was replaced with an original 46.08 s loop (MUSIC-LOOP-VALIDATION.md). Sphere/diamond alternative runners are implemented. Existence and automated checks do not establish finished feature parity or human fun acceptance.

### Selected story-piece payoffs
The approved Tide Pearl payoff is a five-second playable Sea exit at 7m/s, with an authored left wave, right arch and continuously clear center. Bridge 4 saves only after exit completion; retry retains the prior Sea checkpoint. The approved Eclipse Key payoff makes Story Guardian 3HP while Mission remains 4HP; phase and hit-window timing are unchanged. These selected mechanics are implemented and tested, not remaining omissions. See PEARL-KEY-VALIDATION.md. The broader obstacle variety described in STORYLINE.md remains simplified as noted above.

### Historical review evidence, with separate later checks
- Immutable public v29 review build: source 1612c7fd269d19db4e0685b7d16c7de49ef3b06c. Independent ordinary-input desktop review completed L1-4 naturally, including firefly/turtle interactions; L5 reached 22/28 seconds on one attempt. L5 completion, L6 guardian and reunion were not naturally verified on this build. Older baseline/v2 reunion runs are separate evidence, not current acceptance.
- Independent persistent-browser review verified the checkpoint across reload and separate browser sessions, reaching persisted L4/Bridge3 of5. An earlier nonpersistent test-session checkpoint loss was not a demonstrated game defect. Whole-level retry resets elapsed/dew/health, not partial-level progress. Earlier apparent progress/health inconsistency was withdrawn after source clarification.
- Earlier ordinary release checks cover portrait/landscape menu, start/jump/pause/resume and Settings/Stats layout. Moon/button settings persisted across reload. Emulated touch horizontal swipes and touch Pause worked; physical-device performance remains unverified. A later November 10 ordinary release emulation check inspected actual up-swipe airborne posture, down-swipe duck posture and upright recovery at initial Meadow. This is not physical-device gesture or timing clearance. Own local v31 screenshot-observed ordinary-input run reached L2 naturally; it does not fill late-campaign gaps.
- Synthetic fixtures verified old-data migration, controlled checkpoint/storage restores, score feedback and populated exports. Actual JSON/CSV downloads parsed correctly from a populated fixture. A later November 10 ordinary release check used a safe copy of the naturally earned Story profile: both visible export buttons downloaded successfully, all eight JSON/CSV history rows matched field-for-field, and totals, independent bests and rounded displayed averages matched. This does not prove older-user migration or records outside that profile. Same-origin legacy import remains separate from staging.
- Through v32,26 suites passed. That was historical coverage; the current verified November 10 checkpoint has 67 isolated suites as stated above. The same deterministic campaign is synthetic evidence, not natural browser acceptance.
- A later November6 debug Web event-loop campaign reached all six levels and reunion across four browser phases with two retries, using read-only engine state for automated lane decisions. It is not a release-only natural human run.
- Earlier release pause/resize and browser-process restart checks preserve ordinary options/stats. Separate controlled same-origin Grove collection and production-release reload restored Storm Sea/Bridge3. These earlier checks were controlled save evidence, not naturally earned progress. The later November 9 ordinary release-only run earned and recovered Sea / Bridge 3 as recorded above; it does not prove later campaign completion. Screenshot/OCR controller delays limited that run, and no game difficulty defect was established.

### Recent source-only fixes after frozen v29
Stats now label independent best score/longest distance/most treats/longest time separately from attempt counts; Story records level attempts, not complete journeys. CSV retains Story level/outcome after its original six columns with CSV escaping. Retry resets duck/fire timers and touch gesture state. The transient input reset defect is distinct from the withdrawn progress/health concern. These changes were committed after the frozen v29 review checkpoint. Deployment status is separate from source history; source commits do not overwrite a frozen build.

## Legacy migration
Old localStorage stays untouched. First engine use maps valid legacy control/visual preferences; saved engine preferences win on later visits. Unsupported runner shape is not silently mapped. Classic and Chill scores stay distinct. Legacy numeric history timestamps convert from epoch milliseconds to UTC date text. Invalid checkpoint piece order is rejected, and an engine checkpoint is never overwritten by the old one. This migration was tested with synthetic browser storage fixtures, not naturally accumulated user stats. Same-origin access is required; alternate staging domains cannot read the official site's storage.

## Remaining acceptance and scope gaps
- Latest natural L5 completion, L6 guardian and reunion acceptance remain open. Desktop cloud input latency limited reviewer coverage; it neither proves a game defect nor proves latency is the sole cause of deaths. Do not retune based on that alone.
- Story mechanics are simplified. Most obstacles reuse low/tall/beam variants, rather than all authored pits/serpents/shadow bolts/eclipse-ring mechanics in STORYLINE.md. Gates and footprints are simple markers.
- Environment/NPC/guardian art remains simplified. The playable rabbit is a derived, animated Quaternius-based WIP with concept-directed jacket, boots, eyes, ears and fur treatment, not accepted final reference fidelity. Palace has complete authored Han house street edges; Storm Sea has an original stone causeway; Meadow, Dunes, Grove and Comet have separate scoped visual modules and Light fallbacks. Comet retains its story-required celestial identity and remains a theme/coherence gap.
- The ending shows an original generated static illustration of Chang'e, Mochi and Wu Gang sharing mooncake/tea beneath a flowering branch. Grove's stopped firefly beat separately shows an original illustrated Wu Gang witness with axe at rest, matching the ending design. Neither is an animated/live3D NPC. Guardian has an original eclipse-mask treatment; the turtle uses a licensed3D model. See GROVE-WITNESS-VALIDATION.md, REUNION-CARD-VALIDATION.md, HAN-STREET-VALIDATION.md and SEA-CAUSEWAY-VALIDATION.md. These scoped improvements are not final campaign-art acceptance.
- Browser audio listening, physical-device performance/gesture review and human fun acceptance remain open. Automated and emulated-touch checks do not replace them.
- Totals import legacy runs/distance/treats, then track new attempts; active seconds start with this engine update. Missing older engine attempts are not fabricated from rolling history. Historical field names can differ from newer attempt labels.
- Source binaries are recovered through the checksum manifest/bootstrap, with an explicit network dependency on preserved staging source-assets URLs. The source tree is not a self-contained binary asset archive.

Source integration does not update the hosted game. Do not call this WIP a completed rewrite. Story canon remains STORYLINE.md. Requirements remain GAME-REQUIREMENTS.md and TECHNICAL-REQUIREMENTS.md. Asset credits remain in assets/ASSET-LICENSES.txt; no paid assets.

## New scoped visual checkpoint (1 November 2026)
Mochi has a WIP derived model with jacket/boots/cyan details, combined with a
level0 Meadow module and moon-themed HUD. Lighting preserves face form; this
is still not a finished match to the concept. Level0 scenery is a review
candidate, not final environment art or a pass on other levels. See
VISUAL-CHECKPOINT.md for remaining character/treeline and acceptance gaps.
The source tracks exact new visual bytes in an ASCII sourcepack, not native
PNG/GLB Git blobs. Run `python3 godot/fetch-assets.py` before import: the12new
visual assets restore offline from trackedchunks with SHA256checks; original28
baseline assets still use the preserved checksum network recovery workflow. Official and immutable review builds
are unchanged by source integration.

## Earlier November 6 source follow-through (historical)

The native test runner isolates user data on Linux and reports script errors/timeouts. At the earlier5463190 checkpoint, all51 isolated suites passed from a restored fresh archive. The current 63-suite checkpoint is recorded at the top of this document. At that earlier point, branch-frame and reunion-people changes had targeted card/campaign/save/guardian checks, not a newer full-suite run. That historical evidence has since been supplemented by the later fresh-archive checks above. See NATIVE-TESTS.md and REUNION-CARD-VALIDATION.md. No deployment or physical-device clearance is implied.


## November6 evening: selected story-piece payoff
The Tide Pearl now has the selected short playable Sea exit: two authored hazards at7m/s for five seconds, one continuously clear lane, ordinary movement/contact and no random pickups or exit bonuses. Bridge4/5 is saved only after completion; death/retry retains the prior Sea checkpoint. Eclipse Key starts Story Guardian at3HP with a3-point display; Mission stays4HP. Both keep the existing two-hit window and shield timing.

All58 isolated suites pass locally and on an untouched7eeb434 source archive after documented asset restore. Controlled campaign now8892steps/zero deaths/reunion, not the previous8911-step fixture. Production Web startup and separate labeled Sea release-fixture pause/resize/resume pixels checked. See PEARL-KEY-VALIDATION.md for exact limits. Public deployment, natural full-browser campaign, human balance/listening and physical-device acceptance remain open.

## November9: gesture-only Guardian access
With movement buttons hidden, Guardian FIRE remains available as the only on-screen action. Movement gestures and keyboard mappings, Story3HP/Mission4HP, timing and save schema are unchanged. Settings names the movement-button option and explains the exception. All59 isolated native suites and controlled production-release browser touch/pause checks pass; actual390/844/1280pixels inspected. See GESTURE-FIRE-VALIDATION.md. Not deployed; no real-phone or unassisted-play clearance.

Vic changed routine updates to one changelog every30days on November9, replacing twice-daily summaries. Authorized improvement work continues between updates; deployment remains separately gated.

## November9: closed studies and source-only kindness illustration
The extracted kagami-mochi trial read as a ring/plate and the Sea-wave mesh trial read as pale scallops without a clarity gain. Both were rejected, discarded intermediate assets/fixtures/exports removed, and compact comparison evidence retained. Neither is a delivered improvement. The accepted original Shadow illustration has a solid rice cake on Mochi's palm and a reaching violet shadow; it appears only in the stopped single-action beat. Public hosting is unchanged. No deployment, physical-device, natural full-campaign, listening or human-fun clearance.


## November 9: release art credits

Settings now has ART CREDITS. The ordinary release includes the unchanged full Han-house notice and readable attribution/license/adaptation summary, plus the existing CC0 art contributors and source links. Credits-only responsive layout, input blocking and top/footer close preserve the paused/menu state. Candidate and untouched821cc8f source archive all62 isolated suites passed; documented recovery/import/Web export and fresh390 ordinary Settings/credits/close/Story/jump pixels passed. Production200paths7688188B includes byte-identical Han notice, noQA/tests/fixture/oracle. Four-size actual candidate pixels passed. See ART-CREDITS-VALIDATION.md for proof and limits. Source-only, not deployed; no new device/FPS/listening/natural-full-campaign clearance.

Credits keyboard follow-through: an ordinary Enter check exposed stacked panels from the still-focused Settings button. Fixed by temporarily suspending background focus modes, focusing credits close, and restoring focus on exit. Added ui_accept and focus-restore regression. Untouched final25568d2 archive includes the repair and passes all62 suites, documented recovery/import/export and ordinary touch/keyboard checks. Its PCK is200paths/7688684B. Earlier821cc8f archive proof above precedes the focus repair. No deployment.

## November 10: Meadow Story bees

Story Meadow now occasionally spawns a three-bee dodge swarm after four seconds, filling the named Story requirement rather than leaving the opening bee instruction unreachable. CC0 Quaternius Bee asset with hash-verified offline recovery and in-game credits. Existing tall collision/sway rules, speeds, hearts, saves and other modes/worlds stay unchanged. Candidate and untouched reconstruction pass67/67suites, import/release export; eight committed files match tested source. Four-size Full/Light approach pixels and ordinary unseeded release spawning inspected. Controlled campaign8892steps/zero deaths is not natural-play acceptance; no physical-device, human-balance or deployment clearance. See MEADOW-BEE-VALIDATION.md for exact evidence and limits.

## November 29: Guardian eclipse rings

The Guardian fight gains its second authored mechanic: every third closed shield window telegraphs, then launches an all-lane eclipse ring that only a jump clears, shrinking safe ground to airborne. Ring windows replace the aimed bolt instead of stacking attacks. Original engine-authored ring/bar/moon art, standard JUMP cue, +20 RING CLEAR scoring, Story and Mission fights. New test_eclipse_rings.gd covers cadence, pause freeze, hit window both ways, open-shield cancel, re-arm and Mission wiring; the campaign bot now jumps rings and still finishes six levels with zero deaths. 78/78 suites pass; actual 390x844 and 1280x720 frames inspected. Ring cadence/travel are first-pass tuning owned by the Week 3 difficulty pass. No deployment, physical-device, other-browser or human-fun clearance. See ECLIPSE-RINGS-VALIDATION.md.

## November 29: eclipse-ring exposure and mission-wave rule

Follow-up on the same-day eclipse rings: natural-flow exposure suite test_ring_exposure.gd proves actual Story and Mission flows reach and survive ring windows 2 and 5 (the zero-death campaign speedrun finishes the Story fight in window 1 by design and never meets a ring; completion is not exposure). Mission phase 2 ring windows now replace the ordinary hazard wave, matching the Story rule that ring windows replace the aimed bolt; seeded natural Mission playthroughs died in ring windows before this rule. Ring art polished (rounder torus, jade bar inlay) with a further Chinese-fantasy polish pass still open for Month 3. 79/79 suites pass; polished 390x844 and 1280x720 frames inspected. No deployment, device or human-fun clearance.

## November 29: Guardian star-storm finale

Calming the Guardian (Story level 5, Mission phase 2) now opens a ~5-second non-lethal celebration instead of ending instantly: the field is swept, attack cues clear, the boss freezes, and original engine-authored falling stars rain one lane at a time. Catching a star scores +10 STARLIGHT; a miss is harmless. The reunion or mission-complete card arrives when the storm ends; pause freezes the storm clock. New test_star_storm.gd covers spawner pacing, finale entry, star structure, catch, harmless miss, one-heart safety, pause freeze and both completion paths; guardian_aim/guardian_feedback/pearl_key step through the finale; ring_exposure and campaign natural-flow bots pass unchanged. 80/80 suites pass; actual 390x844 and 1280x720 frames inspected. No deployment, physical-device, other-browser or human-fun clearance. See STAR-STORM-VALIDATION.md.

## November 29: Week 3 tuning pass - margins measured, constants hold

The first-pass ring cadence/travel numbers (and star-storm catch geometry) are now guarded by measurement instead of assumption: test_tuning_margins.gd plays both Guardian fights on the patient natural-flow bot and records every ring-crossing height (Story min 0.90, Mission min 1.21 vs the 0.65 line), the jump height band (0.50s), ring launch-to-arrival time (1.41s/1.21s), and the star catch window (0.22s) with read-ahead (1.88s). All clear their floors, so no constants changed; the suite holds the margins against regressions. Deterministic across repeat runs; ring_exposure, campaign and star_storm suites pass unchanged. No deployment, physical-device or human-fun clearance. See TUNING-W3-VALIDATION.md.

## November 29: Week 3 unit 2 - playthrough-data baseline

test_difficulty_data.gd records the seeded full-campaign dataset the difficulty pass tunes against: Story (seed 104729, patient fight) completes zero-death with per-level clear steps 885/1803/1863/1923/1983/1902 and one hit in L3; Mission (seed 424242) completes with 2 hearts left, one hit. Regression floors asserted (completion, zero-death Story, step ceilings). No tuning changes; future retunes must re-verify against this baseline. See TUNING-W3-VALIDATION.md.

## November 29: Week 3 unit 3 - difficulty robustness matrix

test_difficulty_matrix.gd runs three bounded input profiles (frame-perfect ceiling, 150ms input delay, 15% dropped dodges) across three Story and three Mission seeds with per-hit attribution. All 18 playthroughs complete. Findings: failure clustering under delay sits only at the L4 chase; candidate unavoidable hits (present even for the perfect ceiling) are story L3 on 2/3 seeds and mission phase-2 low waves; recovery absorbs isolated hits everywhere. Profiles bound input imperfection only - no human-fun claim, and no constants changed pending avoidability replay of the flagged hits. See TUNING-W3-VALIDATION.md.

## November 29: Week 3 unit 4 - avoidability replay

All candidate unavoidable hits from the unit-3 matrix replayed with 50-frame pre-hit buffers. Verdicts: mission phase-2 low hits were a fixed-distance bot reaction window mistimed at speed 14 (bots now react speed-scaled, z > -0.45*speed); story L3 hits were bots idling through the playable tide-pearl crossing (input is accepted during playable_sea_exit(); bots now keep playing). Post-fix: skilled and erratic profiles take 0 hits on all 6 seeds; delayed-profile residual hits (L4 chase cluster, 2 mission lows/seed) are the simulated 150ms impairment's measured cost - replays show queued lane moves entering the hazard lane and jumps firing one frame early, all cleared by timely profiles. No impossible combinations found; no gameplay constants changed. See TUNING-W3-VALIDATION.md.

## November 29: Week 4 unit 1 - session proxy instrumentation

test_session_proxies.gd records observable session proxies (never human-fun scores) from seeded playthroughs: hazard-kind variety entropy rises monotonically L0 0.00-0.81 to L4 1.55 bits; offered reaction windows measure 2.57s minimum for wave hazards and 1.27s for guardian aimed bolts, all above one jump airtime; zero same-lane sub-airtime conflicts and zero cue-less hazards on all seeds. Floors asserted: story and mission completion, window >= 1.2s, no conflicts, no missing cues. Scoped honestly: reaction windows are upper bounds on decide time (visibility/recognition time unmeasured), and cue presence is not proof of cue readability. See SESSION-PROXIES-VALIDATION.md.

## November 30: Week 4 fix pass - action-colored hazard cues

L4 chase readability inspection (seeded captures at hazard z=-38/-22/-10, speed 16): cue words legible from mid distance, but white cue text carried no action color while hazard bodies did. Cues now take the hazard palette - amber JUMP, cyan SLIDE, magenta DODGE - so the action is recognizable by color before the word is read. Player-visible readability improvement, verified in before/after captures; no claim of measured human recognition speed. test_hazard_cues.gd asserts cue color per kind; 84/84 suites green. See HAZARD-CUE-READABILITY.md.

## November 30: Week 5 unit 1 - Silver Dunes authored hazards

Sand serpent (tall) and crater pit (low) replace the Silver Dunes stand-in prism and cylinder. After review judged the first procedural pass intermediate, the serpent is now the rigged CC0 Quaternius Snake GLB (assets/models/snake/, 1618 tris, idle-animated jade serpent rearing from sand coils) and the crater a deep shadowed pit with jagged amber-lit rim rocks; scripts/visuals/dunes_serpent.gd and dunes_crater.gd, inside the existing collision envelopes with sway kept on talls, action color on the cues. test_dunes_hazards.gd asserts geometry bounds, rig/animation presence, cue text+color and unchanged contact rules; 85/85 suites green. Verified in gameplay-distance (z=-9/-7) and near (z=-4) seeded captures. Serpent accepted as a real improvement; crater recorded as a reasonable intermediate, not final environment polish. See DUNES-HAZARDS-VALIDATION.md.

Cinnamon Grove beam and low stand-ins are replaced with authored geometry: a swinging crystal branch (frost-rimed bough on cinnamon posts, glowing pods swinging inside the beam envelope) and an icy slide (glassy slick, glazed lip, pressure-ridge shards), scripts/visuals/grove_branch.gd and grove_ice.gd. test_grove_hazards.gd asserts rotation-aware envelope bounds, cue text+color and unchanged contact rules; 86/86 suites green. Verified in gameplay-distance (z=-9/-7) and near (z=-4) seeded captures. Intermediate visual replacement, not final visual quality. See GROVE-HAZARDS-VALIDATION.md.

Storm Sea beam and low stand-ins are replaced with authored geometry: a lightning gate (storm posts with glowing tips, flickering zigzag arc) and a spinning whirlpool (foam streaks around a dark funnel), scripts/visuals/sea_gate.gd and sea_whirlpool.gd. test_sea_hazards.gd asserts recursive rotation-aware envelope bounds, cue text+color and unchanged contact rules; 87 unique suites, all executed and green in a clean re-split regression (22/21/22/22). Verified in gameplay-distance (z=-9/-7) and near (z=-4) seeded captures. Intermediate visual replacement, not final visual quality. See SEA-HAZARDS-VALIDATION.md.

Week 8 (plan File week 8): collapsing star bridges join the Shadow Comet chase (story level 4 and chase mode) as a new full-width hazard kind - the star-plank cracks on approach, collapses just ahead of the runner, and only a timed jump clears the gap (lane dodge does not help). Story voice lines from STORYLINE.md now show in the HUD status strip: level taglines at story level start, spoken lines during the bridge-crossing unlock. This is a mechanics change (bridge kind, warn/collapse timing, full-width contact rule) plus a HUD copy change, not visual variety; test_comet_bridge.gd and test_story_voice.gd added, difficulty-matrix bots taught the bridge jump. See COMET-BRIDGE-VALIDATION.md and STORY-VOICE-VALIDATION.md.

## W9 bridge-piece payoffs (week of Jan 26, plan week 9) - committed
- Lantern footprints on the Silver Dunes unlock walk (14 glowing paw prints), blossom gate on the
  Cinnamon Grove crossing (lifts and brightens over the walk), tide pearl calm on the Storm Sea
  crossing (storm hazards' flicker/spin slowed to 0.4x via calm meta). See BRIDGE-PAYOFFS-VALIDATION.md.
- Full regression 91/91 via official runner; test_crossing_visual world-2 child-count expectation
  updated for the blossom-gate container (pre-adjustment failure preserved in history).
- Status: intermediate visual payoffs; human playability/fun unvalidated; final art due weeks 10-12.

## Storyline HUD wrap fix (post-W9 review) - committed
- Story quotes clipped at the right screen edge; status strip now wraps and restacks the
  message/progress labels below it. Suite asserts fit and non-overlap; frames l3-wrap/l4-wrap
  inspected. Regression 91/91.

## W10 Han-street worlds (week of Feb 2, plan week 10) - committed
- Batched CC BY-SA Han houses reach the Silver Dunes (8/side) and Cinnamon Grove (6/side, ground
  pads), outside the lane and omitted in Light mode. Footprint contrast polish (W9 carry-over).
  Compact-layout HUD restack fix after 844x390 pixels showed an intro/hint collision.
- test_han_street_worlds.gd added; child-count expectations updated (12->14, 66->80).
- Full regression 92/92 via official runner; 4-size pixels inspected for both worlds.
- Status: intermediate visual pass; human playability/fun unvalidated; final art due weeks 11-12.

## W11 Sea and Comet scenery (week of Feb 9, plan week 11) - committed
- Storm Sea: batched Han-street stilt houses (6/side, obstacle-aware vs rocks) beside the
  causeway. Shadow Comet coherence fix: eight ruined star-bridge pylons and twelve lantern
  embers tie the chase to the Chinese-fantasy world. HUD story text gets a backing panel
  (parent contrast nit). See SEA-COMET-SCENERY-VALIDATION.md.
- test_han_street_worlds extended; sea/comet child-count expectations updated (10->60, 27->47).
- Full regression 92/92 via official runner; 4-size pixels inspected for both worlds.
- Status: intermediate visual pass; human playability/fun unvalidated; Mochi art due week 12.

- W11 repair (Nov 30): sea stagger/grounded-stilt placement fix (AABB overlap,
  slide-before-push) and comet foreground slab/ember retune; intermediate art
  label retained; accepted by parent at 390x844 and 1280x800; all four sizes captured; 92/92 regression green. Intermediate art label retained.

- W12 Mochi character art (Nov 30, intermediate): runtime ear-flow modifier
  (scripts/visuals/mochi_ear_flow.gd) sweeps the ears toward the concept's
  flowing silhouette; face/jacket/pendant confirmed against the tracked
  concept in rendered review. Evidence: docs/W12-MOCHI-CHARACTER-ART.md.
  Long flowing ear volume and fur sparkle remain baked-geometry gaps.
