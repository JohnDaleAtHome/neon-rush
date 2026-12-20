# Neon Rush sprint log

Per-cycle record: cycle, change, evidence, verdict, commit.
Counting rule: '[improve]' commits per SGT calendar day, target 100/day
Dec 11 2026 - Jan 19 2027. '[sprint]' commits are scaffolding, not counted.

| cycle | time (SGT) | change | evidence | verdict | commit |
|---|---|---|---|---|---|
| 1 | Dec 10 23:46 | Moon-dust run trail behind Mochi while grounded; feel_allowed() gated so light mode/reduced motion stay still | docs/sprint-shots/c01-before.png vs c01-after.png (visible trail); full suite 103/103 green | improved | 367ddbe |
| 2 | Dec 10 23:52 | Landing dust puff cluster on jump touchdown, lateral spread, feel-gated | docs/sprint-shots/c02-after.png (puffs visible at feet; before: none); fast subset 5/5 green | improved | cae33de |
| 3 | Dec 11 00:02 | Slide dust streak: 0.08s cadence + stretched puffs while sliding | docs/sprint-shots/c03-before.png vs c03-after.png (3 round puffs -> 6-puff stretched streak); fast subset 6/6 green | improved | fbc9859 |
| 4 | Dec 11 00:19 | Twinkling sky: 36 animated stars (12 bright 2.2x heroes), feel-gated; amplified after first pass measured imperceptible at 390px | probe 5/5 (twinkle advances, frozen under reduced motion); docs/sprint-shots/c04-diff.png shows changed star dots across sky | improved | 2a623b9 |
| 5 | Dec 11 00:23 | Floating +50 score pop at dew orb collect point, rises and fades over 0.7s | docs/sprint-shots/c05-before.png vs c05-after.png (pop clearly visible); fast subset green | improved | bed3c45 |
| 6 | Dec 11 00:36 | Score pops for +25 CHAIN, +15 NEAR MISS, +20 JUMP CLEAR, +20 RING CLEAR, +10 STARLIGHT (matches the dew +50) | probe godot/tools/w26_pops_probe.gd 5/5; docs/sprint-shots/c06-after.png; full suite 103/103 green | improved | 8901ad7 |
| 7 | Dec 11 00:42 | Squash-and-stretch: takeoff stretch (scale y 1.16), landing squash (y 0.87), 0.18s sine ease, feel-gated | docs/sprint-shots/c07-stretch/squash before/after (clearly visible); fast subset green | improved | 487dccf |
| 8 | Dec 11 00:52 | Lane-change dust kick: 3 puffs opposite the dodge direction on grounded lane changes | docs/sprint-shots/c08-before.png vs c08-after.png (kick visible right of bunny); fast subset green | improved | e551cae |
| 9 | Dec 11 01:03 | Held-shield bubble: soft green pulsing sphere around Mochi while shield=true (no indicator existed before) | docs/sprint-shots/c09-before.png vs c09-after.png (bubble clear); fast subset green | improved | 9d37e6b |
| 10 | Dec 11 01:12 | Magnet aura: spinning pulsing cyan ring while magnet_time > 0 (no indicator existed) | docs/sprint-shots/c10-before.png vs c10-after.png (ring clear); fast subset green | improved | a22e6cd |
| 11 | Dec 11 01:37 | Guard-window ghost glow: unshaded amber sphere around Mochi while guard > 0 (no indicator existed); unshaded material after shaded read muddy over dark road | docs/sprint-shots/c11-before.png vs c11-after.png (warm glow clear); full suite 103/103 green | improved | 8d4aac6 |
| 12 | Dec 11 01:44 | Low-hearts warning: whole HUD chip tints warm red at 1 heart, soft pulse via sin(elapsed*6), steady red under light/reduced motion, resets white at 2+ hearts | docs/sprint-shots/c12-before.png vs c12-after.png (bright-px avg 210,207,194 -> 211,143,131); hearts=3 re-render unchanged; fast subset 4/4 green | improved | 6e3c2bc |
| 13 | Dec 11 01:54 | Shield pickup feedback: green burst + "SHIELD UP" pop + coin chime on collect (pickup was completely silent) | docs/sprint-shots/c13-before.png (pops=0) vs c13-after.png (pop clear); fast subset 12/12 green | improved | d0c271a |
| 14 | Dec 11 02:13 | Goal-complete celebration: golden confetti burst (16 chips) + star chime when gold goal lands; burst feel-gated inside spawn_burst | docs/sprint-shots/c14-before.png (bursts=0) vs c14-after.png (confetti arc clear); fast subset 4/4 green | improved | 61eadb2 |
| 15 | Dec 11 02:23 | Chain countdown: existing CHAIN x/3 status label now shows the remaining window (CHAIN 2 / 3 - 3.2s); first pass added a duplicate HUD line, reworked into the existing label | docs/sprint-shots/c15-before.png vs c15-after.png; fast subset 4/4 green | improved | a16ea1d |
| 16 | Dec 11 02:36 | Landing ripple: flat unshaded ring blooms 0.5x->2.2x and fades over 0.45s at touchdown, alongside the dust puffs | docs/sprint-shots/c16-before.png vs c16-after.png (ring clear); full suite 103/103 green | improved | 1e55d3e |
| 17 | Dec 11 02:43 | Takeoff dust kick: 3 sinking puffs at jump start, mirror of the landing cluster; dust loop now honors a per-puff vy meta (default unchanged) | docs/sprint-shots/c17-before.png vs c17-after.png (puffs=3 visible at takeoff point); fast subset 4/4 green | improved | 629efc5 |
| 18 | Dec 11 03:03 | New-best celebration: mint burst (12 chips) + star chime when score passes the stored best (was text only) | docs/sprint-shots/c18-before.png (bursts=0) vs c18-after.png (burst clear); fast subset 4/4 green | improved | 5bb0e17 |
| 19 | Dec 11 03:24 | Hurt flash: full-screen red vignette alpha 0.22 fading over 0.3s when a hit lands, feel-gated; frame redness -8.2 -> 37.6 | docs/sprint-shots/c19-before.png vs c19-after.png (flash clear); fast subset 4/4 green | improved | 3a934cc |
| 20 | Dec 11 03:36 | Magnet glint: orb scale pulses 0.82-1.18 while magnet_time > 0 (probe-verified static without magnet, resets clean), complements the aura ring | probe w26_magnetglint_probe PASS; docs/sprint-shots/c20-before.png vs c20-after.png; full suite 103/103 green | improved | f1165ae |
| 21 | Dec 11 03:44 | Firefly motes: 8 glowing specks (green/gold) bobbing and twinkling off the road edges with prop parallax wrap; first pass too small/dim, reworked to radius 0.09, alpha 0.55-0.9, x 1.7-2.9 | docs/sprint-shots/c21-before.png vs c21-after.png (motes in frame); fast subset 4/4 green | improved | 5dadbb4 |
| 22 | Dec 11 03:54 | Near-miss whoosh: 3 pale-cyan speed lines race past on the hazard side when +15 NEAR MISS pays; first pass faint, amplified to 0.07/1.8 size, 0.38s life | docs/sprint-shots/c22-before.png vs c22-after.png (streaks clear); fast subset 4/4 green | improved | 71027a4 |
| 24 | Dec 11 04:13 | Magnet-grant pop: "MAGNET!" label when the third chain treat grants the magnet (aura ring previously appeared unnamed); cycle 23 (moon pulse, collect ripple) found no true improvement and was reverted uncommitted | docs/sprint-shots/c24-before.png (pops=2) vs c24-after.png (pops=3, label clear); fast subset 4/4 green | improved | b55fc51 |
| 25 | Dec 11 04:27 | Shield-save differentiation: shield absorb now shows a green burst with no red screen flash (before: red burst + red flash on a save, misleading); shake/hit-stop kept | docs/sprint-shots/c25-before.png vs c25-after.png; full suite 103/103 green | improved | 5eaac89 |
| 26 | Dec 11 04:34 | Distance milestones: "10257m" pop every 100m in easy/normal/hard/chase/daily; display only | docs/sprint-shots/c26-before.png (pops=0) vs c26-after.png ("100m" clear); fast subset 4/4 green | improved |  |
| 26 | Dec 11 04:34 | Distance milestones: "%dm" pop every 100m in easy/normal/hard/chase/daily; display only | docs/sprint-shots/c26-before.png (pops=0) vs c26-after.png ("100m" clear); fast subset 4/4 green | improved | 10257b7 |
| 27 | Dec 11 04:44 | Shadow proximity warning: chase/story-4 HUD Shadow line appends "TOO CLOSE!" under 6m; far-gap render stays plain | docs/sprint-shots/c27-before.png vs c27-after.png (+13m control clean); fast subset 4/4 green | improved | 4473555 |
| 28 | Dec 11 04:58 | Apex sparkle: 4-point star cross flashes at the top of each jump; sphere v1 invisible at camera distance, v2 hidden behind the bunny head (camera tracks jump height), v3 raised to +1.7 with crossed arms reads clean; also fixed apex_done re-arming every airborne frame | docs/sprint-shots/c28-before.png vs c28-after.png (sparkle clear); fast subset 4/4 green | improved | 45c4518 |
| 29 | Dec 11 05:04 | Chain telegraph: gold "1 MORE!" pop at chain 2/3 so the payoff is signaled a beat early; also committed cycle 28 takeoff-shot debug print left uncommitted | docs/sprint-shots/c29-before.png vs c29-after.png (pop clear beside the +50); fast subset 4/4 green | improved | d82f4ce |
| 30 | Dec 11 05:26 | Shooting star: bright head+tail streak crosses the sky every 9-16s; v1 (2.2-long tail, z=-48) invisible at 390px, reworked 7-long tail at z=-40 reads clear; v1 used shared gameplay rng which shifted seeded spawns and broke test_difficulty_data (L4 death), fixed with dedicated shoot_rng | docs/sprint-shots/c30-before.png vs c30-after.png (streak clear); full suite 103/103 green | improved | 418386d |
| 31 | Dec 11 05:28 | Wind streaks: pale blue streaks stream past the track edges above speed 20 for a sense of velocity; v1 (0.07x2.4, 0.4 alpha at x4.6-7) too faint, reworked 0.1x4.0 at x3.8-5.4 0.55 alpha reads clear | docs/sprint-shots/c31-before.png vs c31-after.png (streaks visible both edges); fast subset 4/4 green | improved | 685015c |
| 32 | Dec 11 05:38 | Mission phase announcements: "THE SKY SHIFTS" gold pop when phase 1 begins and "THE GUARDIAN WAKES" ember pop when the boss phase starts; the palette used to change with no signal | docs/sprint-shots/c32-before.png vs c32-after.png (announcement clear); fast subset 4/4 + full suite 103/103 green | improved | ce70528 |
| 33 | Dec 11 05:44 | Sky treat: cyan "SKY TREAT!" pop when an orb is caught above height 1.0, calling out mid-jump pickups; no score change | docs/sprint-shots/c33-before.png vs c33-after.png (pop clear above the jumping bunny); fast subset 4/4 green | improved | 3e0282d |
| 34 | Dec 11 05:55 | Limbo callout: icy "LIMBO!" pop when a slide carries the bunny cleanly under a beam arch, mirroring the jump-clear moment without touching score | docs/sprint-shots/c34-before.png vs c34-after.png (pop over the sliding bunny); fast subset 4/4 green | improved | 477df6b |
| 35 | Dec 11 06:04 | Speed milestones: peach "FASTER!" pop when the ramp crosses 20, 26 and 32 in easy/normal/hard; pairs with the wind streaks that begin at 20 | docs/sprint-shots/c35-before.png vs c35-after.png (pop clear); fast subset 4/4 green | improved | 9198582 |
| 36 | Dec 11 06:20 | Star landing disc: pulsing gold disc on the track under each falling star so the catch point is readable; v1 glint trail (small spheres) too faint at 390px and replaced; get_meta default-arg engine errors caught by campaign/proxies tests, fixed with has_meta | docs/sprint-shots/c36-before.png vs c36-after.png (disc clear on the lane); full suite 103/103 green | improved | eef9bec |
| 37 | Dec 11 06:24 | Lane lean: bunny rolls ~9 degrees into a lane change and eases back upright over ~0.2s, giving the dodge some body | docs/sprint-shots/c37-before.png vs c37-after.png (tilt clear mid-change); fast subset 4/4 green | improved | 93d139c |
| 38 | Dec 11 06:35 | Muzzle flash: mint chip burst at the bunny when the guardian shot fires, giving the boss volley some punch | docs/sprint-shots/c38-before.png vs c38-after.png (chips + bolt visible); fast subset 4/4 green | improved | 1ca639d |
| 39 | Dec 11 06:45 | Guardian impact: the orange hit burst moved from the bunny to the guardian ring where the bolt lands; 12 chips at 3.2 speed read clear at z=-18 | docs/sprint-shots/c39-before.png vs c39-after.png (burst on the ring); fast subset 4/4 green | improved | 262faef |
| 40 | Dec 11 06:55 | Big milestones: every fifth distance mark (500m, 1000m...) pops gold "500m!" instead of mint "500m" so the big numbers earn a beat | docs/sprint-shots/c40-before.png vs c40-after.png (gold pop clear); fast subset 4/4 green | improved | af48bd3 |
| 41 | Dec 11 07:05 | Bolt warning strip: pulsing red lane strip marks where the guardian bolt will land during the 1s aim warning, spatial partner to the text warning; freed on launch or shield open | docs/sprint-shots/c41-before.png vs c41-after.png (strip clear down the lane); fast subset 4/4 green | improved | 622fc01 |
| 42 | Dec 11 07:14 | Sky treat stacking: SKY TREAT! raised from +1.3 to +2.0 above the pickup so it no longer overlaps the +50 pop (Vic spotted the collision in c33 proof) | docs/sprint-shots/c42-before.png vs c42-after.png (texts fully separated, same staging); fast subset 4/4 green | improved | 95d85b5 |
| 43 | Dec 11 07:18 | Shadow creep: gradient darkness rises from the bottom edge as the shadow gap shrinks below 14m (chase and story L4), pulsing gently; the shadow was only a HUD number before | docs/sprint-shots/c43-before.png vs c43-after.png (loom clear at 4.8m); full suite 103/103 green | improved | 69e72a3 |
| 44 | Dec 11 07:26 | Level-complete celebration: golden burst and chime as the player accepts the story choice and the bridge crossing begins; v1 fired behind the beat dimmer and never read, moved into begin_unlock | docs/sprint-shots/c44-before.png vs c44-after.png (burst rings the bunny live); fast subset 4/4 green | improved | 194af10 |
| 45 | Dec 11 07:35 | Guard flicker: bunny blinks at 9Hz while guard > 0, the classic invulnerability read; before shot shows the bunny standing solid after a hit, after shot caught mid-blink (guard 1.1s left, only the hurt burst visible); story-encounter hide unaffected (not running) | docs/sprint-shots/c45-before.png vs c45-after.png; fast subset 4/4 green | improved | 413487f |
| 46 | 2026-12-11 07:47 | 3955d05 | `3955d05` | Chain payoff burst + pop stacking fix: gold burst on the 3-treat payoff; "1 MORE!" cleared when payoff fires, MAGNET! raised to y2.0, pop cap 5-6. | Before/after: docs/sprint-shots/c46-*.png; fast subset 4/4 green. |
| 47 | 2026-12-11 07:59 | 71a279c | Magnet drift: approaching orbs within the magnet x-range visibly slide toward Mochi while the magnet is up (feel-gated; pickup set/timing unchanged, pure visual pull). | Before/after: docs/sprint-shots/c47-*.png; probe orb dx 2.2 to 0.79 in 0.33s; full 103-suite 103/103 green. |
| 48 | 2026-12-11 08:05 | 8dec461 | Run-start GO! spark: gold GO! pop + small foot burst when a run starts (feel-gated). | Before/after: docs/sprint-shots/c48-*.png; probe pops=[GO!] bursts=1 vs none before; fast subset 4/4 green. |
| 49 | 2026-12-11 08:21 | b7103ca | HUD score pulse: chip flashes gold + scales to 1.12 when score jumps 5+ in a frame (pickups/bonuses only; distance trickle ignored); self_modulate leaves the low-hearts tint alone. | Before/after: docs/sprint-shots/c49-*.png; probe scale 1.09 gold vs 1.0 white; fast subset 4/4 green. |
| 50 | 2026-12-11 08:25 | 764dcbc | Gold unlock celebration: gold burst + GOLD! pop when 250m + 10 treats unlocks gold accents (feel-gated); was message-line only. | Before/after: docs/sprint-shots/c50-*.png; probe pops=[GOLD!] bursts=2 vs pops=[] bursts=1; fast subset 4/4 green. |
| 51 | 2026-12-11 08:35 | 70595d2 | Chain timer bar: thin gold bar under the status line drains the 4s chain window (dark gold in light mode; UI only). | Before/after: docs/sprint-shots/c51-*.png; probe chain=2, 2.5s left, width 112.5/180 (62%); fast subset 4/4 green. |
| 52 | 2026-12-11 08:50 | 7fe7899 | Magnet window bar: c51 bar turns cyan and drains the 3s magnet window. test_game_feel updated for the c48 GO! burst (light-mode scenario uses production option order; hurt count clears the intended GO! burst; assertion intent unchanged). | Before/after: docs/sprint-shots/c52-*.png; probe 120/180 cyan at 2.0s vs hidden; full 103-suite 103/103 green. |
| 53 | 2026-12-11 08:55 | 9711936 | Typewriter reveal: story intro lines write in at ~30 chars/sec (full line instantly under reduced motion/light). | Before/after: docs/sprint-shots/c53-*.png; probe 0.5s shows 14/25 chars vs full line; fast subset 4/4 green. |
| 54 | 2026-12-11 09:05 | 64a18a7 | Pause panel shows run-so-far line (pts / m / treats) under the frozen note. | Before/after: docs/sprint-shots/c54-*.png; probe second line present vs absent; fast subset 4/4 green. |
| 55 | 2026-12-11 09:15 | 213ac4e | Falling-star light streak: translucent gold streak above dropping finale stars (feel-gated). | Before/after: docs/sprint-shots/c55-*.png; probe trail=true vs false; fast subset 4/4 green. |
| 56 | 2026-12-11 09:25 | d865ce7 | -1 HEART red pop when a story/mission hit costs a heart (feel-gated). | Before/after: docs/sprint-shots/c56-*.png; probe pops include -1 HEART vs not; fast subset 4/4 green. |
| 57 | 2026-12-11 09:35 | 84d2572 | Guardian HP bar: boss fights reuse the status-bar slot, red, draining with boss_hp (chain/magnet never occur there). | Before/after: docs/sprint-shots/c57-*.png; probe 60/180 red at 1/3 HP vs hidden; fast subset 4/4 green. |
| 58 | 2026-12-11 09:51 | 16eca37 | New-best gold flash over the beat screen (0.6s overlay, feel-gated). test_story_voice updated for the c53 typewriter (light mode: checks line selection, not reveal timing). | Before/after: docs/sprint-shots/c58-*.png; probe flash a=0.3 vs none; full 103-suite 103/103 green. |
| 59 | 2026-12-11 09:55 | fccf31b | Story level progress bar: dew count (L0) / path timer (L1-4) / unlock crossing fills the status-bar slot in green. | Before/after: docs/sprint-shots/c59-*.png; probe 90.7/180 at 12.6/25s vs hidden; fast subset 4/4 green. |
| 60 | 2026-12-11 10:05 | d4132eb | Mission progress bar: P0 mochi / P1 survive timer fills the status-bar slot in purple (P2 keeps the red boss bar). | Before/after: docs/sprint-shots/c60-*.png; probe 120/180 at 4/6 mochi vs hidden; fast subset 4/4 green. |
| 61 | 2026-12-11 10:15 | d6fb55c | Daily goal bar: distance toward 300m fills the status-bar slot in sky blue. | Before/after: docs/sprint-shots/c61-*.png; probe 90.8/180 at 151m vs hidden; fast subset 4/4 green. |
| 62 | 2026-12-11 10:25 | 3cc5960 | Gold-goal bar: endless/chase idle slot shows min(250m, 10-treat) progress, gold; chain/magnet bars keep precedence; hides on GOAL COMPLETE. | Before/after: docs/sprint-shots/c62-*.png; probe 90/180 at 137m+5t vs hidden; fast subset 4/4 green. |
| 63 | 2026-12-11 10:35 | c95b185 | Dew progress pulse: DEW n / 6 line flashes mint + scales on a gather (feel-gated). | Before/after: docs/sprint-shots/c63-*.png; probe scale 1.11 pulse 0.22 vs 1.0/none; fast subset 4/4 green. |
| 64 | 2026-12-11 10:50 | 418cfb5 | Guardian shot trail: translucent mint streak behind the FIRE bolt (feel-gated). | Before/after: docs/sprint-shots/c64-*.png; probe trail=true vs false; full 103-suite 103/103 green. |
| 65 | Dec 11 10:55 | Wind rush on speed milestones | FASTER! milestones now throw twin whoosh rings past the player (camera-facing halves, staggered, additive) so the speed step feels like a gust | probe: speed_mark=20, before whooshes=0, after whooshes=6 with FASTER! pop [before](sprint-shots/c65-rush-before.png) [after](sprint-shots/c65-rush-after.png) | fast subset 4/4 |
| 66 | Dec 11 11:07 | Personal-best finish tape in endless modes | A glowing gold band now spans the track at your stored best distance (easy/normal/hard/daily), sliding closer like track geometry; crossing it pops "BEST DISTANCE!" with a gold burst + chime, then clears | probe w26_tape_probe: staged best 120m - pop fired once, tape cleared; shot: before tape=false, after gold band visible at z=-44.6 [before](sprint-shots/c66-tape-before.png) [after](sprint-shots/c66-tape-after.png) | fast subset 4/4 |
| 67 | Dec 11 11:16 | Collect spark arcs to the HUD score | A gold mote now flies from each treat pickup to the HUD score chip (eased 0.45s arc, fades on arrival, feel-gated, cap 8) so a collect reads as score flowing in | probe: staged orb collect - before sparks=0, after sparks=1 mid-flight pos (118,237) easing from (191,486) toward (60,38) [before](sprint-shots/c67-spark-before.png) [after](sprint-shots/c67-spark-after.png) | full 103-suite 103/103 |
| 68 | Dec 11 11:26 | Chain bar flashes hot when the payoff is about to slip | With 2/3 treats and under 1s left, the chain bar now pulses from gold to hot orange (steady warm tint under light mode) so the closing window reads at a glance | probe: chain=2 time=0.6 - before bar gold (1.0,0.91,0.66), after hot orange (1.0,0.35,0.24) [before](sprint-shots/c68-chainhot-before.png) [after](sprint-shots/c68-chainhot-after.png) | fast subset 4/4 |
| 69 | Dec 11 11:36 | Beat cards fade in | Story/run cards now ease in over 0.3s instead of hard-cutting from gameplay (skipped under light mode / reduced motion) | probe: 0.15s after show_beat - before panel alpha 1.0 instantly, after alpha 0.75 mid-fade [before](sprint-shots/c69-beatfade-before.png) [after](sprint-shots/c69-beatfade-after.png) | fast subset 4/4 |
| 70 | Dec 11 11:46 | Primary action button breathes on cards | The main button on beat/pause cards now gently pulses warm so the next step draws the eye (steady under light mode / reduced motion) | probe: 0.27s apart - before modulate constant (1,1,1), after modulate animates (1,0.97,0.87) -> (1,0.99,0.97) [before](sprint-shots/c70-actionpulse-before.png) [after](sprint-shots/c70-actionpulse-after.png) | fast subset 4/4 |
| 71 | Dec 11 11:57 | TREAT GOAL! callout + pops never stack | Collecting the 10th treat in endless/chase now pops "TREAT GOAL!" with a gold burst + chime (the 250m leg already had milestones; this leg was silent). Also: spawn_score_pop now rises a new pop above any live pop crowding its slot - caught when TREAT GOAL! and BEST DISTANCE! fired together and overlapped | probe: 10th treat collected - before no callout, after TREAT GOAL! readable above BEST DISTANCE! [before](sprint-shots/c71-treatgoal-before.png) [after](sprint-shots/c71-treatgoal-after.png) | full 103-suite 103/103 |
| 72 | Dec 11 12:06 | Ambient shooting star | A soft streak now crosses the top of the sky every 8-16s (dedicated RNG, never the gameplay rng; skipped under light mode / reduced motion) so the night sky feels alive | probe: forced streak - before star=false, after star mid-flight at (175,114) fading alpha 0.45 [before](sprint-shots/c72-shooting-before.png) [after](sprint-shots/c72-shooting-after.png) | fast subset 4/4 |
| 73 | Dec 11 12:16 | SO CLOSE! when a 2/3 chain expires | A chain expiring one treat short of the payoff now pops a soft lavender "SO CLOSE!" - the miss was silent, and the hot-bar warning (c68) needed a beat when unheeded | probe: chain=2 time->0 - before pops=[], after pops=[SO CLOSE!] [before](sprint-shots/c73-soclose-before.png) [after](sprint-shots/c73-soclose-after.png) | fast subset 4/4 |
| 74 | Dec 11 12:26 | Guardian HP bar turns green while the shield is open | The boss HP bar now pulses mint-green during the fire window (steady green under light mode) so "fire now" reads from the bar, not only the progress text | probe: boss_clock=3.0 open - before bar red (1.0,0.42,0.37), after green (0.42,1.0,0.73) [before](sprint-shots/c74-bossopen-before.png) [after](sprint-shots/c74-bossopen-after.png) | fast subset 4/4 |
| 75 | Dec 11 12:36 | Mode picker shows each mode's best | The journey dropdown now reads e.g. "CLASSIC - best 777" (refreshed on load and after every saved run) so the next record hunt is visible from the menu | probe: seeded stats - before plain labels, after "STORY - Moon Bridge - best 512 / CHILL - best 210 / CLASSIC - best 777" [before](sprint-shots/c75-modebest-before.png) [after](sprint-shots/c75-modebest-after.png) | fast subset 4/4 |
| 76 | Dec 11 12:46 | Finish tape becomes a checkered finish line | The personal-best tape (c66) is now a gold/dark checkerboard band - reads as a finish line up close, still a gold band at distance; shimmer unchanged | probe: staged best 120m at z=-12.9 - before solid gold band, after checkerboard [before](sprint-shots/c76-checker-before.png) [after](sprint-shots/c76-checker-after.png) | fast subset 4/4 |
| 77 | Dec 11 12:59 | FIRE button mirrors the guardian shield | In guardian fights the FIRE button now dims while the shield is closed and glows mint while the fire window is open (steady under light mode) - the window reads from the button itself | probe: story L5 - before constant white, after open=(0.60,1.0,0.78) glow, closed=(0.55,0.55,0.60) dim [before](sprint-shots/c77-firebtn-before.png) [open](sprint-shots/c77-firebtn-open.png) [closed](sprint-shots/c77-firebtn-closed.png) | full 103-suite 103/103 |
| 78 | Dec 11 13:06 | Gold motes rise during the unlock crossing | The 5s bridge crossing (story payoff moment) now has soft gold motes drifting up around Mochi every 0.16s (feel-gated via spawn_burst, global randf only) | probe: unlock staged at t=1.0 - before bursts=0, after bursts=4 with visible motes [before](sprint-shots/c78-motes-before.png) [after](sprint-shots/c78-motes-after.png) | fast subset 4/4 |
| 79 | Dec 11 13:17 | Directional edge flash on hits | A hit from the left/right now also flashes that screen's edge red (38% band, 0.35s fade, feel-gated) so the side that hurt you reads peripherally; hazard collisions pass their side, centered events (ring, bridge) keep the uniform flash | probe: left hit - before edge=false, after left band alpha 0.19 visible + uniform flash + -1 HEART [before](sprint-shots/c79-hurtedge-before.png) [after](sprint-shots/c79-hurtedge-after.png) | fast subset + test_game_feel 5/5 |
| 80 | Dec 11 13:27 | Low whooshes on slide start | Starting a slide now throws twin low air-rush streaks flanking Mochi (whoosh y_base parameter, feel-gated) so the slide's burst of speed reads | probe: slide started - before whooshes=0, after whooshes=6 flanking the player [before](sprint-shots/c80-slidewhoosh-before.png) [after](sprint-shots/c80-slidewhoosh-after.png) | fast subset 4/4 |
| 81 | Dec 11 13:37 | Bursts on jump-clear and limbo-clear | The two clear cues that only popped text now fire a small matching burst too (mint for +20 JUMP CLEAR, blue for LIMBO!), matching the juice of every other pickup | probe: staged low-hazard jump clear - before bursts=0 at payout, after bursts=1 with +20 pop and +20 jump bonus [before](sprint-shots/c81-clearburst-before.png) [after](sprint-shots/c81-clearburst-after.png) | fast subset 4/4 |
| 82 | Dec 11 13:47 | Burst on ring clears | Eclipse ring clears now fire a small purple burst with the +20 pop, matching the clear-cue juice from c81 | probe: staged ring clear - before bursts=0, after bursts=1 with pop and +20 jump bonus [before](sprint-shots/c82-ringburst-before.png) [after](sprint-shots/c82-ringburst-after.png) | fast subset 4/4 |
| 83 | Dec 11 13:57 | Creep flush on near-catch | The shadow-creep screen darkener now flushes red and pulses (steady red under light mode) once the shadow is within 6m, matching the HUD's "TOO CLOSE!" text | probe: gap 5.0 - before modulate (1,1,1), after (1.0,0.74,0.6) red flush [before](sprint-shots/c83-creep-flush-before.png) [after](sprint-shots/c83-creep-flush-after.png) | full 103-suite 103/103 |
| 84 | Dec 11 14:08 | Score count-up on the run-complete screen | The beat screen now ticks the points line up from 0 to the final score over ~1s with an ease-out (final value instantly under reduced motion/light mode or a 0 score) - the payoff screen lands with a beat | probe: score 320 - start "0 points", t=0.5 "240 points", t=1.0 lands exactly on 320 and stops; before: 320 instantly [before](sprint-shots/c84-countup-before.png) [mid](sprint-shots/c84-countup-mid.png) [final](sprint-shots/c84-countup-final.png) | fast subset 4/4 |
| 85 | Dec 11 14:20 | Stats popup shows RECENT RUNS | THIS BROWSER STATS now lists the last 5 recorded attempts (mode, pts/m/treats/s) right under the totals - the history was tracked but never shown; also fixes a c84 defect where RETRY mid-count-up left the animation writing into the new run | probe: seeded 3-run history - before no history block, after "RECENT RUNS CLASSIC 777 pts..." at the top [before](sprint-shots/c85-recentruns-before.png) [after](sprint-shots/c85-recentruns-after.png) | full 103-suite 103/103 |
| 86 | Dec 11 14:28 | 250m goal leg announces itself | Distance milestones land at 100/200/300m, so the 250m gold-goal leg completed silently; crossing it with treats short now pops "250M DONE!" plus a status line with the treats still needed (no double-up when both legs land together - the gold celebration owns that moment) | probe: 249m/4 treats -> 264m - before feedback="", after "250M DONE - 6 TREATS TO GO" + pop; edge 249m/10 treats -> goal=true, no double callout [before](sprint-shots/c86-distgoal-before.png) [after](sprint-shots/c86-distgoal-after.png) | fast subset 4/4 |
| 87 | Dec 11 14:40 | Magnet bar flashes hot as the window closes | The 3s magnet window drained silently; its bar now pulses hot orange in the last second (steady warm under light mode), mirroring the chain payoff warning (c68) so "vacuum now" reads at a glance | probe: magnet_time 0.5 vs 2.0 - before calm cyan (0.62,0.91,1.0) at both, after hot orange (1.0,0.36,0.24) at 0.5s and calm cyan unchanged at 2.0s [before](sprint-shots/c87-magnetbar-before.png) [after](sprint-shots/c87-magnetbar-after.png) | fast subset 4/4 |
| 88 | Dec 11 14:49 | Runs fade in on start | The world popped in instantly on run start/retry; it now fades in over ~0.35s via a dedicated overlay (feel-gated; show_beat cancels it, shared dimmer untouched) | probe: start_level -> fade_t=0.35, mid-fade alpha 0.52, settled visible=false; before: no fade [before](sprint-shots/c88-runfade-before.png) [mid-fade](sprint-shots/c88-runfade-mid.png) | fast subset 4/4 |
| 89 | Dec 11 14:58 | Mode picker names a cleared daily | The DAILY entry now reads "DAILY - done today (best N)" once todays ritual is complete - the picker named records (c75) but not todays state | probe: daily_last_date=today - before "DAILY - best 210", after "DAILY - done today (best 210)"; stale date leaves the label unchanged [before](sprint-shots/c89-dailylabel-before.png) [after](sprint-shots/c89-dailylabel-after.png) | fast subset 4/4 |
| 90 | Dec 11 15:10 | Chase HUD shows hearts | Chase hits cost hearts and end the run at 0, but the count was only visible as a passing "-1 HEART" pop; the HUD now reads "Shadow 7.5m - 2 HEARTS" (display only; story HUD already named hearts) | probe: staged chase run - before "Shadow 7.5m", after "Shadow 7.5m - 2 HEARTS"; singular "1 HEART" [before](sprint-shots/c90-chasehearts-before.png) [after](sprint-shots/c90-chasehearts-after.png) | full 103-suite 103/103 |
| 91 | Dec 11 15:18 | Low-hearts HUD warning reaches chase | The c12 warm-red pulse at 1 heart was gated to story/mission because only they showed hearts; chase shows them now (c90), so the warning applies there too (endless modes never reach it - one hit ends those runs) | probe: chase at 1 heart - before hud white (1,1,1), after warm red (1.0,0.82,0.82) pulsing; 3 hearts stays white [before](sprint-shots/c91-chasewarn-before.png) [after](sprint-shots/c91-chasewarn-after.png) | fast subset 4/4 |
| 92 | Dec 11 15:29 | Daily clear earns the gold flash | The daily ritual payoff went straight to a plain beat screen; it now fires the c58 gold beat-screen flash (extracted into flash_gold_beat, shared with the new-best moment) | probe: 298m -> 300m daily - before no flash, after flash alpha 0.23 fading over the beat screen [before](sprint-shots/c92-dailyflash-before.png) [after](sprint-shots/c92-dailyflash-after.png) | fast subset 4/4 |
| 93 | Dec 11 15:38 | Mission complete earns the gold flash | The mission payoff (guardian calmed) landed on a plain beat screen; it now fires the gold flash via the shared flash_gold_beat (c92) - suppressed under light/reduced motion; new-best path re-verified after the refactor | probe: end_finale - before flash none, after flash_t 0.6 visible; light mode 0.0; new-best still flashes [before](sprint-shots/c93-missionflash-before.png) [after](sprint-shots/c93-missionflash-after.png) | fast subset 4/4 |
| 94 | Dec 11 15:51 | Death advice names the killing hazard | Every endless death said "Jump low blocks. Dodge tall blocks." - the beat screen now names the actual remedy: "Slide under blue arches." (beam), "Jump low blocks." (low), "Dodge tall blocks." (tall), "Jump the collapsing bridge.", "Jump the shadow bar." (ring) | probe: beam death - before generic, after "Slide under blue arches."; low death - "Jump low blocks." [before](sprint-shots/c94-deathadvice-before.png) [after](sprint-shots/c94-deathadvice-after.png) | full 103-suite 103/103 |
| 95 | Dec 11 15:58 | Shield-save message actually displays | "SHIELD SAVED YOU" was written to status_label directly, but update_hud recomputes that label every frame from the feedback precedence - the save text never rendered. Routed through pickup_feedback (1.2s) | probe: shield absorb, 12 frames later - before status="", after "SHIELD SAVED YOU" [before](sprint-shots/c95-shieldsave-before.png) [after](sprint-shots/c95-shieldsave-after.png) | fast subset 4/4 |
| 96 | Dec 11 16:10 | Relief beat when the shadow is pushed back | A treat clearing the TOO CLOSE! window (gap 6m) was only inferable from the HUD number; it now shows "BREATHING ROOM" in the status line with a mint burst. First pass used a world pop, which overflowed the 390px portrait (long strings at z=0 always do) - reworked to the status label, the pattern from c95 | probe: gap 5.5 + treat -> 6.8 - before pops ["+50"], after status "BREATHING ROOM" + burst [before](sprint-shots/c96-breathing-before.png) [after](sprint-shots/c96-breathing-after.png) | fast subset 4/4 |
| 97 | Dec 11 16:35 | Near-miss streak callout | Back-to-back near misses each paid +15 with the same flat line, so a hot streak of close calls went unnoticed; consecutive ones inside 4s now escalate the status text (x2, x3...). Score untouched (balance). Probe: streak 1->2->3, 6s gap resets to 1, hurt resets to 0 | probe + shot: status line reads "+15 NEAR MISS" vs "+15 NEAR MISS x2" [before](sprint-shots/c97-nmstreak-before.png) [after](sprint-shots/c97-nmstreak-after.png) | full suite 103/103 |
| 98 | Dec 11 16:45 | Distance and treats join the beat-screen count-up | The c84 count-up ticked the points line while distance and treats sat at their finals, which read as half-finished; all three now tick together on the same eased curve. Probe at the same mid-count frame: "1283 points / 423m / 17 treats" -> "1283 points / 295m / 12 treats" | shot at count t=0.45s [before](sprint-shots/c98-beatcount-before.png) [after](sprint-shots/c98-beatcount-after.png) | fast subset 4/4 |
| 99 | Dec 11 16:55 | Magnet expiry names itself | The 3s magnet window ended silently - the aura ring vanished and the pull radius snapped back with no cue; the status line now reads "MAGNET FADED" for 0.9s (the c87 hot flash still warns it is closing). Probe: fires exactly once at expiry, time 0.87s left at capture | shot at expiry: status "" -> "MAGNET FADED" [before](sprint-shots/c99-magnetfade-before.png) [after](sprint-shots/c99-magnetfade-after.png) | fast subset 4/4 |
| 100 | Dec 11 17:05 | Guardian wavering callout | The guardian fight (story L5 / mission phase 3) had no mid-fight beat - hits read as a bare counter until the finale; the hit that crosses half health now reads "HIT! Guardian N / M - WAVERING!" once per fight. Probe: hp 2 no waver, hp 1 wavers once, flag resets per run | shot: status "HIT! Guardian 1 / 3" -> "... - WAVERING!" [before](sprint-shots/c100-waver-before.png) [after](sprint-shots/c100-waver-after.png) | fast subset 4/4 |
| 101 | Dec 11 17:15 | Treat shower callout | A magnet pull landing 3+ treats in one frame read as a stack of identical +50 pops; the third same-frame treat now sets "TREAT SHOWER!" in the status line (1.2s). First pass used a world pop and overflowed the 390px portrait (13 chars at fixed font 72) - reworked to the status label, the c96 pattern. Probe: 2 same-frame no shower, 3 same-frame shower fires | shot: status "MAGNET 3.0s" -> "TREAT SHOWER!" [before](sprint-shots/c101-shower-before.png) [after](sprint-shots/c101-shower-after.png) | full suite 103/103 |
| 102 | Dec 11 17:25 | Shield re-pickup named honestly | A second shield pickup with one already held popped "SHIELD UP" again, implying an effect that did not happen; it now reads "SHIELD HELD". Probe: first pickup "SHIELD UP", second "SHIELD HELD", shield stays up | shot of the second pickup [before](sprint-shots/c102-shieldheld-before.png) [after](sprint-shots/c102-shieldheld-after.png) | fast subset 4/4 |
| 103 | Dec 11 17:35 | Near-best encouragement | A run ending just short of the best showed the same flat "Best N" as any miss; within 10% under it now reads "Best N - only X pts short!". Probe: close miss names the gap, far miss stays plain, new best unchanged | beat card shot [before](sprint-shots/c103-soclose-before.png) [after](sprint-shots/c103-soclose-after.png) | fast subset 4/4 | 100th [improve] commit of Dec 11 |
| 104 | Dec 11 17:50 | Playtime reads as h/m | The stats popup totals line printed raw seconds ("5432 seconds tracked by engine"), which gets less readable every day; it now formats as h/m, and per-mode "Longest time" uses the same formatter. Probe: 45->"45s", 754->"12m 34s", 5432->"1h 30m", 90000->"25h 00m" | popup shot [before](sprint-shots/c104-playtime-before.png) [after](sprint-shots/c104-playtime-after.png) | fast subset 4/4 |
| 105 | Dec 11 18:00 | TOP SPEED callout | Easy (cap 23) and hard (cap 38) hit their speed caps silently - the FASTER! milestones stop at 20/32; the cap now pops "TOP SPEED!" once per run (normal untouched: its cap is the 32 milestone). Probe: easy/hard cap fires once, normal none. Caps unchanged (balance) | shot at the easy cap; stacked FASTER! is a staging artifact of jumping straight to 22.99 [before](sprint-shots/c105-topspeed-before.png) [after](sprint-shots/c105-topspeed-after.png) | fast subset 4/4 |
| 106 | Dec 11 18:10 | Daily streak counter | The daily ritual reset silently each day - coming back on consecutive days earned nothing; stats now carry daily_streak (+1 when the last clear was yesterday, reset to 1 on a gap, untouched on a same-day re-clear) and the picker names it at 2+. Found and fixed en route: Godot 4 get_date_dict_from_system() ignores a passed timestamp, so the first date_days_ago returned today; fixed with a local-today UTC round-trip. Probe: continue 2->3, gap ->1, same-day re-clear unchanged | picker shot [before](sprint-shots/c106-streak-before.png) [after](sprint-shots/c106-streak-after.png) | full suite 103/103 |
| 107 | Dec 11 18:20 | Mission phase labels | Mission phases 0-1 showed only an unlabeled purple bar; the progress line now reads "GATHER MOCHI: n / 6" in phase 0 and "THE GUARDIAN WAKES IN Ns" as the 18s wait counts down (display only - the 18s phase length is untouched). Probe: phase 0 "GATHER MOCHI: 3 / 6", phase 1 at 13.2s "WAKES IN 5s" | shot mid-phase-1 [before](sprint-shots/c107-missionlabel-before.png) [after](sprint-shots/c107-missionlabel-after.png) | fast subset 4/4 |
| 108 | Dec 11 18:30 | Chase three-hits beat message | A chase run ending on three hits showed the generic "Three hits ended this journey. Try a new route." - the mode and its key coupling (each hit pulls the shadow 4.5m closer) went untaught; the chase branch now names both, mission keeps the generic line. Probe: chase new text, mission unchanged | beat card shot [before](sprint-shots/c108-chasebeat-before.png) [after](sprint-shots/c108-chasebeat-after.png) | fast subset 4/4 |
| 109 | Dec 11 18:40 | Level-aware checkpoint advice | The story checkpoint screen advised "Jump low hazards, dodge tall ones, slide under arches." on every level - wrong for the bridge (L3), shadow chase (L4) and guardian fight (L5); advice now matches the level, same spirit as the c94 endless fix. Probe: L1 default, L3 bridge, L4 comet/shadow, L5 bolts/rings | L5 checkpoint card [before](sprint-shots/c109-checkpointadvice-before.png) [after](sprint-shots/c109-checkpointadvice-after.png) | fast subset 4/4 |
| 110 | stats popup: export buttons now confirm what was saved (or that it failed) | Export feedback | EXPORT JSON/CSV previously gave no feedback. export_stats() now returns bool; a status line under the buttons reads "Exported neon-rush-stats.<ext> - check downloads" or "Export failed - storage unavailable". | full suite 103/103; probe press -> status text; before/after shots (status line appears) |
| 111 | Dec 11 18:51 | Mode-aware pause summary | The pause screen named endless "pts / m / treats" on every mode - meaningless on story (hearts, bridge, dew drive it), mission and chase. Story now reads "Level 3 / 6 Cinnamon Grove - Hearts 2 - Bridge 3 / 5 - Dew 1", mission names phase/mochi/hearts, chase adds hearts and the shadow gap; endless modes keep pts/m/treats. Display only, no gameplay numbers. | probe: staged story pause prints the level-aware line, old HEAD prints "12 pts - 34m - 2 treats"; before/after shots; fast subset 4/4 (full 103/103 at 18:42) |
| 112 | Dec 11 19:01 | Daily ritual start hint | DAILY opened with the generic endless hint "Jump low blocks... Three treats build a magnet chain." - nothing about the ritual. The banner now reads "Same layout all day - reach 300m to clear today's ritual." (goal from DAILY_GOAL, not a literal). | probe: staged daily start prints the ritual line, old HEAD prints the generic hint; before/after shots; fast subset 4/4 (full 103/103 at 18:42) |
| 113 | Dec 11 19:12 | First-run endless HUD line | A first-ever endless run showed "Best 0 - 0m" - an empty record slot, not a goal. With no recorded best the HUD chip now reads "First run - set a record!"; any recorded best keeps "Best N - Nm". Display only. | probe: stats wiped, classic run HUD prints "First run - set a record!", old HEAD prints "Best 0 - 0m"; before/after HUD shots; fast subset 4/4 (full 103/103 at 18:42) |
| 114 | Dec 11 19:23 | Daily re-run banner after clearing | With the ritual already cleared today (picker says "done today", c89), a re-run still opened with "reach 300m to clear today's ritual" - asking for what is already done. The banner now reads "Ritual cleared today - enjoy a free run on today's layout."; the un-cleared path keeps the c112 hint. | probe: daily_last_date staged to today prints the free-run line, old HEAD prints the clear-hint; before/after shots; fast subset 4/4 (full 103/103 at 18:42) |
| 115 | Dec 11 19:37 | Mission three-hits end message | A mission ending on three hits got the generic "Three hits ended this journey. Try a new route." - story (c109) and chase (c108) already named the mode and taught its rhythm. Mission now reads "Three hits ended the mission. Dodge while the shield is closed; fire when it glows green." (Also scouted a sound-button label sync this cycle and reverted it: load_options forces sound off each session, so the label was already correct - no non-improvement committed.) | probe: staged mission hit at 1 heart prints the mission line, old HEAD prints the generic line; before/after shots; full suite 103/103 |
| 116 | Dec 11 19:57 | Guardian-fight pause summary | The c111 pause summary showed "Dew 1" on the palace level and "Mochi" in mission phase 3 - irrelevant during the guardian fight. Pausing mid-fight now reads "Guardian 3 / 3 - Hearts 2", the state that matters; other levels/phases keep the c111 lines. | probe: staged story L5 fight pause prints guardian HP, old HEAD prints the dew line; before/after shots; fast subset 4/4 (full 103/103 at 19:37) |
| 117 | Dec 11 20:11 | Endless runs record why they ended | Story history rows carry an outcome ("checkpoint retry", "reunion"); endless rows stored only numbers, so RECENT RUNS never said why a run ended. record_endless_attempt now takes the finish reason: finish_run passes its reason (remedy line, "Daily ritual cleared...", chase/mission enders), discards record "discarded" / "discarded for restart", and the history table shows it like story's. CSV outcome column picks it up automatically. | probe: staged classic finish_run stores outcome "Jump low blocks.", old HEAD stores none; before/after shots of the history table; fast subset 4/4 (full 103/103 at 19:37) |
| 118 | Dec 11 20:22 | Stats average plural agreement | The history table header read "Shown average (1 runs)" with a single saved run. Now "1 run" / "N runs". | probe: shown_average prints "1 run" / "2 runs", old HEAD prints "1 runs"; before/after shots of the history header; fast subset 4/4 (full 103/103 at 19:37) |
| 119 | Dec 11 20:42 | First-run beat names the first record | A first-ever endless run closed with a bare "Best N" - the (NEW BEST) tag intentionally skips first runs (c20), leaving the moment flat. The beat now reads "Best N - first record!" when there was no prior best and the run scored. Near-best (c103) and NEW BEST paths unchanged. | probe: fresh stats, finish_run prints "Best 33 - first record!", old HEAD prints "Best 33"; before/after shots; full suite 103/103 |
| 120 | Dec 11 20:48 | History rows format playtime | The history table and shown-average line printed raw seconds ("95s") while the records section formats playtime as h/m (c104). Both now use fmt_playtime ("1m 35s"); sub-minute rows unchanged. | probe: 95s staged run prints "1m 35s" in row and average, old HEAD prints "95s"; before/after shots; fast subset 4/4 (full 103/103 at 20:42) |
| 121 | Dec 11 21:14 | History rows show friendly run dates | Each history row printed the raw save timestamp ("2026-12-11T18:20:00"). Rows now read "today" / "yesterday" / "N days ago" (under a week) or the plain date ("2026-12-01") beyond that; empty stays empty. Raw timestamps kept in the CSV export. | probe: staged rows at 0/1/3/10 days + empty print "today"/"yesterday"/"3 days ago"/"2026-12-01"/"" on new HEAD vs raw datetimes on d33bbf1; before/after shots; fast subset 4/4 (full 103/103 at 20:42) |
| 122 | Dec 11 21:29 | Keep endless-run outcomes after relaunch | Saved run-end reasons disappeared from Recent Runs when local or browser stats were read back. Preserve the recorded text; legacy rows without a reason stay unchanged. | Improved: the new restore assertion fails on 67f719f and passes with the fix; CSV test passed; full 103/103 passed. | 4de1849 |
| 123 | Dec 11 21:38 | Wrap long history reasons on mobile | A saved Mission reason pushed the whole stats list past the right edge. The history label now wraps to the panel width. | Improved: 390px rendered before/after in docs/sprint-shots/c123-history-wrap-{before,after}.png; label 591px to 334px, horizontal scrollbar gone, whole reason and controls visible. Fast 4/4; last full 103/103 at 21:29. | 3a9cad6 |
| 124 | Dec 11 21:50 | Accurate stats export feedback | Desktop used to say to check Downloads even though it wrote to the game data folder. Now it names the correct folder; web confirms the download request without claiming completion. Text wraps inside the panel. | Improved: native JSON button writes the file before and after; 390px screenshots docs/sprint-shots/c124-export-status-{before,after}.png show corrected feedback. Fast and export suites 6/6; web copy not tested in a live browser. | 1a0850d |
| 125 | Dec 11 22:03 | Explain empty history filters | An empty Mission filter said no runs were saved even when Classic runs were present. Name the selected mode and point players back to All modes; truly empty history keeps the original message. | Improved: 390px before/after in docs/sprint-shots/c125-history-filter-{before,after}.png; probe confirmed All modes restores the Classic row. Fast 4/4; full 103/103 at 21:29. | 91bdf6a |
| 126 | Dec 11 22:20 | Show actual history counts | Replace the static last-20 heading with the shown count and number of saved or matching runs. This tells players when the five-row view hides more matches. | Improved: staged 12 saved and 8 matching; 5 of 12 unfiltered, 5 of 8 filtered, 8 of 8 expanded. 390px before/after in docs/sprint-shots/c126-history-count-{before,after}.png; full 103/103 at 22:20. | a0022a2 |
| 127 | Dec 11 22:29 | Make the history toggle match the filter | Hide the toggle when five or fewer runs match and show the actual count otherwise. | Improved: 390px before/after in docs/sprint-shots/c127-history-limit-{before,after}.png; probe verified hidden at 4, Show all 7 at 7, and all 7 rows after toggling. Fast 4/4; full 103/103 at 22:20. | d77b982 |
| 128 | Dec 11 22:42 | Keep future-dated history honest | A future date due to a changed device clock was mislabeled today. Keep the calendar date and validate dates before conversion; ordinary relative dates are unchanged. | Improved: 390px pair docs/sprint-shots/c128-history-future-date-{before,after}.png; tomorrow showed today before, Dec 12 after; today/yesterday and leap day retained; invalid dates no longer trigger an engine error. Fast 4/4; full 103/103 at 22:20. | 4b87193 |
| 129 | Dec 11 23:07 | Readable recent-run durations | Bring the top-of-panel summary in line with full history and records; keep each duration together if the row wraps. | Improved: 390px pair docs/sprint-shots/c129-recent-time-{before,after}.png; 155s to 2m 35s, 3715s to 1h 01m kept together, 42s unchanged. Fast 4/4; full 103/103 at 22:20. | 264335a |
| 130 | Dec 11 23:25 | Jump from recent runs to full history | Add a 44px shortcut beneath Recent Runs, only when runs exist. It scrolls to the history and focuses the mode filter for keyboard users. | Improved: before, shortcut and destination in docs/sprint-shots/c130-history-jump-*.png; staged activation moved scroll to 1373 and focused History: all modes. Full 103/103. | b16a4d3 |
| 131 | Dec 11 23:34 | Keep focused popup controls visible | Keyboard focus could move off-screen in long popups, leaving no visible focused control. Popup scrolling now follows focus. | Improved: 390px pair docs/sprint-shots/c131-popup-focus-{before,after}.png; identical filter focus at scroll 0 and off-screen before, scroll 955 and fully visible after. Fast 4/4; full 103/103 at 23:25. | f319a90 |
| 132 | Dec 11 23:47 | Add a return shortcut after run history | Players who scroll to the end of full history can return to the panel title and Close control in one action. | Improved: 390px before/after in docs/sprint-shots/c132-back-to-top-{before,after}.png; activation moved scroll 1426 to 0 and focused Close. Fast 4/4; full 103/103 at 23:25. | 99c74ca |
| 133 | Dec 12 00:04 | Restore the Daily clear and streak | Saved Daily date and streak were dropped by the stats loader. Read them back so the mode picker still says done today and displays the streak after relaunch. | Improved: test_browser_save fails on dab9dcf and passes after the fix, including exact picker text and rejection of malformed metadata. Daily ritual suite passed; full 103/103. | 0094744 |
| 134 | Dec 12 00:14 | Hide expired Daily streaks | The mode picker now shows the streak only when the last clear was today or yesterday, so a missed day does not leave a stale streak on the menu. | Improved: today and yesterday retain 3 day streak, two days ago no longer shows it. Rendered pair docs/sprint-shots/c134-daily-streak-{before,after}.png; fast 5/5; full 103/103 at 00:04. | 2741026 |
| 135 | Dec 12 00:30 | Correct the Daily replay promise | The opening banner called a replay a free run even though it still ends at the same goal. It now names the same 300m route. | Improved: first-run banner unchanged, replay names the actual distance. Rendered pair docs/sprint-shots/c135-daily-replay-{before,after}.png; fast plus Daily 5/5. | c7546d3 |
| 136 | Dec 12 00:43 | Give the Daily clear its own results title | The result card now leads with DAILY RITUAL CLEARED when the player crosses the goal. Failed attempts retain the generic title, and history text stays the same. | Improved: 390px pair docs/sprint-shots/c136-daily-title-{before,after}.png, probe measured clear and failure titles and unchanged history; fast plus Daily 5/5. | 0e801fd |
| 137 | Dec 12 01:00 | Format the run result duration | The end card now uses the same minute/hour display as history. Score count-up keeps the same duration, and recorded seconds are unchanged. | Improved: 155s to 2m 35s at both start and finish of the score count-up, 155 stored in both. 390px rendered pair docs/sprint-shots/c137-result-time-{before,after}.png; full 103/103. | 695aa67 |

- **138 · 2afb113** · Format the live HUD timer in Story, Mission and other modes. Classic at 390×844: 155s → 2m 35s, with space beside Pause; a 3,715-second probe still shows live seconds (61m 55s). Fast regression: 4/4. [Before](sprint-shots/c138-hud-time-before.png) · [After](sprint-shots/c138-hud-time-after.png).

- **139 · e5f6064** · Show Daily Ritual progress against its goal on pause. Improved: 150m alone became 150 / 300m in the 390px render, points and treats retained, and the Classic pause text matched exactly. Fast and Daily regression: 5/5. [Before](sprint-shots/c139-daily-pause-before.png) · [After](sprint-shots/c139-daily-pause-after.png).

- **140 · c58a68b** · Explain whether confirming discard restarts the attempt or returns to the main menu. Improved: distinct prompts fit at 390px instead of the generic wrapped warning. KEEP RUN resumed at the same 150m in both cases; fast regression 4/4. Menu [before](sprint-shots/c140-discard-menu-before.png) / [after](sprint-shots/c140-discard-menu-after.png); restart [before](sprint-shots/c140-discard-restart-before.png) / [after](sprint-shots/c140-discard-restart-after.png).

- **141 · f427d91** · Give the Daily HUD a day-specific status instead of encouraging a first-run record or showing an all-time best. Improved: 390px renders show the 300m goal until clear, then Cleared today on replay. Classic text unchanged; fast plus Daily regression 5/5. First try [before](sprint-shots/c141-daily-hud-first-before.png) / [after](sprint-shots/c141-daily-hud-first-after.png); replay [before](sprint-shots/c141-daily-hud-cleared-before.png) / [after](sprint-shots/c141-daily-hud-cleared-after.png).

- **142 · 6ddd172** · Replace the all-time best line on Daily results with distance short of the goal or the clear distance. Improved: staged 280m attempt shows 20m short; a clear shows 300m reached, both throughout score count-up. [Failed before](sprint-shots/c142-daily-result-failed-before.png) / [after](sprint-shots/c142-daily-result-failed-after.png); [clear before](sprint-shots/c142-daily-result-clear-before.png) / [after](sprint-shots/c142-daily-result-clear-after.png). Full 103/103: retained the best-score/distance check on a regular mode, changed the stale Daily HUD expectation from c141 to test yesterday versus today, and added both Daily result cases.

- **143 · a8ebf4c** · Hide the in-run bar and strip backing immediately on pause or a results screen. Improved: the stray Daily progress bar is gone from both 390px renders, and the pause guard verifies the meter returns during play. Fast plus pause guard 5/5; full 103/103 at c142. Pause [before](sprint-shots/c143-live-meter-pause-before.png) / [after](sprint-shots/c143-live-meter-pause-after.png); results [before](sprint-shots/c143-live-meter-beat-before.png) / [after](sprint-shots/c143-live-meter-beat-after.png).

- **144 · 665ad02** · Daily results distinguish RETRY DAILY before clear and REPLAY DAILY afterward. Improved: both labels fit at 390px, and activating either still started Daily at 0m. Fast plus Daily and stats-in-play tests 6/6. Failed [before](sprint-shots/c144-daily-retry-failed-before.png) / [after](sprint-shots/c144-daily-retry-failed-after.png); clear [before](sprint-shots/c144-daily-retry-clear-before.png) / [after](sprint-shots/c144-daily-retry-clear-after.png).

- **145 · a1c7641** · Leave zero-value bonuses off the results. Improved: 390px render drops the all-zero bonus row, with the same 1,900 total and 1,300 distance + 600 treats. Tests cover no bonuses, one earned bonus, and all three. Fast plus near miss and stats-in-play 6/6. [Before](sprint-shots/c145-score-bonus-before.png) / [after](sprint-shots/c145-score-bonus-after.png).

- **146 · b12fa4f** · Give the text-only results a fitted backdrop at portrait heights. Improved: at 390×844 the backing covers the score breakdown without reaching the buttons, replacing the stale in-run strip. Retry stayed in Daily. The 844×500 check exposed an existing compact score-line overlap; deferred to a separate layout fix. Fast plus opening card and stats-in-play 6/6. [Before](sprint-shots/c146-results-backing-before.png) / [after](sprint-shots/c146-results-backing-after.png).

- **147 · 82558eb** · Keep the full score breakdown visible on short landscape results. Improved: the action moved from y=155 to y=179 at 844×500, all seven text lines and all buttons fit, and Retry still starts Daily. Full regression 103/103 distinct suites after retrying resource-contended runs at lower concurrency; frame-budget and difficulty-matrix suites passed in isolation. [Before](sprint-shots/c147-compact-results-before.png) / [after](sprint-shots/c147-compact-results-after.png).

- **148 · 7e2df83** · Use the right singular or plural in the score summary. Improved: at 390×844 a run with one treat says 1 treat instead of 1 treats; 150 points stays plural. A full-motion probe counted from 0 to 150 with the same formatter, and Retry still starts Daily. Fast plus Daily and stats-in-play 6/6; full 103/103 at c147. [Before](sprint-shots/c148-result-units-before.png) / [after](sprint-shots/c148-result-units-after.png).

- **149 · 4c71362** · Move the landscape pause summary above the action stack and fit its backing to the text. Improved: at 844×500 the Daily score and treats line is no longer covered by Resume, with buttons at the same position. The Classic summary remains unchanged, and pause/discard checks passed. Fast plus pause/discard regression 6/6; full 103/103 at c147. [Before](sprint-shots/c149-compact-pause-before.png) / [after](sprint-shots/c149-compact-pause-after.png).

- **150 · d7fcd7e** · Tell Story players that restart returns to the current level checkpoint, not the beginning of the journey. Improved: the prompt fits on two lines at 844×500 and the backing now fits the confirmation instead of the prior pause summary. The Classic restart copy is unchanged. Fast plus pause/discard 6/6, including actual Level 3 checkpoint restart. [Before](sprint-shots/c150-checkpoint-prompt-before.png) / [after](sprint-shots/c150-checkpoint-prompt-after.png).

- **151 · e1117d9** · Remove the overlapping live HUD while the short landscape pause card is visible. Improved: the 754×500 Story render shows one readable summary and unchanged controls; the HUD returns on resume, and the 390×844 check retained the HUD while paused and resumed. Fast plus HUD and pause 6/6. [Before](sprint-shots/c151-landscape-pause-hud-before.png) / [after](sprint-shots/c151-landscape-pause-hud-after.png).

- **152 · 12f72f9** · Give the Story level and progress their own lines on pause. Improved: at 754×500, the bridge count no longer wraps away from its label and all the same values remain visible. Full regression 103/103 distinct suites in smaller batches; difficulty matrix passed in isolation. [Before](sprint-shots/c152-story-pause-summary-before.png) / [after](sprint-shots/c152-story-pause-summary-after.png).

- **153 · 9f343cf** · Show the remaining Guardian wake timer when Mission is paused in phase two. Improved: at 754×500 a staged 13.2s run shows 5s remaining and 3 hearts instead of the completed 6 / 6 mochi goal. Same timer calculation as the live HUD; no balance change. Fast plus pause and HUD regression 6/6; full 103/103 at c152. [Before](sprint-shots/c153-mission-pause-before.png) / [after](sprint-shots/c153-mission-pause-after.png).

- **154 · b82faac** · Lead Chase pause with the danger state, then show score and distance. Improved: at 754×500 the Shadow gap stays with its label, 4.2m carries the same close warning as the live HUD, and the score line and controls still fit. Classic pause unchanged. Fast plus pause and HUD 6/6; full 103/103 at c152. [Before](sprint-shots/c154-chase-pause-before.png) / [after](sprint-shots/c154-chase-pause-after.png).

- **155 · 7651481** · On Shadow Comet, show the Shadow gap and hearts instead of Bridge/Dew. Improved: the 754×500 pause card shows a 4.2m warning with 2 hearts, retains the level title, and keeps the same controls. Shares the Chase label; Classic unchanged. Fast plus pause and HUD 6/6; full 103/103 at c152. [Before](sprint-shots/c155-comet-pause-before.png) / [after](sprint-shots/c155-comet-pause-after.png).

- **156 · 7ff5333** · Show what the Guardian is doing before players resume. Improved: at 754×500 the open shield adds a clear fire cue without losing the heart or Guardian counts. Probe checked closed, exhausted, and starlight states. Shared by Story and Mission; fast plus pause and Guardian HUD 6/6. Full 103/103 at c152. [Before](sprint-shots/c156-guardian-pause-before.png) / [after](sprint-shots/c156-guardian-pause-after.png).

- **157 · 8d73472** · Name a replayed Daily for what it is on pause. Improved: after today's Daily is cleared, a same-day replay pauses as "Daily replay: 150 / 300m" instead of "Daily Ritual", so the summary no longer implies the clear is still open; distance, points and treats logic are unchanged, and a first attempt still says Daily Ritual. Both labels fit at 754x500 with the same controls. Full regression 103/103 distinct suites, with difficulty matrix and game feel in isolation. [Before](sprint-shots/c157-daily-replay-pause-before.png) / [after](sprint-shots/c157-daily-replay-pause-after.png).

- **158 · b900523** · Name where a saved Story journey resumes on the mode picker. Improved: with a checkpoint at Level 3, the picker reads "STORY - Lv 3/6 Cinnamon Grove" instead of only a best score, and the refresh rides every checkpoint write plus launch so it never lags; a fresh journey and all other mode labels are unchanged. The first wording (55 chars) pushed the whole menu off a 390px portrait screen in capture - caught on inspection and shortened to 29; the final 390x844 render matches the before layout. Fast plus browser-save and stats 9/9; full 103/103 at c157. [Before](sprint-shots/c158-story-resume-picker-before.png) / [after](sprint-shots/c158-story-resume-picker-after.png).

- **159 · 3a31654** · Name a failed mission on the results title. Improved: a mission ending with the Guardian alive read "RUN COMPLETE" over a body that says the mission ended - the title now reads MISSION FAILED, while MISSION COMPLETE still needs the boss down (probe-checked both) and endless/daily/story titles are unchanged. The 390x844 render matches the before layout line for line. Also brought tools/w26_flow_probe.gd up to date: S8 expects the new title, and S2 now checks pickup_feedback (stale since c95 routed the shield-save text there; failed identically on baseline). Fast plus daily/retry/opening-card 9/9; full 103/103 at c157. [Before](sprint-shots/c159-mission-failed-title-before.png) / [after](sprint-shots/c159-mission-failed-title-after.png).

- **160 · 906f70d** · Name the mode on the Mission and Chase retry buttons. Improved: a failed mission now offers RETRY MISSION and a chase crash RETRY CHASE, matching RETRY CHECKPOINT / RETRY DAILY; endless and daily labels are unchanged and both results screens fit exactly as before at 390x844. The new labels broke six suites' hardcoded "RETRY RUN" expectations - test_session_proxies even restarted completed missions instead of breaking, tripling its spawn counts; all six contracts updated to the new labels (story/endless assertions untouched), plus tools/w26_shadow_end_probe.gd. Full regression 103/103 distinct suites after the updates; difficulty data/matrix, session proxies and game feel passed in isolation. [Before](sprint-shots/c160-retry-mode-label-mission-before.png) / [after mission](sprint-shots/c160-retry-mode-label-mission-after.png) / [after chase](sprint-shots/c160-retry-mode-label-chase-after.png).

- **161 · 0a77567** · Name a cleared ritual when a Daily replay ends short. Improved: crashing at 180m on a same-day replay read "120m short of the ritual goal" though the goal was already cleared - the note now reads "Ritual already cleared today - replay reached 180m". A first attempt still says "120m short of the ritual goal" and the clear path is untouched. Both notes fit the 390x844 card (replay note wraps to two lines inside it). Fast plus daily regression 7/7; full 103/103 at c160. [Before](sprint-shots/c161-daily-replay-note-before.png) / [after](sprint-shots/c161-daily-replay-note-after.png).

- **162 · 0055419** · Document every mode and its goal in How to Play. Improved: the help popup covered controls, story and hazards but never said what CHASE, MISSION, DAILY or the gold goal are - a new MODES AND GOALS section names each mode's goal, the 250m + 10 treats gold unlock and the day streak. The 390x844 render shows the whole section inside the popup with the close button in place; test_how_to_play.gd now expects five sections and the new facts, and its five-size fit and focus checks pass. Fast plus help regression 7/7; full 103/103 at c160. [Before](sprint-shots/c162-help-modes-before.png) / [after](sprint-shots/c162-help-modes-after.png).

- **163 · 3c5094c** · Name the real start state on the menu button. Improved: a first-ever launch read "BEGIN / RESUME JOURNEY" and re-picking Story with a saved checkpoint read "START STORY" - the button now reads BEGIN JOURNEY when no checkpoint exists and RESUME JOURNEY when one does, across launch, the picker and the discard-to-menu path. Endless modes still read START CHASE etc. Both changed states fit the 390x844 menu exactly as before. Fast plus remember-mode/opening-card/retry regression 9/9; full 103/103 at c160. [Before](sprint-shots/c163-start-button-fresh-before.png) / [after](sprint-shots/c163-start-button-fresh-after.png) / [checkpoint before](sprint-shots/c163-start-button-checkpoint-before.png) / [checkpoint after](sprint-shots/c163-start-button-checkpoint-after.png).

- **164 · 26d74bd** · Name the day streak on the Daily clear beat. Improved: clearing the ritual on a third consecutive day read only "Ritual goal reached: 300m" - the streak it grew was only visible back on the picker; the note now reads "Ritual goal reached: 300m - 3 day streak" for streaks of two or more. A first clear is unchanged, and the replay and shortfall notes from c161 are untouched. The streak note fits on one line at 390x844. Full regression 103/103 distinct suites. [Before](sprint-shots/c164-streak-clear-note-before.png) / [after](sprint-shots/c164-streak-clear-note-after.png).

- **165 · 55fa585** · Show the last clear and day streak in the Daily stats record. Improved: the stats popup's DAILY section listed only score and distance records - the streak and last clear lived only on the picker and the clear beat; the record now adds "Last clear: today - 3 day streak" (friendly dates, streak named from two days). Other modes are unchanged and the popup still fits at 390x844. Fast plus stats/browser-save/csv 10/10; full 103/103 at c164. [Before](sprint-shots/c165-stats-daily-streak-before.png) / [after](sprint-shots/c165-stats-daily-streak-after.png).

- **166 · 2a4dbc0** · Name the shadow in the Chase start banner. Improved: Chase opened with "Collect light, avoid hits" and never said what chases you - the Shadow HUD line was an unexplained number to a new player. The banner now reads "The shadow closes in - collect light, avoid hits. Slide under blue arches." and fills the same two-line banner space at 390x844 with the HUD and goal strip unchanged. Fast plus story-voice/hud-telemetry regression 8/8; full 103/103 at c164. [Before](sprint-shots/c166-chase-hint-before.png) / [after](sprint-shots/c166-chase-hint-after.png).

- **167 · bc32964** · Show gold-goal progress on the endless pause card. Improved: pausing a CHILL/CLASSIC/RUSH run showed points, distance and treats but not the run's objective - the card now adds "Gold: 21 / 250m - 0 / 10 treats" (or "Gold goal met!"), mirroring the live goal strip. Story, mission, chase and daily cards are untouched. Verified fit at 1280x720, 844x390 (compact landscape, card refits above the action stack) and 390x844 (portrait, live HUD intact). Fast plus pause/retry/hud regression 8/8; full 103/103 at c164. [Before](sprint-shots/c167-pause-gold-before.png) / [after](sprint-shots/c167-pause-gold-after.png) / [portrait after](sprint-shots/c167-pause-gold-portrait-after.png).

- **168 · da7c429** · Show gold-goal progress on the Chase pause card. Improved: Chase runs the same 250m + 10 treats gold goal as the other endless modes, but its pause card showed only the shadow, hearts and raw stats - it now adds "Gold: 20 / 250m - 0 / 10 treats" (or "Gold goal met!") after the stats line, keeping the c154 shadow-first order. Story, mission, daily and endless cards are untouched. Fit verified at 844x390 and 390x844. Fast plus pause/retry/hud regression 8/8; full 103/103 at c164. [Before](sprint-shots/c168-chase-pause-gold-before.png) / [after](sprint-shots/c168-chase-pause-gold-after.png).

- **169 · 0ad29b5** · Say how CHILL, CLASSIC and RUSH differ in How to Play. Improved: the MODES AND GOALS section (c162) grouped the three endless modes without saying what separates them - it now reads "CHILL gentle, CLASSIC standard, RUSH fast" (start speeds 10/14/19, caps 23/32/38, unchanged). The section fits the 390x844 popup as before. Full regression 103/103 distinct suites. [After](sprint-shots/c169-help-diff-after.png) (before: c162 shot).

## Cycle 170 - story death beat names kept bridge pieces (ceda880)
- What: the "silver bell" retry beat said "Your bridge pieces are safe" even when dying on Story Level 1 with zero pieces. It now says "No bridge pieces to lose yet." at zero pieces and "N of 5 bridge pieces safe." otherwise (count from pieces.size()).
- Why: a reassurance about pieces you don't have reads as a bug on the first level; naming the count makes the checkpoint promise concrete on later levels.
- Evidence: tools/w26_c170_bell.gd stages story level/pieces/hearts and calls hurt(); captures at 390x844 before/after for level 1 (pieces 0) and level 4 (pieces 3). Before: "Your bridge pieces are safe." at both. After: "No bridge pieces to lose yet." / "3 of 5 bridge pieces safe." Beat panel inspected at 390x844: text wraps inside the panel, no overflow.
- Validation: fast subset (test_campaign, test_comfort_options, test_guardian_inflight_hud, test_pause_guard, test_session_proxies, test_systems) + test_story_voice green. Note: test_comfort_options fails standalone in a portrait window on both baseline 59bbcbe and this tree (cluster-left assertion is viewport-width dependent); green under the wide window used by the hourly full runs. Full 103-suite run next due ~09:15 SGT.

## Cycle 171 - treat leg of the gold goal names meters left (898343a)
- What: when the 10-treat leg of the endless gold goal lands first, pickup feedback now reads "10 TREATS DONE - NM TO GO", mirroring the distance leg's "250M DONE - N TREATS TO GO". Skipped when the 250m leg is already done (gold celebration owns that moment).
- Why: the treat leg's payoff pop ("TREAT GOAL!") left the remaining objective unsaid; the distance leg already narrates its remainder.
- Evidence: probe tools/w26_c171_treatleg.gd (10th treat at 180m): before -> feedback empty; after -> "10 TREATS DONE - 70M TO GO". Guard case at 260m: gold fires, no "TO GO" line, identical to baseline.
- Also this cycle: an endless start-banner change naming the gold goal was REVERTED uncommitted - the longer banner wrapped to a third line clipped by the live goal strip at 390x844, and the strip already shows the goal (evidence /tmp/c171-after.png inspected).
- Validation: fast subset (6 suites) green under the wide window; display-only change in the pickup path, full 103-suite run still due at ~09:15 SGT.

## Cycle 172 - mission phase shifts named in text (067c030)
- What: the mission's phase transitions ("THE SKY SHIFTS" at the frost moon, "THE GUARDIAN WAKES" at the boss) were announced only by feel-gated score pops. Both now also set pickup feedback, so reduced-motion and light-quality players get the same announcement in text.
- Why: information parity - a world palette swap and a boss spawn are load-bearing events, and the only announcement vanished exactly for players who asked for fewer effects.
- Evidence: probe tools/w26_c172_phases.gd with light mode on: baseline -> phase advances with empty feedback; after -> "THE SKY SHIFTS" then "THE GUARDIAN WAKES".
- Also this cycle: a mid-run "NEW BEST SCORE!" pop was REVERTED uncommitted - c18 already flashes "NEW BEST!" on crossing the stored best (scripts/main.gd check pinned by test_stats_in_play). Duplicate, caught by grep before commit.
- Validation: fast subset (6 suites) green, 0 errors; display-only text-channel change. Full 103-suite run due ~09:15 SGT.

## Cycle 173 - stats record completed journeys (ea6a10a)
- What: the story stats record counted level attempts only; it now also counts reunions and shows "Journeys completed: N" in the stats popup once N > 0. Save/load whitelist learned the "reunions" metric.
- Why: finishing the whole journey is the story's payoff and left no mark in the player's own stats.
- Evidence: probe tools/w26_c173_reunions.gd - two reunion attempts + one bell: reunions=2, runs=3, record text gains "Journeys completed: 2"; empty record unchanged (keeps the test_stats_labels pinned format); save/load round trip preserves the count (LOADED_REUNIONS=2).
- Also this cycle: a mission phase-1 HUD countdown was REVERTED uncommitted - the live goal strip already reads "THE GUARDIAN WAKES IN Ns" (scripts/main.gd:2522); duplicate caught on the staged capture.
- Validation: test_stats_labels, test_stats_in_play, test_verified_save, test_stats_csv, test_campaign, test_session_proxies, test_systems, test_pause_guard, test_guardian_inflight_hud, test_story_voice green. Env notes: suites need XDG_DATA_HOME containing "neon-rush-test-" (test_verified_save asserts it); test_stats_in_play's layout assert is portrait-sensitive (2px strip overlap when run at 1152x648 under load, passes at the default window) and test_comfort_options's hand-cluster assert is wide-window-only - both resolution sensitivities reproduce on unmodified baseline.
- Full 103-suite regression: in progress this cycle (detached lanes, /tmp/full173/logs); ~24 suites green so far, rest running. Hourly cadence slipped ~15 min while the sandbox restart rebuilt the lane runner; noted here per playbook.

## Cycle 174 - speed milestones named in text (68908f4)
- What: the "FASTER!" speed milestones (20/26/32) and "TOP SPEED!" cap callouts (easy/hard) were feel-gated pops only; both now also set pickup feedback, so reduced-motion and light-quality players get the ramp announcement in text. Same parity pattern as cycle 172's mission phase shifts.
- Why: the speed ramp changes hazard timing - it is survival information, not juice, and it vanished exactly for players who asked for fewer effects.
- Evidence: probe tools/w26_c174_speed.gd with light mode on: baseline (32e4995) silent at both the 20-mark crossing and the easy cap; after -> "FASTER!" and "TOP SPEED!". Normal gameplay unaffected (pops still fire when feel is allowed).
- Validation: fast subset (test_campaign, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_story_voice) + test_comfort_options (wide window) all green, 0 errors.
- Full 103-suite regression from cycle 173 still refilling after the 09:41 sandbox restart killed the detached lanes; ~52 suites green before the restart, lanes relaunched (detached per-suite, /tmp/full173). Completion and the daily_ritual/game_feel retries land in a later cycle's entry.

## Cycle 175 - best-distance tape crossing named in text (dee4ff9)
- What: crossing the stored best distance (the c66 checkered tape) popped "BEST DISTANCE!" only when effects are allowed; the pickup-feedback line now carries it at every motion/quality setting.
- Why: same parity gap as cycles 172 (mission phase shifts) and 174 (speed milestones) - a record moment is information, and it vanished for reduced-motion and light-quality players.
- Evidence: probe tools/w26_c175_tape.gd with light mode on: baseline (32e4995) silent crossing the tape; after -> "BEST DISTANCE!" with the tape consumed as before (TAPE=-1).
- Validation: fast subset (test_campaign, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_story_voice) green, 0 errors.
- Full 103-suite regression (started 09:03, restarted twice by sandbox resets): 101/103 verified green by positive pass markers after switching to sequential single-instance runs at 10:28 (parallel lanes were OOM-killed and contention-flaked). Outstanding: test_daily_ritual (slow llvmpipe run, in flight solo) and test_game_feel (environmental flake: its 80ms hit-stop assert and the hurt-burst count race slow frames; reproduces on pre-c170 baseline 59bbcbe; burst path probe-verified working - 1 burst, shake, guard, 2 hearts as designed). game_feel needs a quieter box window; it last passed 08:15 SGT on unchanged code.

## Full 103-suite regression - COMPLETE 10:48 SGT (started 09:03)
- Result: 103/103 green, each with positive completion evidence (suite PASS markers / failures=0 lines), zero SCRIPT ERROR. Logs in /tmp/full173/logs (audit script: every log required non-startup completion output and no errors).
- Method notes: parallel lanes were OOM-killed by the box, so the second half ran strictly one suite at a time. test_game_feel (timing-sensitive: 80ms hit-stop window vs slow llvmpipe frames) only passes with --fixed-fps 60, which restores deterministic frame deltas; it fails on untouched pre-c170 baseline 59bbcbe without it, and an instrumented replica proved the product behavior correct (exactly 1 hurt FeelBurst, shake, guard, 3->2 hearts). daily_ritual passed solo (DAILY_RITUAL_TEST_PASS).
- Coverage caveat: the run spanned HEADs 59bbcbe..9f57861 as cycles 173-175 landed mid-run; the suites covering those changes (stats_labels, stats_in_play, story_voice, session_proxies, campaign, systems) re-ran green at or after their change's HEAD, and cycles 173-175 each ran the fast subset green. Next full run due ~11:48 SGT.

## Cycle 176 - expiring 2/3 chain named in text (9321b50)
- What: the "SO CLOSE!" beat for a 2/3 chain expiring was a feel-gated pop only; the pickup-feedback line now reads "SO CLOSE! CHAIN LOST" at every motion/quality setting.
- Why: the miss teaches the 4s chain window - it is mechanic feedback, not juice, and reduced-motion players never saw it. Same parity pattern as cycles 172-175.
- Evidence: probe tools/w26_c176_chain.gd with light mode on (chain=2, timer expiring): baseline silent; after -> "SO CLOSE! CHAIN LOST", chain resets as before.
- Validation: fast subset (test_campaign, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_story_voice) green, 0 errors. Full 103-suite regression completed green at 10:48 SGT this cycle (see entry above).

## Cycle 177 - heart loss named in text (8b6651e)
- What: the "-1 HEART" hit callout was a feel-gated pop only; the pickup-feedback line now reads "-1 HEART - N LEFT" at every motion/quality setting, and clears at zero hearts so no stale count sits under the death beat.
- Why: heart loss is survival information, and reduced-motion / light-quality players got only a chime and a HUD digit. Same parity pattern as cycles 172-176.
- Evidence: probe tools/w26_c177_heart.gd with light mode on, three staged hits: baseline silent on all; after -> "-1 HEART - 2 LEFT", "-1 HEART - 1 LEFT", and at zero hearts feedback cleared while the bell beat shows.
- Validation: fast subset + test_shadow_bell (7 suites) green, 0 errors. Full 103-suite regression completed green 10:48 SGT; next full due ~11:48.

## Cycle 178 - stats record completed missions (539945f)
- What: the mission record counted attempts only; a mission ending with the guardian calmed now increments "completions" and the stats popup shows "Missions completed: N" once N > 0. Save/load whitelist learned the field. Mirrors c173's story reunion count.
- Why: the mission is a discrete quest with pass/fail - attempts alone hide how often the player actually finishes it.
- Evidence: probe tools/w26_c178_mission.gd - failed mission (guardian alive) does not count, calmed-guardian mission counts (completions=1, runs=2), record text gains "Missions completed: 1", empty record unchanged (test_stats_labels format preserved), save/load round trip preserves the count (LOADED=1).
- Also this cycle: retitling the chase caught end ("RUN COMPLETE" when the shadow catches you) was evaluated and SKIPPED - chase has no win state, so its every-end-is-an-end reading matches the other endless modes; that is art direction (Vic's taste), not a defect like c159's mission failure.
- Validation: test_stats_labels, test_stats_in_play, test_verified_save, test_stats_csv, test_campaign, test_session_proxies, test_systems, test_pause_guard, test_guardian_inflight_hud green, 0 errors. Full 103-suite green at 10:48 SGT; next due ~11:48.

## Cycle 179 - stats count gold-goal runs (8874f8a)
- What: endless records (CHILL/CLASSIC/RUSH/CHASE) now count runs that met the 250m + 10 treats gold goal and show "Gold goals met: N" once N > 0. Save/load whitelist learned "golds".
- Why: the gold goal is the endless run objective; only best numbers were kept, so repeat golds left no mark.
- Evidence: probe tools/w26_c179_golds.gd - non-gold run does not count, gold run counts (golds=1, runs=2), record text gains "Gold goals met: 1", empty record unchanged, save/load round trip preserves it (LOADED=1).
- Validation: test_stats_labels, test_stats_in_play, test_verified_save, test_stats_csv, test_campaign, test_session_proxies, test_systems, test_pause_guard green, 0 errors. Full 103-suite green at 10:48 SGT; next due ~11:48.

## Cycle 180 - How to Play names the collapsing bridge (4922048)
- What: READ THE TRACK gained "In Chase and the Shadow Comet, the star bridge cracks, then drops away - jump the gap." The bridge is a distinct full-width timed-jump hazard that the help never mentioned (death advice names it, help did not).
- Why: players meet the bridge in Chase and Story level 5; the only in-game explanation previously arrived after dying to one.
- Evidence: capture tools/w26_c180_help.gd scrolls READ THE TRACK into view at 390x844 (before/after: /tmp/c180-before.png, /tmp/c180-after.png) - the new sentence wraps cleanly inside the popup, no overflow.
- Validation: test_how_to_play + fast subset (7 suites) green, 0 errors. Full 103-suite green at 10:48 SGT; next due ~11:48.

## Cycle 181 - How to Play names the shield pickup (ef831c5)
- What: MODES AND GOALS gained "A shield pickup blocks one hit." in the endless-modes line. Shields spawn only in CHILL/CLASSIC/RUSH (spawn is gated to easy/normal/hard), which matches the sentence's scope.
- Why: the help's only "shield" was the Guardian's; the pickup that saves a run was unexplained until it fired.
- Evidence: capture tools/w26_c180_help.gd at 390x844 (/tmp/c181-after.png) - the sentence wraps cleanly inside MODES AND GOALS, no overflow.
- Validation: test_how_to_play + fast subset (7 suites) green, 0 errors. Full 103-suite green at 10:48 SGT; next due ~11:48.

## Cycle 182 - results name a met gold goal (e47ac68)
- What: when run_goal is set, the endless/chase results note reads "Gold goal met! Best N ..." instead of the bare best line.
- Why: meeting the gold goal is the run's achievement, but by the results screen the mid-run unlock banner was gone and nothing marked it.
- Evidence: probe tools/w26_c182_goldresult.gd stages a 260m/11-treat gold run and finishes it: baseline note "Best 300 - first record!"; after "Gold goal met! Best 300". Results panel inspected at 390x844 (/tmp/c182-after.png): note line fits, no overflow.
- Validation: fast subset (6 suites) green, 0 errors. Full 103-suite green at 10:48 SGT; next due ~11:48 (this cycle starts it).

## Cycle 183 - mission failure names the phase (69e3e92)
- What: the mission three-hit failure reason now names the phase reached ("while gathering mochi / crossing the frost moon / facing the guardian") and gives phase-matched advice; before, every phase showed guardian advice.
- Why: c115 fixed the generic journey line but left one advisory for three different hazard sets; phase 0 spawns only low blocks, phase 1 arches, phase 2 the guardian.
- Evidence: probe tools/w26_c183_missionfail.gd stages hearts=1 deaths at all three phases: each shows its own reason + advice; 390x844 capture of the longest (guardian) text inspected: wraps inside the beat panel (/tmp/c183-after.png).
- Validation: fast subset + test_guardian_feedback (7 suites) green, 0 errors. Full 103-suite run in progress (/tmp/full182, 58+/103 logs, no errors so far).

## Full 103-suite regression - COMPLETE 12:28 SGT (started 11:35)
- Result: 103/103 green with positive completion evidence per suite, zero SCRIPT ERROR. Logs in /tmp/full182/logs, audited for completion output (not just error absence).
- Env handling (same as the 10:48 run): test_game_feel under --fixed-fps 60; test_stats_in_play and test_w24_portrait_framing at the default portrait window; test_daily_ritual solo; test_verified_save needed a fresh XDG dir (a killed earlier run left a directory that trips its line-12 assert). 16 suites truncated by the 12:02 sandbox restart were rerun.
- Covers HEAD through 54ac1b4 (cycle 183). Ran ~40 min past the hourly mark due to the restart; cadence note kept honest here.

## Cycle 184 - story HUD shows points past the Meadow (8e58893)
- What: the story HUD and pause card show "Dew N" only on level 1; levels 2-6 show "Pts N" in that cell instead of a dead "Dew 0".
- Why: dew means nothing past the Meadow (orbs still increment it, but no level uses it) - the cell lied by omission on five of six levels.
- Evidence: probe tools/w26_c184_hud.gd: L0 HUD+pause keep "Dew 0"; L2 HUD+pause show "Pts 1234".
- Validation: test_campaign, test_hud_telemetry, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_story_voice + tools/w26_hud_probe.gd (S1 dew check still passes) green, 0 errors. Full 103-suite green at 12:28 SGT; next due ~13:28.

## Cycle 185 - menu names a same-day daily replay (0bbcb06)
- What: the menu start button reads "REPLAY DAILY" when today's ritual is already cleared, matching the pause card (c157) and the results button (c160); "START DAILY" otherwise.
- Why: a same-day run replays the same seed - START mislabels it on the last mislabeled surface.
- Evidence: probe tools/w26_c185_label.gd: fresh day -> "START DAILY"; cleared today -> "REPLAY DAILY"; endless unaffected ("START CLASSIC").
- Validation: fast subset (6 suites) green. test_daily_ritual flaked once on its stream-sampling assert ("4 vs 2 entities") under load and passed solo on rerun - the sampling is frame-timing dependent and the change does not touch seeding. Full 103-suite green at 12:28 SGT; next due ~13:28.

## Cycle 186 - no defeated-guardian HP during the finale (259d3dc)
- What: the story HUD's "Guardian N / 3" line is suppressed once the finale (starlight catch) starts; it showed "Guardian 0 / 3" through the whole finale before.
- Why: the fight is over by then - the 0 HP line is stale weight under the "CATCH THE STARLIGHT" moment.
- Evidence: probe tools/w26_c186_finalehud.gd: fight HUD keeps "Guardian 1 / 3"; finale HUD drops the line, rest unchanged.
- Validation: test_campaign, test_hud_telemetry, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_star_storm green, 0 errors. Full 103-suite green at 12:28 SGT; next due ~13:28.

## Cycle 187 - mission HUD shows points past the gather (5ea31db)
- What: the mission HUD shows "Mochi N / 6" only during the gather phase; the frost-moon crossing and guardian fight show "Pts N" instead of a pinned "Mochi 6 / 6".
- Why: the count is necessarily complete past phase 1 - dead display weight on two of three phases.
- Evidence: probe tools/w26_c187_missionhud.gd: P0 keeps "Mochi 3 / 6"; P1/P2 show "Pts 800"; P2 still appends the guardian HP line.
- Validation: test_campaign, test_hud_telemetry, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_story_voice green, 0 errors. Full 103-suite green at 12:28 SGT; next due ~13:28.

## Cycle 188 - daily replay HUD names the mark (af3ee10)
- What: the daily HUD's cleared-today line appends " - best Nm" when the mode has a distance record.
- Why: a same-day replay is a run against your own mark; the HUD named the state but not the target.
- Evidence: probe tools/w26_c188_dailyhud.gd (cleared today, distance record 300): HUD reads "Cleared today - best 300m".
- Validation: test_campaign, test_stats_in_play (its "Cleared today" contains-check unaffected), test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud green, 0 errors. Full 103-suite green at 12:28 SGT; next due ~13:28.

## Cycle 189 - story pause card names level progress (193d653)
- What: the story pause card's level line appends " - N%" (same elapsed-based computation as the live strip) on levels 2-5; the Meadow keeps its dew count as progress; the guardian fight keeps its own summary.
- Why: pausing hides the "PATH TO X: N%" strip, and the pause card said which level but not how far in.
- Evidence: probe tools/w26_c189_pause.gd: L0 card unchanged ("Neon Meadow", Dew 0); L2 at 13s reads "Level 3 / 6: Cinnamon Grove - 50%"; re-verified at 844x390 landscape (same text, no layout error).
- Validation: fast subset (6 suites) green, 0 errors. Full 103-suite green at 12:28 SGT; next due ~13:28.

## Cycle 190 - NEW JOURNEY confirms checkpoint erasure (b73a83b)
- What: with a story checkpoint in progress (level > 0), NEW JOURNEY now reads "ERASE SAVE & RESTART?" on the first tap and only resets on the second. Without a checkpoint it starts immediately as before.
- Why: one stray tap on a results/menu screen wiped a multi-level saved journey; the pause flow already double-checks every discard.
- Evidence: probe tools/w26_c190_fresh.gd: tap 1 changes the label and keeps level=2; tap 2 resets to level 0 and starts a fresh journey.
- Validation: test_campaign, test_retry_inputs, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_story_voice green, 0 errors. Full 103-suite regression due ~13:28 SGT (starting next cycle); this change is checkpoint-flow adjacent and will be covered there.

## Cycle 190b - fix L5 pause crash from c189 (7428f49)
- What: c189's pause-card path percentage indexed [24,25,26,27,28][level] without excluding the guardian level, crashing toggle_pause at story level 5. Caught by test_eclipse_rings during the hourly full run; the suffix now applies only to levels 1-4.
- Evidence: tools/w26_c189_pause.gd extended to stage L5 - before: SCRIPT ERROR (invalid index 5) at main.gd:690; after: L5 shows the guardian pause summary, L0/L2 unchanged.
- Validation: test_eclipse_rings, test_pause_guard, test_campaign, test_star_storm, test_ring_exposure, test_guardian_feedback green, 0 errors. Hourly full run continuing.
  (Count note: the c190b fix commit carries [improve] but repairs a same-day self-introduced regression; subtract 1 from the Dec 12 prefix count at finalization.)

## Full 103-suite regression - 13:35 run reconciliation (14:37 SGT)
- My run reached 91/103 verified green on f15e3bf before the 14:36 run timeout killed the last 12 lanes mid-flight (all 12 incomplete, zero failures). Specials all green: test_game_feel (--fixed-fps 60), test_stats_in_play + test_w24_portrait_framing (portrait), test_daily_ritual (--fixed-fps 60 after one frame-timing flake at line 31; deterministic dt is the right harness for a seed-determinism suite on this box).
- Authoritative completion for f15e3bf: independent QA reported 103/103 with positive pass evidence on that exact pin (parent, 14:07 SGT). Not re-proven here per parent instruction; later revisions get their own full runs in resumable batches.

## Cycle 191 - How to Play names the starlight finale (1a0af37)
- What: READ THE TRACK's guardian line now ends "When the Guardian falls, catch the starlight."
- Why: the story's final moment was the only undocumented beat in the guardian fight.
- Evidence: capture tools/w26_c180_help.gd at 390x844 (/tmp/c191-after.png): the sentence wraps cleanly at the section's end, no overflow.
- Validation: test_how_to_play + fast subset (7 suites) green, 0 errors. f15e3bf full-suite evidence: independent QA 103/103 (14:07 SGT); later revisions get the next batched full run.

## Cycle 192 - FIRE hides during the finale (c595abf)
- What: the FIRE touch button is hidden during the starlight finale (guardian_combat() and not finale in refresh_touch_controls).
- Why: it glowed on through the celebration while shots did nothing - an active-looking control that was actually inert.
- Evidence: probe tools/w26_c192_fire.gd: fight -> fire visible; finale -> hidden. (Keyboard F has no finale effect either way.)
- Validation: test_campaign, test_pause_guard, test_session_proxies, test_systems, test_guardian_inflight_hud, test_star_storm green, 0 errors.

## Validation workflow fix (Vic-authorized, parent task 14:39 SGT)
- Root cause of the repeated stalls: I ran suites under xvfb with llvmpipe software rendering (25-60s each, flaky frame timing, OOM at 8+ parallel) instead of the repo's canonical headless runner (tools/run_tests.py, 1-3s per suite, XDG-isolated, sequential).
- The headless runner passes every previously env-sensitive suite cleanly: game_feel 3.2s (no 80ms hit-stop race), stats_in_play, w24_portrait_framing, comfort_options - no --fixed-fps, no xvfb, no special casing needed.
- Hardened it instead of replacing it: --resume + persisted verdicts + per-suite timeouts (commit above). Proof run: fresh 103-suite pass, interrupted mid-run, resumed to completion - see the next log entry for the evidence numbers.

## Validation workflow fix - PROOF (14:53 SGT)
- Fresh full run: 103 suites via the hardened runner, headless + sequential + XDG-isolated. Deliberately killed (pkill) after 51 suites had PASS verdicts on file.
- Resume: `python3 tools/run_tests.py --logs /tmp/fullrun-a --resume` skipped the 51 completed suites and finished the rest in 54s: "103/103 passed; 0 failed".
- Audit: all 103 logs carry "RUN_TESTS_VERDICT: PASS"; zero SCRIPT ERROR anywhere. Total wall time ~4.5 min vs ~40 min of fragile xvfb lanes before the fix.
- This also re-verifies current main (through the runner-hardening commit) on the canonical path. Future full runs: one command; interrupted runs resume with the same command + --resume.

## Parallel-lane run-history integrations (14:58 SGT)
- 2831f72 [improve] Return to the stats overview from the start of run history (parallel lane, patch 01).
- fa15e08 [improve] Recover from an empty run history filter in one tap (patch 02).
- 74c4f1c [improve] Keep the newest attempts first when run history metrics tie (patch 03).
- Applied in order onto main (c2123c2) with git am --keep-non-patch; no overlap with my stats-record changes (golds/completions/reunions lines verified intact). The patches add three new native suites (106 test files now).
- Validation on main: full suite via the hardened runner - 106/106 passed, 0 failed (/tmp/fullrun-int). Lane's own QA on detached 64caa4b was 106/106 too; main validation is authoritative.

## Cycle 193 - mission picker names completions (7c73e20)
- What: the MISSION picker row reads "MISSION - cleared xN" when completions > 0, else the usual best line.
- Why: the quest's pass/fail is its point; the picker only showed a score.
- Evidence: probe tools/w26_c193_picker.gd (2 completions + best 1200): picker reads "MISSION - cleared x2" (19 chars, well inside the 390px panel budget from c158).
- Validation: fast subset + test_remember_mode (7 suites) via the hardened headless runner, 7/7 passed in 12s. Full 106-suite run last green 14:58 SGT; next due ~15:58.

## Cycle 194 - story picker names a finished journey (6855cd4)
- What: the STORY picker row reads "STORY - reunited - best N" once reunions > 0 and no journey is in progress (the c158 resume label still wins mid-journey).
- Why: the reunion is the story's payoff; the picker showed only a score.
- Evidence: probe tools/w26_c194_picker.gd ("STORY - reunited - best 1200", 28 chars) + menu capture tools/w26_c194_menu.gd inspected at 390x844 (/tmp/c194-after.png): row fits, no overflow.
- Validation: fast subset + test_remember_mode (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run last green 14:58 SGT; next due ~15:58.

## Cycle 195 - endless pickers show gold-run counts (39106c3)
- What: endless picker rows read "MODE - best N - gold xN" when golds > 0 (gold-only label when no best yet).
- Why: the gold goal is the endless run objective; the picker showed only the best score.
- Evidence: probe + menu capture tools/w26_c195_menu.gd at 390x844 with a worst-case record (best 99999, gold x12, 31 chars) inspected (/tmp/c195-after2.png): row fits, no overflow.
- Validation: fast subset + test_remember_mode (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run last green 14:58 SGT; next due ~15:58.

## Cycle 196 - daily replay names a new best (c77edfd)
- What: a same-day replay ending short of the goal appends " - new best!" when it beats the day's best score.
- Why: the replay's only point is beating your mark; the results note never said when you did.
- Evidence: probe tools/w26_c196_replay.gd: replay at 250 > 100 best -> "...replay reached 340m - new best!"; replay at 250 < 500 -> unchanged note.
- Validation: fast subset + test_daily_ritual (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run last green 14:58 SGT; next due ~15:58.

## Cycle 197 - daily clear chimes (e9a5379)
- What: the daily ritual clear plays sound("star") alongside the feel-gated gold flash.
- Why: failure beats all have audio (bell, hurt); the daily payoff was silent exactly for reduced-motion players who never see the flash.
- Evidence: probe tools/w26_c197_chime.gd: reaching 300m queues star.wav and the "DAILY RITUAL CLEARED" beat.
- Validation: fast subset + test_daily_ritual (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run due ~15:58 (starting next cycle).

## Cycle 198 - mission completion chimes (487786a)
- What: the mission-complete beat plays sound("star") alongside the feel-gated flash.
- Why: same parity gap as c197's daily clear - the payoff was silent for reduced-motion players.
- Evidence: probe tools/w26_c198_chime.gd (end_finale with guardian calmed): star.wav queued, "MISSION COMPLETE" beat.
- Validation: fast subset + test_guardian_feedback (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run due this cycle/next (~15:58).

## Full 106-suite regression - green 15:51 SGT
- 106/106 passed via the hardened headless runner (two resumable chunks, ~2.5 min total). Covers HEAD 50c50a1 (cycle 198). Logs /tmp/fullrun-1558.

## Cycle 199 - reunion chimes (f540386)
- What: the reunion beat plays sound("star") after show_beat (whose stop_audio would otherwise cut it off - caught by the probe: placed before, the chime never played).
- Why: the journey's payoff was the last silent beat; daily (c197) and mission (c198) already chime.
- Evidence: probe tools/w26_c199_chime.gd: star.wav queued with "The Mooncake of Reunion" showing.
- Validation: fast subset + test_reunion_card (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run green 15:51 SGT; next due ~16:51.

## Cycle 200 - shield save chimes (54dccb1)
- What: the shield-absorbs-a-hit moment plays sound("coin") alongside "SHIELD SAVED YOU".
- Why: every other run event of that weight has audio; the save was silent and its burst is feel-gated.
- Evidence: probe tools/w26_c200_save.gd: hurt with shield up queues coin.wav, "SHIELD SAVED YOU", hearts unchanged (3).
- Validation: fast subset + test_game_feel (7 suites) via the hardened headless runner, 7/7 passed. Full 106-suite run green 15:51 SGT; next due ~16:51.

## Cycle 201 - chase shadow-catch defeat sting (c19f38a)
- What: the non-story shadow catch-up plays sound("hurt") after show_beat.
- Why: the story branch rings "bell" for the identical moment; the chase branch was silent, unlike every other run-ending moment (hazard deaths play "hurt").
- Evidence: probe tools/w26_c201_catch.gd: shadow_gap <= 2.5 in chase queues hurt.wav, shows "shadow caught up" beat, running=false. Note: sound must follow finish_run (stop_audio in show_beat clears queued players - first probe with sound before the call showed AUDIO=[] and caught the ordering).
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 15:51 SGT; next due ~16:51.

## Cycle 202 - near-miss chime (d0bbdc2)
- What: the +15 near-miss reward plays sound("coin") with its pop and whoosh.
- Why: every other reward beat (pickups, shield pickup, shield save, chains) chimes; the dodge reward was the silent exception.
- Evidence: probe tools/w26_c202_nearmiss.gd: tall-hazard near-miss queues coin.wav, "+15 NEAR MISS", risk_bonus=15.
- Validation: fast subset + test_near_miss + test_game_feel (8 suites) 8/8 passed. Full 106-suite green 15:51 SGT; next due ~16:51.

## Cycle 203 - jump-clear chime + full regression (cb8ef90)
- What: the +20 JUMP CLEAR reward plays sound("coin") with its pop and burst.
- Why: pickups, shields, saves and near-misses all chime; the jump clear was the last silent reward beat.
- Evidence: probe tools/w26_c203_jumpclear.gd: hopping a low block queues coin.wav, "+20 JUMP CLEAR", jump_bonus=20.
- Validation: full 106-suite regression in 3 batches (36/36, 36/36, 34/34) via the hardened headless runner - covers c201/c202 gameplay-path touches and the hourly gate (previous full green 15:51 SGT).

## Cycle 204 - mission phase-shift flash (90c3a8b)
- What: a one-shot full-screen tint (flash_phase helper, peak alpha 0.34 over 0.5s) fires at both mission phase shifts: frost blue for THE SKY SHIFTS, warm orange for THE GUARDIAN WAKES. Inside the existing feel_allowed() gate.
- Why: c32/c172 gave the shifts a pop and text parity, but the world palette change itself had no punctuation - the moment reads as the same scene with new words.
- Evidence: before/after captures docs/sprint-shots/c204_shift_before.png vs c204_shift_after.png (mid-flash, 390x844) - the after frame reads clearly cooler/paler across sky, dunes and track. First pass at peak 0.18 was imperceptible over the bright dune palette; raised to 0.34 and re-verified. Gate probe tools/w26_c204_gate.gd: light mode still shifts phase with flash_t=0.0 and no flash node.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 16:40 SGT; next due ~17:40.

## Cycle 205 - magnet ring shrink-fade (7a65d82)
- What: on magnet expiry the aura ring scales 1.0 -> 0.35 and fades 0.55 -> 0 alpha over 0.4s (feel-gated; reduced motion keeps the snap). Alpha restores to 0.55 when the fade completes so the next activation is unaffected.
- Why: c99 named the fade in text, but the ring itself still popped out of existence - the window closing had no visual transition.
- Evidence: docs/sprint-shots/c205_magnet_before.png (baseline at the same post-expiry frame: no ring) vs c205_magnet_fade.png (ring visible at alpha 0.32, scale 0.76, mid-fade). Probe tools/w26_c205_magnet.gd: fade values measured, post-fade alpha restored to 0.55.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 16:40 SGT; next due ~17:40.

## Cycle 206 - shield bubble pop (08c8ed3)
- What: on a shield save the bubble scales 1.0 -> 1.45 and fades 0.30 -> 0 alpha over 0.35s (feel-gated; reduced motion keeps the snap). Scale restores to 1.0 when the pop completes so the next shield is unaffected.
- Why: c25/c200 gave the save green text, burst and chime, but the bubble itself vanished instantly - the one piece of the moment with no transition.
- Evidence: docs/sprint-shots/c206_shield_before.png (baseline at the same frame: bubble gone) vs c206_shield_pop.png (expanded translucent bubble around Mochi mid-pop). Probe tools/w26_c206_shieldpop.gd: mid-pop alpha 0.157, scale 1.21; post-pop visible=false, scale restored to 1.0.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 16:40 SGT; next due ~17:40.

## Cycle 207 - 500m milestone chime (23fe956)
- What: the big every-500m distance marks play sound("star"); the 100m marks stay silent.
- Why: the gold 500m pop (c40) was visual-only while every other payoff moment chimes.
- Evidence: probe tools/w26_c207_milestones.gd: crossing 400m queues no sound, crossing 500m queues exactly one star.wav.
- Note: first candidate this cycle (gold-unlock chime) was a duplicate of c14's existing star - caught by probe showing two star.wav queued, reverted before commit per the no-duplicate rule.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 16:40 SGT; next due ~17:40.

## Cycle 208 - chase shadow-gap meter + full regression (bff9c1c)
- What: in chase with run_goal met, the meter slot shows shadow_gap / 28 (purple, hot-red flashing under 6m, steady under light mode/reduced motion). Chain/magnet windows still take the slot; pre-goal the c62 gold bar is unchanged.
- Why: c57-c62 turned every mode's numeric-only progress into bars; chase's survival meter was the exception, and post-goal the slot was empty.
- Evidence: probe tools/w26_c208_shadowbar.gd: pre-goal gold bar intact; post-goal 14m gap -> 89.8px purple bar, 4m gap -> 25.6px hot red.
- Validation: full 106-suite regression in 3 batches (36/36, 36/36, 34/34) - covers the hourly gate (previous full green 16:40 SGT) and the HUD-logic change.

## Cycle 209 - speed-milestone whoosh (8868536)
- What: new assets/whoosh.wav (synthesized: white noise through a lowpass sweeping 500 -> 5200 Hz, 40ms attack, exp decay, 0.38s, peak 0.5) plays at each FASTER! mark and the TOP SPEED! cap.
- Why: c35/c65/c105 made the ramp visual-only (pop + side whooshes); the escalation had no audio channel.
- Evidence: probe tools/w26_c209_whoosh.gd: crossing the 20 mark queues whoosh.wav and the stream loads. Asset stats measured at generation: quarter RMS 0.117/0.105/0.061/0.035 (loud swell, clean decay), peak 0.5 (headroom under the -8dB bus).
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 17:31 SGT; next due ~18:31.

## Cycle 210 - slide whoosh sound (3a9ec06)
- What: the slide input plays sound("whoosh") alongside its c80 visual streaks.
- Why: parity - a jump plays jump.wav; the slide's only feedback was visual.
- Evidence: probe tools/w26_c210_slide.gd: grounded slide input queues whoosh.wav, slide_time=0.65.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 17:31 SGT; next due ~18:31.

## Cycle 211 - bolt launch whoosh (561553d)
- What: guardian bolt launch plays sound("whoosh") at event "launch".
- Why: the warn phase has bolt_warning; the release - the moment to move - had no audio.
- Evidence: probe tools/w26_c211_bolt.gd (story L5): guardian_aim_event reaches "released" with whoosh.wav queued.
- Validation: fast subset + test_game_feel + test_eclipse_rings + guardian/bolt suites (10 total) 10/10 passed. Full 106-suite green 17:31 SGT; next due ~18:31.

## Cycle 212 - eclipse ring launch whoosh (72e22d9)
- What: eclipse ring launch plays sound("whoosh") at event "launch".
- Why: telegraph has ring_telegraph; the dodge-now moment had no audio, same gap as the bolt launch fixed in c211.
- Evidence: probe tools/w26_c212_ring.gd (story L5): eclipse_ring_event reaches "incoming" with whoosh.wav queued.
- Validation: fast subset + test_game_feel + test_eclipse_rings (8 suites) 8/8 passed. Full 106-suite green 17:31 SGT; next due ~18:31.

## Cycle 213 - guardian shot whoosh (cb4ebd8)
- What: firing the guardian shot (story L5 / mission P2) plays sound("whoosh").
- Why: the muzzle flash (c38) was visual-only; every other launch (bolt c211, ring c212) now whooshes.
- Evidence: probe tools/w26_c213_shot.gd: input_action(3) queues whoosh.wav, fire_time=0.3.
- Validation: fast subset + test_game_feel + difficulty/guardian-aim suites (9 total) 9/9 passed. Full 106-suite green 17:31 SGT; next due ~18:31.

## Cycle 214 - bridge collapse whoosh + full regression (5c02058)
- What: the comet bridge collapse plays sound("whoosh").
- Why: the crack warning (c? visual) and the drop were both silent; the drop is the dodge-now moment.
- Evidence: probe tools/w26_c214_bridge.gd (story L2): bridge crosses its collapse threshold -> collapsed=true, whoosh.wav queued.
- Validation: full 106-suite regression in 3 batches (36/36, 36/36, 34/34) - covers the hourly gate (previous full green 17:31 SGT).

## Cycle 215 - run-start whoosh (22b2bd8)
- What: start_level plays sound("whoosh") at the GO! moment (not feel-gated; sound() respects the toggle).
- Why: c48 made the run start visual-only; the moment the run comes alive had no audio.
- Evidence: probe tools/w26_c215_go.gd: start_level queues whoosh.wav, running=true.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 18:32 SGT; next due ~19:32.

## Cycle 216 - music fade-in on track swap (360a68b)
- What: on a music track swap, volume starts at -40 dB and ramps to the -16 dB base over 1s (music_fade_t in _process).
- Why: story world changes cut to a new track at full volume - a jarring jump right at the phase-shift moment.
- Evidence: probe tools/w26_c216_music.gd: meadow -> dunes swap gives fade_t=1.0, -40 dB at swap, -28 dB at 0.5s, -16 dB at 1s.
- Validation: fast subset + test_game_feel + test_music_loop (8 suites) 8/8 passed. Full 106-suite green 18:32 SGT; next due ~19:32.

## Cycle 217 - sound-toggle chime (aedbb34)
- What: toggling sound ON plays sound("coin") once; toggling off still stops all audio.
- Why: the sound toggle had no audible confirmation - the one control whose effect is audio.
- Evidence: probe tools/w26_c217_sndtoggle.gd: toggle on queues coin.wav and shows SOUND ON; toggle off leaves 0 players.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 18:32 SGT; next due ~19:32.

## Cycle 218 - loss cue (b58154a)
- What: new assets/powerdown.wav (sine glide 700 -> 280 Hz, 0.3s, peak 0.45) plays at MAGNET FADED and SO CLOSE! CHAIN LOST.
- Why: gains all chime (coin/star/whoosh); the two named loss moments were text-only.
- Evidence: probe tools/w26_c218_loss.gd: magnet expiry and chain-2 expiry each queue powerdown.wav with their feedback text. Asset stats at generation: peak 0.45, RMS 0.114.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 18:32 SGT; next due ~19:32.

## Cycle 219 - speed FOV + full regression (20b2818)
- What: camera.fov eases from base_fov toward base * (1 + 0.055 * (speed-12)/26 clamped) while running; reduced motion / light mode keep the static frame. View-only, no gameplay numbers.
- Why: whoosh streaks (c22) and the ramp callouts sell speed, but the frame itself never changed - a static camera reads flat at top speed.
- Evidence: probe tools/w26_c219_fov.gd: at speed 38 fov eases 80.07 -> 83.45 toward the 84.48 target; light mode returns it to 80.08. Capture docs/sprint-shots/c219_fast_fov.png: framing intact at top speed.
- Validation: full 106-suite regression in 3 batches (36/36, 36/36, 34/34) - covers the hourly gate (previous full green 18:32 SGT) and the camera change.

## Cycle 220 - limbo clear chime (3ca42ca)
- What: the beam slide-clear (LIMBO!) plays sound("coin").
- Why: every clear cue now chimes - jump clear (c203), near miss (c202); the limbo was the exception.
- Evidence: probe tools/w26_c220_limbo.gd (story L2): sliding under a beam sets limbo_clear, queues coin.wav, hearts unchanged.
- Validation: fast subset + test_game_feel (7 suites) 7/7 passed. Full 106-suite green 19:23 SGT; next due ~20:23.

## Cycle 221 - eclipse ring clear chime (6db99f0)
- What: clearing an eclipse ring plays the same chime as a jump clear.
- Evidence: tools/w26_c221_ringclear.gd queued coin.wav with +20 RING CLEAR, jump bonus 20, and all three hearts intact. The probe emitted a resource-in-use warning at exit; the regression run passed.
- Validation: 8/8 targeted suites (including eclipse rings and game feel). Last full regression: 106/106 at 19:24 SGT.

## Cycle 222 - resume the music after pause (0559978)
- What: resume from the music position saved on pause rather than restarting the loop. Pause and mute still stop audio.
- Verdict: improved. tools/w26_c222_music_resume.gd measured 11.19s before pause and 0.28s after resume on baseline, versus 11.28s before and 11.57s after with the fix. Both were silent while paused. The standalone probe emitted a resource cleanup warning at exit in both builds.
- Validation: 8/8 targeted suites, including pause and music loop. Last full regression: 106/106 at about 19:24 SGT.

## Cycle 223 - audible defeat cue (97f5f22)
- What: a fatal hit in Easy, Normal, Hard, or Daily waits until the results screen has stopped the run audio before playing the defeat cue.
- Verdict: improved. tools/w26_c223_defeat_sound.gd showed no cue surviving the results card on baseline; the fix queues exactly one hurt.wav with the same hazard advice, and stays silent when muted. Both standalone probe runs emitted cleanup warnings at exit.
- Validation: full native regression 106/106 in three batches, 36/36 + 36/36 + 34/34.

## Cycle 224 - last-heart defeat cue (68e119b)
- What: Chase and Mission play the fatal hit cue after the result card stops the rest of the run audio. Story keeps its checkpoint bell, and nonfatal hits retain the usual sound.
- Verdict: improved. tools/w26_c224_fatal_heart.gd measured zero queued cues on fatal Chase and Mission hits in the baseline and exactly one hurt.wav after the fix. Story still queued bell.wav, a nonfatal hit still queued hurt.wav, and mute queued nothing. The probe emitted the same cleanup warning in both runs.
- Validation: 8/8 targeted suites. Last full native regression: 106/106 at about 20:19 SGT.

## Cycle 225 - one sound per slide (3750f9a)
- What: repeated slide inputs still refresh the slide timer but no longer layer another whoosh onto the active slide. A new slide plays its own cue.
- Verdict: improved. tools/w26_c225_slide_cue.gd measured five simultaneous cues on one sustained slide before, versus one after. The timer still refreshed to 0.65s, and a fresh slide queued a second cue. Standalone probe emitted resource cleanup warnings at exit in both builds.
- Validation: 8/8 targeted suites, including game feel and the Pearl route slide. Last full native regression: 106/106 at about 20:19 SGT.

## Cycle 226 - world music fades in from silence (2b88e54)
- What: the existing fade-in now applies when the track changes from a silent screen, rather than only while the old track is playing. Same-track retries do not trigger a new fade.
- Verdict: improved. tools/w26_c226_world_music_start.gd measured the Dunes track starting at -16 dB from silence before, versus -40 dB and settling at -16 dB after. Same-world retry stayed at -16 dB. Both probe runs emitted cleanup warnings at exit.
- Validation: 8/8 targeted suites, including both music suites. Last full native regression: 106/106 at about 20:19 SGT.

## Cycle 227 - avoid stacked expiry cues (42fc7ea)
- What: when the magnet and chain expire in the same frame, play their shared cue once. Both timers and their feedback logic are unchanged.
- Verdict: improved. tools/w26_c227_loss_overlap.gd measured two stacked cues on simultaneous expiry before and one after. Each individual expiry still queues one cue. Standalone probe emitted cleanup warnings at exit after the fix; the eight regression suites passed.
- Validation: 8/8 targeted suites. Last full native regression: 106/106 at about 20:19 SGT.

## Cycle 228 - one pickup chime for a treat shower (7b5e231)
- What: multiple treats picked up on the same frame share one coin chime. Pickups on separate frames still chime normally.
- Verdict: improved. tools/w26_c228_treat_cue.gd measured three overlapping cues for a three-treat shower before and one after. All treats, the +25 chain bonus, and the shower callout still landed; the next pickup had its own cue. Both standalone probes emitted cleanup warnings at exit.
- Validation: 8/8 targeted suites, including daily ritual and game feel. Last full native regression: 106/106 at about 20:19 SGT.

## Cycle 229 - one cue per takeoff (734a22c)
- What: rapid jump inputs before the next physics update no longer stack the takeoff cue. Jump velocity, buffering, and controls are unchanged.
- Verdict: improved. tools/w26_c229_jump_cue.gd measured three simultaneous jump cues on baseline and one after. The next jump after landing still queued one cue, and takeoff velocity and buffer matched. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: full native regression 106/106 (36/36 + 36/36 + 34/34).

## Cycle 230 - Mission moon music (630297a)
- What: Mission changes to the existing Dunes loop as the frost moon starts and the Palace loop as the guardian wakes. Both reuse the track fade. Retry returns to the opening loop.
- Verdict: improved. tools/w26_c230_mission_music.gd measured the base loop in all three phases on baseline versus base, Dunes, Palace, then base on retry with the change. Both phase changes began playing at -40 dB. Standalone probes emitted resource cleanup warnings at exit.
- Validation: 8/8 targeted suites, including both music suites and eclipse rings. Last full native regression: 106/106 at about 21:28 SGT.

## Cycle 231 - magnet activation cue (743e4c3)
- What: the first chain that turns on the magnet adds the existing piece chime, distinguishing activation from a regular treat. Chains completed while the magnet is already active do not replay it.
- Verdict: improved. tools/w26_c231_magnet_cue.gd measured coin.wav alone before and coin.wav plus piece.wav after for a new magnet. An active magnet still queued only coin.wav; muted play queued nothing. Chain bonus and remaining magnet time matched baseline in all cases. Both standalone probes emitted cleanup warnings at exit.
- Validation: 8/8 targeted suites, including game feel, near miss and daily ritual. Last full native regression: 106/106 at about 21:28 SGT.

## Cycle 232 - distance-side gold milestone chime (ecbb406)
- What: reaching the gold goal's distance while still short on treats plays the same chime as the treat milestone. Completing the whole goal at 250m still plays only its existing chime.
- Verdict: improved. tools/w26_c232_distance_goal.gd crossed 250m with eight treats: unchanged "2 TREATS TO GO" feedback, now with one star.wav instead of silence. Crossing with ten treats still triggered the full goal and exactly one cue. The after probe emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 at about 21:28 SGT.

## Cycle 233 - avoid stacked milestone chimes (fd5d543)
- What: crossing a 500m milestone on the same frame as a new score best plays their shared chime once. Both milestone indicators still update.
- Verdict: improved. tools/w26_c233_milestone_overlap.gd isolated both cues: the simultaneous case queued two copies of star.wav before and one after. A distance milestone on its own still queued one, and the score-best flag and distance mark matched. The after probe emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including stats in play and daily ritual. Last full native regression: 106/106 at about 21:28 SGT.

## Cycle 234 - distinguish player shots from incoming attacks (9eddeef)
- What: the player's shot uses a higher, shorter version of the shared whoosh. The incoming guardian attacks keep their original sound.
- Verdict: improved. tools/w26_c234_shot_tone.gd measured 1.45x pitch for the player shot versus 1.0x for the standard whoosh; one projectile and the 0.3s cooldown were unchanged. The standalone probe emitted resource cleanup warnings at exit.
- Validation: full native regression 106/106 in three batches (36/36 + 36/36 + 34/34). The first batch resumed from 24 explicit passing verdicts after the call timed out, and finished 36/36.

## Cycle 235 - share the best-distance tape chime (1bed8d7)
- What: the best-distance tape shares the chime if a big distance milestone or new score best already played it that frame. The tape still chimes on its own and the callout is unchanged.
- Verdict: improved. tools/w26_c235_tape_cue.gd measured two simultaneous star clips before and one after when all three events crossed. The solo tape cue still played once, with the same BEST DISTANCE! message. Both probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites, including stats in play. Last full native regression: 106/106 at about 22:24 SGT.

## Cycle 236 - shield pickup tone (a91f5d4)
- What: equipping a shield plays a lower pickup tone. A spare shield while one is already held still plays the ordinary pickup tone.
- Verdict: improved. tools/w26_c236_shield_tone.gd measured 0.72x pitch on fresh protection versus 1.0x before, with spares at 1.0x and mute still silent. Equipping and consuming the pickup were unchanged.
- Validation: 7/7 targeted suites including game feel and systems. Last full native regression: 106/106 at about 22:24 SGT.

## Cycle 237 - shield absorption cue (14d0955)
- What: an absorbed hit replaces the generic coin clip with a short synthesized falling impact tone. It sounds distinct from both picking up a shield and losing a heart.
- Verdict: improved. tools/w26_c237_shield_save.gd measured one shield_absorb.wav (0.190s, peak 0.415) instead of coin.wav. The shield was consumed, all three hearts and the status text stayed intact, and the muted case queued nothing. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 at about 22:24 SGT.

## Cycle 238 - audible breathing room (acb93e9)
- What: the existing BREATHING ROOM callout gets a low chime when a treat pushes the shadow out of the danger zone. Ordinary pickups already outside the zone still use only their normal pickup sound.
- Verdict: improved. tools/w26_c238_chase_relief.gd measured an ordinary coin cue before and coin plus star on escape after. The shadow gap and callout were unchanged, safe pickups stayed coin-only, and mute stayed silent.
- Validation: 7/7 targeted suites including shadow-bell and Comet fairness. Last full native regression: 106/106 at about 22:24 SGT.

## Cycle 239 - distinguish the eclipse ring launch (bc62a8a)
- What: the jump-only eclipse ring uses a lower launch tone than the aimed bolt. The ring warning stays unchanged.
- Verdict: improved. tools/w26_c239_ring_tone.gd measured the same ring telegraph and one launched ring on both versions, with ring playback at 0.78x pitch instead of the bolt's standard 1.0x. The baseline probe emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites including eclipse rings, guardian aim and the in-flight HUD. Last full native regression: 106/106 at about 22:24 SGT.

## Cycle 240 - keep music position while muted (ef522e1)
- What: muting remembers the current music position. Unmuting during the same run resumes from there, including when mute and pause overlap. A new run or track clears the old position.
- Verdict: improved. tools/w26_c240_unmute_resume.gd measured music jumping from 11.28s back to 0.19s before, versus continuing from 11.19s to 11.48s after. The retry started at 0.28s, and neither mute nor pause played music. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: full native regression 106/106 in three batches (36/36 + 36/36 + 34/34).

## Cycle 241 - top-speed cue (092f1ec)
- What: reaching the existing speed cap plays a brighter whoosh than the intermediate ramp marks, including Normal where the last ramp mark is the cap.
- Verdict: improved. tools/w26_c241_cap_tone.gd measured exactly one cue at 1.28x pitch at each Easy, Normal and Hard cap, versus 1.0x before. An early mark retained the original 1.0x cue. The probe emitted resource cleanup warnings at exit after the change.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 at about 23:29 SGT.

## Cycle 242 - rising near-miss streak cue (4944dda)
- What: the near-miss chime rises with the existing streak, up to 1.36x, and returns to its original pitch when the streak resets. No score or timing changes.
- Verdict: improved. tools/w26_c242_near_streak.gd measured pitch steps of 1.00x, 1.12x, then 1.00x after the existing timeout, versus three identical cues before. Counts, text, and +15 per dodge matched.
- Validation: 7/7 targeted suites, including near misses and game feel. Last full native regression: 106/106 at about 23:29 SGT.

## Cycle 243 - distinct jump-clear chime (ba1b0c0)
- What: clearing a low block gets a brighter chime than a regular treat pickup.
- Verdict: improved. tools/w26_c243_jump_clear_tone.gd measured a single cue at 1.24x pitch versus 1.00x before, with the same +20 bonus and JUMP CLEAR text.
- Validation: 7/7 targeted suites including jump buffer and game feel. Last full native regression: 106/106 at about 23:29 SGT.

## Cycle 244 - distinct slide-clear chime (7a49174)
- What: slipping under a beam uses a lower confirmation chime than jumping a block or picking up a treat.
- Verdict: improved. tools/w26_c244_limbo_tone.gd found one cue at 0.86x pitch versus a single 1.00x cue before. The slide cleared cleanly with all three hearts and no jump bonus in both versions; both standalone probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including the Pearl route and Grove hazards. Last full native regression: 106/106 at about 23:29 SGT on Dec 12.

## Cycle 245 - distinct eclipse ring clear cue (97bee5b)
- What: clearing an eclipse ring plays a brighter cue than collecting a treat. The warning and launch sounds are unchanged.
- Verdict: improved. tools/w26_c245_ringclear_tone.gd measured one confirmation cue at 1.42x versus 1.00x before with +20 bonus, three hearts, and the same callout. Both standalone probes emitted cleanup warnings at exit.
- Validation: full native regression 106/106 (36/36 + 36/36 + 34/34).

## Cycle 246 - Guardian shield deflection cue (cab0bf7)
- What: a shot lined up with the closed Guardian shield makes a short deflection sound, distinct from a damage hit. Missing an open Guardian remains silent.
- Verdict: improved. tools/w26_c246_guardian_block.gd measured no impact cue before and one after on a blocked shot, with no change to Guardian HP or the existing text. An open hit retained its normal cue and damage; a miss and muted block stayed silent. The standalone after probe emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites, including Guardian feedback, aim and eclipse rings. Last full native regression: 106/106 around 00:22 SGT.

## Cycle 247 - audible bridge warning (eb3d4f7)
- What: the existing bridge warning plays a short crack before the drop. The collapse keeps its separate whoosh, and the warning and collision timings are unchanged.
- Verdict: improved. tools/w26_c247_bridge_warning.gd measured silence on the warned-but-not-collapsed bridge before, and one crack cue across consecutive warning frames after. The collapse still queued its original whoosh. The standalone after probe emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including the bridge and Comet fairness. Last full native regression: 106/106 around 00:22 SGT.

## Cycle 248 - audible Guardian shield closure (7e135fb)
- What: a short falling cue marks the transition from open to closed. The opening cue and bolt warning still play, and timing is unchanged.
- Verdict: improved. tools/w26_c248_shield_close.gd measured the original shield-open cue on both builds and exactly one new powerdown cue across two closed frames. The original bolt warning remained. Both standalone probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including Guardian feedback, aim and eclipse rings. Last full native regression: 106/106 around 00:22 SGT.

## Cycle 249 - starlight pickup melody (4317acb)
- What: each finale star advances through a repeating four-note climb instead of playing the same pitch. Score, star count, and feedback are unchanged.
- Verdict: improved. tools/w26_c249_starlight_melody.gd recorded five identical cues before versus 1.00x, 1.12x, 1.26x, 1.50x and back to 1.00x after, with five stars and the same +10 STARLIGHT feedback. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites including Star Storm. Last full native regression: 106/106 around 00:22 SGT.

## Cycle 250 - story encounter confirmation (df428e2)
- What: a quiet chime confirms the story objective as its encounter card opens, distinct from the existing full-pitch crossing chime after accepting the choice.
- Verdict: improved. tools/w26_c250_encounter_cue.gd recorded no cue before and one star cue after the Meadow objective. In both cases the exact encounter choice opened and run music stopped. The after probe emitted cleanup warnings at exit.
- Validation: full native regression 106/106 in three batches (36/36 + 36/36 + 34/34).

## Cycle 251 - audible feedback when the two-hit window is spent (da7a9aa)
- What: an aligned third shot in the same Guardian window now sounds a deflection, matching the existing wait-for-green callout. No change to damage, hit limits, or timing.
- Verdict: improved. tools/w26_c251_spent_guardian_window.gd measured silence before and one shield-absorb cue after for the spent window, with zero damage in both cases. Closed shield, open hit, miss, and mute retained their earlier behavior. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 about 01:14 SGT.

## Cycle 252 - audible Guardian waver (360264c)
- What: the existing one-time WAVERING! hit uses a lower impact cue, so the fight's turning point is signaled in audio as well as text. The ordinary hit is unchanged.
- Verdict: improved. tools/w26_c252_guardian_waver.gd measured 1.00x for the first hit in both builds and 0.74x for the wavering hit after versus 1.00x before. HP and text matched throughout. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 about 01:14 SGT.

## Cycle 253 - fade back into the run music (d45fb7c)
- What: music fades back in over about a quarter second when resuming play or unmuting instead of jumping straight to normal level. It still resumes at the saved playback position.
- Verdict: improved. tools/w26_c253_music_return_fade.gd measured a flat -16dB before versus -21.76dB, -18.88dB midway, then -16dB after. Pause stayed silent. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites including pause and both music suites. Last full native regression: 106/106 about 01:14 SGT.

## Cycle 254 - ease into run music (8f5d515)
- What: first runs and same-track retries reuse the short music fade. Changing to another moon still uses the longer track fade. The sound toggle remains in charge.
- Verdict: improved. tools/w26_c254_run_music.gd measured an opening of -21.76dB instead of -16dB, settling at -16dB; the Dunes track still started at -40dB and muted runs stayed silent. Both standalone probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including music loop and world music. Last full native regression: 106/106 around 01:14 SGT.

## Cycle 255 - one gold celebration when the tenth treat finishes it (6a2074a)
- What: once the distance goal is met, the tenth treat leaves the celebration chime to the full gold unlock instead of stacking a second star cue. The treat-first milestone still chimes normally.
- Verdict: improved. tools/w26_c255_gold_pickup_overlap.gd measured two star cues before and one after when the tenth treat completed gold, with the same tenth pickup and unlock. The tenth treat before 250m still gave one star cue and did not unlock gold.
- Validation: 7/7 targeted suites, including game feel, near miss and daily ritual. Last full native regression: 106/106 about 01:14 SGT.

## Cycle 256 - distinguish the end of the magnet from a lost chain (0d2e546)
- What: the end of the magnet window plays a lower tone than a missed chain. When both windows end together, only the magnet cue plays.
- Verdict: improved. tools/w26_c256_magnet_expiry_tone.gd measured one 0.8x cue for simultaneous or magnet-only expiry and one unchanged 1.0x cue for chain-only expiry. The standalone probe emitted resource cleanup warnings at exit.
- Validation: full native regression 106/106 (36/36 + 36/36 + 34/34). Repaired the source-string assertion in test_cue_pass.gd to accept the pitched Guardian hit call from cycle 252 while still requiring the dedicated sound. The first batch resumed from explicit passing verdicts after the initial timeouts.

## Cycle 257 - distinct gold progress and unlock sounds (e2eebba)
- What: the two partial gold milestones play a lower chime, leaving the full version for the unlock. Thresholds and award timing are unchanged.
- Verdict: improved. tools/w26_c257_gold_checkpoint.gd measured 0.84x instead of 1.00x at partial distance progress and retained 1.00x at the unlock. The treat-order probe still measured one star cue per event, with the unlock state unchanged.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 about 02:18 SGT.

## Cycle 258 - last-heart warning cue (ce4e72b)
- What: a short falling cue accompanies the nonfatal hit that leaves exactly one heart. Ordinary hits and defeat keep their own existing cue.
- Verdict: improved. tools/w26_c258_last_heart_warning.gd measured the extra cue only on the one-heart transition. Hit damage, surviving and defeat states, and mute all matched the baseline.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 around 02:18 SGT.

## Cycle 259 - shadow proximity warning (9769ef7)
- What: the existing TOO CLOSE! threshold now plays a low cue once when entered. Staying in range does not replay it; escaping rearms it. The capture cue remains separate.
- Verdict: improved. tools/w26_c259_shadow_warning.gd measured zero warning cues across all baseline frames and counts of 0/1/0/0/1 afterward for safe, entry, held, safe and re-entry. Both probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites, including shadow bell and Comet fairness. Last full native regression: 106/106 about 02:18 SGT.

## Cycle 260 - Mission Guardian arrival cue (1458817)
- What: a low bell marks the start of the Guardian fight in Mission while the Palace track fades in. No change to encounter timing or HP.
- Verdict: improved. tools/w26_c260_guardian_arrival.gd measured 0/0/0 bells before and 0/1/1 after at frost start, fight entry and the next frame. The Guardian spawned with the same four HP. Both probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites including Guardian feedback, eclipse rings and world music. Last full native regression: 106/106 about 02:18 SGT.

## Cycle 261 - audible frost-route transition (49cf815)
- What: the frost route in Mission starts with a short bright cue that contrasts with the later low Guardian bell. The music swap, phase timing and callout are unchanged.
- Verdict: improved. tools/w26_c261_frost_transition.gd measured zero star cues before and one on the new route, still one on the next frame. Both builds reached phase 1 with THE SKY SHIFTS. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites including world music and the Guardian. Last full native regression: 106/106 about 02:18 SGT.

## Cycle 262 - sky treat sound (69a0aba)
- What: a treat collected at the existing SKY TREAT height uses a brighter pitch, without adding another clip or changing pickup rules.
- Verdict: improved. tools/w26_c262_sky_treat.gd measured 1.00x for both baseline pickups versus 1.00x grounded and 1.16x airborne after. Each case still collected one treat. Both standalone probes emitted resource cleanup warnings at exit.
- Validation: full native regression 106/106 in three batches (36/36 + 36/36 + 34/34).

## Cycle 263 - audible one-more-treat cue (3e8df93)
- What: the grounded pickup that brings a chain to two treats uses a slightly higher pitch. The third keeps the established chain payoff, airborne pickup retains its own cue, and clusters still play only one pickup chime per frame.
- Verdict: improved. tools/w26_c263_chain_build.gd measured pickup pitches of 100/112/100/100 instead of 100/100/100/100; four treats and the +25 chain bonus matched. The treat-shower probe retained one cue and its callout. Standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 about 03:15 SGT.

## Cycle 264 - audible chain payoff while the magnet is active (2699e10)
- What: completing a chain with a magnet already active gives the pickup a brighter payoff tone. New magnet activation keeps its own chime and no second pickup clip is added.
- Verdict: improved. tools/w26_c264_active_magnet_chain.gd measured one 1.28x pickup cue instead of one 1.00x cue for an already-active magnet. Fresh activation, muted playback, +25 bonuses and magnet timing were unchanged. Both standalone probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites. Last full native regression: 106/106 about 03:15 SGT.

## Cycle 265 - distinguish a daily streak clear (cf25b13)
- What: a Daily Ritual clear that extends yesterday's streak uses a brighter chime. A first clear or same-day replay keeps its ordinary cue. Streak accounting is unchanged.
- Verdict: improved. tools/w26_c265_daily_streak_tone.gd measured 1.00x / 1.19x / 1.00x for first clear, streak extension and replay, instead of three identical cues. Streak values still read 1 / 2 / 2. Both standalone probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including Daily Ritual. Last full native regression: 106/106 about 03:15 SGT.

## Cycle 266 - music returns for the story crossing (72cc658)
- What: accepting the story encounter and starting its crossing brings back the current moon's music with the short fade. The encounter still pauses the music, and mute remains silent.
- Verdict: improved. tools/w26_c266_crossing_music.gd found the run track stopped on the encounter in both builds. It stayed stopped in the audible baseline crossing, then played the Meadow loop after the change. The muted crossing stayed silent.
- Validation: 7/7 targeted suites including crossing visuals and the Pearl route. Last full native regression: 106/106 about 03:15 SGT.

## Cycle 267 - resume the musical phrase at the crossing (4b8c6eb)
- What: a story encounter remembers where the moon loop stopped. Starting the crossing now fades back into that phrase rather than repeating the opening.
- Verdict: improved. tools/w26_c267_crossing_resume.gd measured the same stop at 12.10s, followed by 0.19s of the loop on baseline versus 12.38s on the new build. The encounter stayed quiet in both cases. Both standalone probes emitted cleanup warnings at exit.
- Validation: 8/8 targeted suites including pause, crossing, Pearl route and world music. Last full native regression: 106/106 about 03:15 SGT.

## Cycle 268 - separate near-miss and pickup sounds (77f4b54)
- What: a near miss starts at a deeper pitch than an ordinary pickup and still climbs over consecutive dodges. The score and streak window are untouched.
- Verdict: improved. tools/w26_c268_near_miss_tone.gd measured 0.76x / 0.88x / 0.76x for first dodge, streak and reset versus 1.00x / 1.12x / 1.00x before. The same callouts and +15 per dodge remained. Both standalone probes emitted cleanup warnings at exit.
- Validation: full native regression 106/106 in three batches (36/36 + 36/36 + 34/34).

## Cycle 269 - quiet landing cue (c38a3fc)
- What: a soft, short sound marks the frame Mochi's feet meet the track. It is much quieter than reward and hazard sounds and respects mute; the jump controls, timing and visuals are unchanged.
- Verdict: improved. tools/w26_c269_landing_cue.gd measured no cue before and one at -25dB across two landing/grounded frames after. Landing height and velocity reached zero in both cases, and mute queued nothing. Both probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites, including jump buffer and cue pass. Last full native regression: 106/106 about 04:16 SGT.

## Cycle 270 - audible landing after the Meadow crossing hop (bc5b9a4)
- What: the scripted Meadow crossing hop now uses the same quiet touchdown cue as ordinary jumps. The playable Sea exit stays on the normal motion path and does not get a duplicate cue.
- Verdict: improved. tools/w26_c270_crossing_landing.gd measured the same 4.34 peak and grounded outcome, but the crossing now queued one landing cue instead of none. The original landing probe still passed, including mute. Standalone probes emitted resource cleanup warnings at exit.
- Validation: 7/7 targeted suites including crossing and the Pearl route. Last full native regression: 106/106 about 04:16 SGT.

## Cycle 271 - cue for the Meadow launch-pad takeoff (e5d0daa)
- What: the scripted launch from the Meadow bridge uses a soft jump cue, paired with the existing landing cue. No change to jump timing or movement.
- Verdict: improved. tools/w26_c271_crossing_takeoff.gd measured jump then landing after versus only landing before, with the same 4.34 peak and grounded finish. The isolated landing probe still passed. The standalone probes emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including crossing and the Pearl route. Last full native regression: 106/106 about 04:16 SGT.

## Cycle 272 - clean audio on an immediate rebound (c7573bc)
- What: when a buffered jump fires on the landing frame, the takeoff cue plays without the overlapping touchdown sound. Landing normally still plays its cue.
- Verdict: improved. tools/w26_c272_buffered_jump_sound.gd recorded two simultaneous clips before and one jump clip after for the same rebound. The ordinary landing clip, velocity and buffer reset were unchanged. The baseline probe emitted cleanup warnings at exit.
- Validation: 7/7 targeted suites including jump buffer and touch cancel. Last full native regression: 106/106 about 04:16 SGT.

## Cycle 273 - distinguish a Guardian miss by ear (2a69a63)
- What: an off-lane shot during an unspent firing window now has a quiet fly-by cue rather than silence, distinct from a shield deflection or a hit.
- Verdict: improved. tools/w26_c273_guardian_miss.gd compared silence before to a 0.58x whoosh at -23 dB after. The blocked and hitting clips, HP outcomes, and feedback text were unchanged. Standalone probe emitted cleanup warnings.
- Validation: 7/7 targeted campaign, game-feel, cue and Guardian suites. Last full native regression: 106/106 about 04:16 SGT.

## Cycle 274 - acknowledge an extra shield without implying new protection (9100e3d)
- What: an extra shield gives a quiet shield note instead of the full ordinary treat sound. The first shield's equip note stays unchanged.
- Verdict: improved. tools/w26_c236_shield_tone.gd measured the spare changing from 1.0x at -8 dB to 0.72x at -20 dB, the first shield unchanged at 0.72x and -8 dB, and muted still silent. Both pickups were consumed and kept protection. Standalone probes emitted cleanup warnings.
- Validation: full native regression 106/106 at 05:16 SGT, in four batches (28/28/28/22).

## Cycle 275 - clean story bridge-piece handoff (bbd96ed)
- What: the automatic next chapter keeps the bridge-piece reward chime clear rather than layering the standard run-start whoosh over it. A fresh start keeps its whoosh.
- Verdict: improved. tools/w26_c275_piece_handoff.gd measured piece plus whoosh before versus only the piece after the Meadow crossing. Chapter increment, piece count, and the next music track starting were unchanged. Standalone probe emitted cleanup warnings in both runs.
- Validation: 7/7 targeted campaign, cue, game-feel, music and pause suites. Last full native regression: 106/106 at 05:16 SGT.

## Cycle 276 - one payoff chime for a shared milestone frame (993c4dd)
- What: when gold unlocks on the frame of a new score best or big distance milestone, the identical celebration sound no longer stacks. An unshared gold unlock keeps its chime.
- Verdict: improved. tools/w26_c276_gold_best_overlap.gd measured 2 simultaneous star clips before and 1 after for each of the two overlaps. Solo gold stayed at 1; milestone and unlock state were unchanged. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted campaign, pause, session, systems, feel and cue suites. Last full native regression: 106/106 at 05:16 SGT.

## Cycle 277 - clear audio handoff from Guardian to finale (af10bd9)
- What: the final blow uses the dedicated finale sound without overlapping the regular hit clip. Other hits retain their normal cues.
- Verdict: improved. tools/w26_c277_finale_handoff.gd measured two simultaneous sounds before versus just finale_start after the last hit. Ordinary impact, HP loss and finale state matched the baseline. Also refreshed the c246/c251 probes' old silence expectations for the c273 fly-by.
- Validation: 7/7 targeted native suites. Standalone before/after and legacy cue probes passed their expected outcome checks, some with resource cleanup warnings. Last full native regression: 106/106 at 05:16 SGT.

## Cycle 278 - avoid contradictory shadow cues (cdf3224)
- What: if a treat offsets the same frame's shadow approach, the recovery cue no longer plays over a danger warning. A sustained threat still warns on entry.
- Verdict: improved. tools/w26_c278_shadow_overlap.gd measured warning + coin + relief before versus coin + relief after the same-frame recovery. The no-pickup warning, shadow gaps and warning state matched; entry/re-entry and muted recovery checks still passed. Some standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:16 SGT.

## Cycle 279 - distinct slide-entry sound (eccdd5e)
- What: the slide begins with a lower, softer whoosh so it doesn't share the same sound as starting a run.
- Verdict: improved. tools/w26_c225_slide_cue.gd measured identical 1.0x pitches before and a 0.72x slide versus 1.0x run start after. There was still no retrigger on a held slide, the timer refreshed identically, and the next new slide still sounded. Standalone probe emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:16 SGT.

## Cycle 280 - distinct comet bridge drop (1c6b858)
- What: the bridge drop uses a deeper whoosh than ordinary movement, separate from the earlier crack.
- Verdict: improved. tools/w26_c247_bridge_warning.gd measured 1.0x drop pitch before and 0.57x after, with the same warning clip, collapse outcome and cue order. Baseline standalone probe emitted cleanup warnings.
- Validation: full native regression 106/106 at 06:16 SGT, in four batches (28/28/28/22), including grounded and jumping bridge cases.

## Cycle 281 - the first falling star marks the start of the catch (cce61c4)
- What: a soft, low star note marks the first falling star. Later spawns stay silent and catches still have their separate melody.
- Verdict: improved. tools/w26_c281_starlight_arrival.gd measured no spawn cue before and exactly one at -20 dB after, with zero cues when muted and identical spawn and catch counts. The five-note catch probe still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites including star storm. Last full native regression: 106/106 at 06:16 SGT.

## Cycle 282 - quiet feedback for a grounded lane change (73d5e01)
- What: a successful lane shift while running on the ground gets a soft shuffle. An already-blocked shift at the outside edge remains silent; aerial and sliding shifts do not add a second movement sound.
- Verdict: improved. tools/w26_c282_lane_audio.gd measured silence before and a single 1.15x whoosh at -28 dB for grounded left and right moves after. Lane results, silent edge/air cases and mute behavior were unchanged. The standalone probe emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:16 SGT.

## Cycle 283 - distinguish the distance tape by ear (811ffb0)
- What: a distance record without a simultaneous score or big distance milestone gets a higher note than the regular milestone chime. A shared milestone still sounds only once.
- Verdict: improved. tools/w26_c235_tape_cue.gd measured a 1.33x solo finish note instead of 1.0x, with one 1.0x clip for the shared case before and after. The tape cleared and the same record feedback appeared in both versions. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:16 SGT.

## Cycle 284 - audible progression through the speed milestones (b252d67)
- What: the middle speed milestone has a brighter whoosh than the first, rising toward the existing top-speed cue without changing speed or thresholds.
- Verdict: improved. tools/w26_c241_cap_tone.gd measured the middle note at 1.13x after versus 1.0x before, with the first still 1.0x and all three mode caps still 1.28x. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites including the difficulty matrix. Last full native regression: 106/106 at 06:16 SGT.

## Cycle 285 - distinguish the mission completion from a catch (815d50d)
- What: the mission result chimes with a reward note rather than an ordinary starlight pickup, distinguishing the completion from the catches that just preceded it.
- Verdict: improved. tools/w26_c285_mission_resolve.gd measured one star clip before and one pitched piece clip after. Completion text and end state remained intact; mute played nothing. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:16 SGT.

## Cycle 286 - a silver bell reprise for the reunion (292f794)
- What: the story closes with the silver bell in a higher, softer register instead of the ordinary starlight pickup sound.
- Verdict: improved. tools/w26_c286_reunion_bell.gd measured a star clip at 1.0x and -8 dB before and a bell at 1.33x and -16 dB after, distinct from the checkpoint bell at its default pitch and volume. Mute, the card being shown, the ended run and the level reset were unchanged. Standalone probes emitted cleanup warnings.
- Validation: full native regression 106/106 at 07:17 SGT (28/28/28/22).

## Cycle 287 - audible end to post-hit protection (57f6e80)
- What: a very quiet cue marks the instant the short post-hit guard ends, without relying on the flicker.
- Verdict: improved. tools/w26_c287_guard_end.gd measured zero cues before and one at -28 dB on the release frame after, no repeat or muted playback, and identical guard timer values. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:17 SGT.

## Cycle 288 - soft heads-up for an upcoming shield (f4431bb)
- What: a light bell flags a shield appearing ahead when Mochi isn't already protected. It doesn't imply the shield has been collected and doesn't sound for a spare.
- Verdict: improved. tools/w26_c288_shield_ahead.gd measured silence before and one -26 dB cue after for an unprotected runner. No playback when muted or already shielded; each case still spawned one token without changing protection.
- Validation: 6/6 targeted native suites including the difficulty matrix. Last full native regression: 106/106 at 07:17 SGT.

## Cycle 289 - clean magnet activation cue (92ce281)
- What: if the first treat collected that frame activates the magnet, its activation chime replaces the ordinary treat sound instead of playing over it.
- Verdict: improved. tools/w26_c231_magnet_cue.gd and tools/w26_c264_active_magnet_chain.gd measured one activation clip instead of two coincident clips. A chain while already active kept its own pitched note, mute stayed silent, and +25 and timer outcomes were unchanged. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:17 SGT.

## Cycle 290 - sharpen the aimed bolt release (f02f486)
- What: the aimed bolt releases with a higher whoosh than the low eclipse ring, giving the two jump hazards more distinct sounds.
- Verdict: improved. tools/w26_c290_bolt_release.gd measured a rise from 1.0x to 1.25x for the release only. The original warning and single bolt in the locked lane were unchanged. Both standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites, including Guardian aim and shadow bolt. Last full native regression: 106/106 at 07:17 SGT.

## Cycle 291 - keep simultaneous star catches from spiking the mix (10691bc)
- What: when several starlight catches land on one frame, the lead note plays normally and the other notes form a quieter chord. A catch on its own stays at its old level.
- Verdict: improved. tools/w26_c291_star_chord.gd measured three simultaneous notes at -8 dB before versus -8/-17/-17 dB after. The pitches and four catches including the next solo note matched. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:17 SGT.

## Cycle 292 - mark the last mission mochi (8ea9bb2)
- What: the sixth mochi has a brighter pickup note when it leads the frame, marking that the goal was met before the frost transition sounds.
- Verdict: improved. tools/w26_c292_last_mochi.gd measured 1.0x before and 1.34x after for the sixth mochi. The fifth still played at 1.0x, and count, phase and frost transition chime were unchanged. Both standalone probes emitted cleanup warnings.
- Validation: full native regression 106/106 at 08:17 SGT (28/28/28/22).

## Cycle 293 - a gentler cue for the Tide Pearl crossing (b91e988)
- What: finding the Tide Pearl and taking the calmer sea route starts with a lower, softer chime than other bridge crossings.
- Verdict: improved. tools/w26_c293_tide_pearl.gd measured the Sea cue at 0.74x/-13 dB after versus 1.0x/-8 dB before; Meadow stayed at 1.0x/-8 dB. Music and the two playable Sea exit hazards were unchanged. Both standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites, including Sea hazards and world music. Last full native regression: 106/106 at 08:17 SGT.

## Cycle 294 - a distinct cue for the silver lantern (48b2be8)
- What: reaching Chang'e's lantern gives it a soft bell, distinct from finding the Moon Dew vial and from the checkpoint bell.
- Verdict: improved. tools/w26_c294_lantern.gd measured the lantern cue changing from the shared 0.75x star to a 1.52x bell. The Meadow cue, choices, pending chapter advance and silence of the music on the card were unchanged. Baseline standalone probe emitted cleanup warnings.
- Validation: 6/6 targeted native suites, including campaign and checkpoint bell. Last full native regression: 106/106 at 08:17 SGT.

## Cycle 295 - brighten the firefly rescue cue (a6bd6d5)
- What: choosing to free the firefly has a bright, soft chime instead of the standard crossing sound.
- Verdict: improved. tools/w26_c295_firefly_release.gd measured the rescue cue at 1.50x instead of the shared 1.0x. The Silver Lantern crossing stayed at 1.0x; both cases entered their crossing with music playing. The candidate standalone probe emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:17 SGT.

## Cycle 296 - clear the result cue when retrying (f42170f)
- What: pressing the main action to start a new attempt clears any lingering result audio. Pausing, resuming and starting a story crossing keep their existing paths.
- Verdict: improved. tools/w26_c296_retry_audio.gd measured bell + whoosh on the retry before and only the whoosh after. The card still rang the bell, retry restored three hearts, and music started normally. Candidate standalone run emitted cleanup warnings.
- Validation: 6/6 targeted native suites, including checkpoint bell, campaign, session and music. Last full native regression: 106/106 at 08:17 SGT.

## Cycle 297 - a distinct sound-on confirmation (d15e5bf)
- What: enabling audio gives a soft high confirmation instead of the standard full-level treat sound. Muting is still silent.
- Verdict: improved. tools/w26_c297_unmute_tone.gd measured 1.47x/-18 dB after vs. 1.0x/-8 dB before for the toggle, with both labels and immediate silence on mute unchanged. The music probe still verified resume from about 11s and silence while paused. Some standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:17 SGT.

## Cycle 298 - a distinct cue for the Eclipse Key (9f44d3e)
- What: accepting the Eclipse Key uses a soft reward chime rather than the ordinary crossing note as the Palace route opens.
- Verdict: improved. tools/w26_c298_eclipse_key.gd measured the shared 1.0x star before and a 1.07x piece clip after, with the Lantern cue, crossing start and music unchanged. Baseline standalone probe emitted cleanup warnings.
- Validation: full native regression 106/106 at 09:17 SGT (28/28/28/22).

## Cycle 299 - clear the card chime on crossing acceptance (bbdb101)
- What: accepting the story choice quickly clears the card's discovery sound rather than playing it over the crossing cue.
- Verdict: improved. tools/w26_c299_crossing_overlap.gd measured both chimes after acceptance before versus only the crossing chime after. Both played the discovery cue on the card and began the crossing with music. The music probe verified resume from 12.10s to 12.29s rather than restarting. Some standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:17 SGT.

## Cycle 300 - prevent stacked foot shuffles on rapid lane changes (e5b69fa)
- What: rapidly changing lanes lets one foot-shuffle clip finish before sounding another. Input and lane movement do not wait for the clip.
- Verdict: improved. tools/w26_c300_lane_burst.gd measured four overlapping shuffles before and one after the same four accepted moves. Final lane matched, and the next move after the clip finished sounded again. The grounded/edge/aerial/mute probe still passed. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:17 SGT.

## Cycle 301 - distinguish a last-heart shield save (00b4fee)
- What: when a shield saves Mochi on the last heart, the absorption cue is brighter than on a routine shield save.
- Verdict: improved. tools/w26_c301_last_heart_save.gd measured 1.28x after versus the standard 1.0x before on the last heart, with 1.0x still used for the normal save. Heart totals, shield consumption, running state and feedback were unchanged. The standalone baseline emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:17 SGT.

## Cycle 302 - a softer missed-chain cue (781cb50)
- What: an almost-complete treat chain timing out is a quiet miss rather than a full-level danger-like sound.
- Verdict: improved. tools/w26_c302_chain_audio.gd measured the chain cue reduced from -8 dB to -18 dB, with the same reset and text. A single-treat timeout remains silent; the magnet expiry overlap probe still found a single cue. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:17 SGT.

## Cycle 303 - separate Daily replay and first-clear sounds (5b05d02)
- What: reaching the goal on a same-day replay has a softer, lower note instead of the first-clear cue. The first clear and streak extension keep their notes.
- Verdict: improved. tools/w26_c265_daily_streak_tone.gd measured a same-day replay at 0.87x after instead of 1.0x, with first clear 1.0x and streak extension 1.19x unchanged. Streak totals and ended state matched. Both standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites including Daily Ritual. Last full native regression: 106/106 at 09:17 SGT.

## Cycle 304 - finish music fades independently from visual motion (8814802)
- What: the music reaches normal listening level with reduced motion or light mode enabled. The audio fade no longer sits behind the visual-effects check.
- Verdict: improved. tools/w26_c304_motion_music.gd measured both comfort modes getting stuck at -21.76 dB before, vs. advancing through -18.88 dB to -16 dB after, matching the unchanged full-effects ramp. Both standalone probes emitted cleanup warnings.
- Validation: full native regression 106/106 at 10:18 SGT (28/28/28/22).

## Cycle 305 - one chime for the gold unlock and distance tape (2ab9b56)
- What: when crossing the personal distance tape also unlocks gold, the unlock chime plays on its own. A tape crossed separately still gets its bright cue.
- Verdict: improved. tools/w26_c305_gold_tape.gd measured a 1.0x and 1.33x star playing together before, and one 1.0x star after, with the gold state and cleared tape unchanged. The separate tape and score-best overlap probes still passed. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:18 SGT.

## Cycle 306 - mark the open window with one hit left (d0f580d)
- What: the shield opening sounds brighter when one more hit will start the finale. Other openings still use the usual cue.
- Verdict: improved. tools/w26_c306_last_guardian_window.gd measured a 1.24x cue in the 1-HP case instead of the standard 1.0x. Regular pitch, one cue per window, shield state and HP were unchanged.
- Validation: 6/6 targeted native suites including Guardian aim, feedback and HUD. Last full native regression: 106/106 at 10:18 SGT.

## Cycle 307 - no false loss sound on a same-frame magnet handoff (324f104)
- What: when a chain restores the magnet on its expiry frame, only the activation sounds. A magnet that expires without a replacement still plays its lower loss cue.
- Verdict: improved. tools/w26_c307_magnet_reactivate.gd measured powerdown + piece before vs. piece only after on same-frame reactivation, with the same 3.0-second magnet and +25 bonus. Ordinary expiry and overlapping chain expiry cues stayed intact. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:18 SGT.

## Cycle 308 - prioritize the Guardian bolt warning in the mix (53396bd)
- What: the shield closure is quieter so the simultaneous aimed-bolt warning has room to be heard. Both cues still play.
- Verdict: improved. tools/w26_c308_guardian_warning_mix.gd measured two -8 dB cues at closure before, and the closure at -19 dB vs. warning at -8 dB after. The opening cue and shield state were unchanged. Both standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:18 SGT.

## Cycle 309 - lower the shot cue during the defensive phase (a642868)
- What: player shots during a closed shield sound quieter so attack warnings take priority. Shots fired during the open shield keep their normal cue.
- Verdict: improved. tools/w26_c309_closed_fire.gd measured the closed-window shot at -15 dB after versus -8 dB before, open-window shots still at -8 dB, and the same pitch, two projectiles across the two shots, and 0.3-second cooldown. Both standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:18 SGT.

## Cycle 310 - separate the last-heart warning from the impact (51f87cc)
- What: the last-heart tone is quieter than the impact it accompanies, instead of two full-level clips on the same hit.
- Verdict: improved. tools/w26_c310_last_heart_mix.gd checked -8 dB impact plus -17 dB warning, unchanged ordinary/defeat impact and mute, and the expected heart and run state. Standalone probe emitted cleanup warnings.
- Validation: full native regression 106/106 at 11:21 SGT. The first batch was interrupted at 26 passes and resumed on the same candidate before the remaining batches.

## Cycle 311 - different deflection cue after two hits (5259eb6)
- What: a deflection after two hits in the same green window sounds lower than a closed-shield deflection, so the two reasons to wait have distinct cues.
- Verdict: improved. tools/w26_c311_spent_window_note.gd measured 1.41x vs. the original shared 1.65x for the spent window. Closed deflection, fly-by, damage hit, mute and the HP and feedback outcomes stayed the same. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:21 SGT.

## Cycle 312 - reflect downward speed in the landing cue (33184aa)
- What: faster descents sound a little firmer on contact, while light landings keep their quiet cue. An immediate buffered rebound still uses only its takeoff sound.
- Verdict: improved. tools/w26_c312_landing_weight.gd measured both cases at -25 dB before, and -25 dB for the soft landing vs. -21 dB for the firm landing after. Both stopped at the same height and velocity; mute and rebound probes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites including jump buffer. Last full native regression: 106/106 at 11:21 SGT.

## Cycle 313 - give the Meadow bridge hop a firmer touchdown (b2b5fc7)
- What: the scripted Meadow bridge hop now uses the same speed-based landing mix as regular jumps, rather than the lightest touchdown note after a large hop.
- Verdict: improved. tools/w26_c271_crossing_takeoff.gd measured the same 4.34 peak and grounded finish, with touchdown -21 dB instead of -25 dB and unchanged takeoff at -15 dB. The ordinary soft vs. firm landing probe still passed. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites including campaign, jump buffer and Sea hazards. Last full native regression: 106/106 at 11:21 SGT.

## Cycle 314 - clear the card sound before a fresh journey (015d157)
- What: the New Journey button clears lingering card audio before the new run, matching the clean retry handoff.
- Verdict: improved. tools/w26_c314_fresh_audio.gd measured bell plus whoosh before and only whoosh after starting a new journey from the first chapter's retry card. The card still rang, and the new run had three hearts, restored music and a fresh checkpoint. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites including campaign, checkpoint bell and session. Last full native regression: 106/106 at 11:21 SGT.

## Cycle 315 - a quiet sound at the jump crest (0ba19c1)
- What: a soft high note marks the top of the jump, complementing takeoff and touchdown even in reduced motion. The sparkle is still gated by the visual comfort settings.
- Verdict: improved. tools/w26_c315_apex_audio.gd measured one new crest clip after takeoff, with no clips when muted and the same measured descent in both runs. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites including jump buffer. Last full native regression: 106/106 at 11:21 SGT.

## Cycle 316 - mark the crest of the scripted Meadow hop (b36d3d2)
- What: the Meadow bridge hop uses the same quiet crest note as normal jumps, in between its takeoff and touchdown.
- Verdict: improved. tools/w26_c316_crossing_crest.gd measured two cues before versus takeoff, one -30 dB crest, and touchdown after, at the same 4.34 peak and grounded finish. Both standalone runs emitted cleanup warnings. Dropped a different candidate whose evidence required a manually staged unattached airborne state.
- Validation: full native regression 106/106 at 12:23 SGT (27/27/27/25) on the crossing change.

## Cycle 317 - audible final-second chain reminder (51473df)
- What: a quiet bright note marks the last second to complete a two-treat chain, matching the existing bar warning without requiring the player to watch it.
- Verdict: improved. tools/w26_c317_chain_warning.gd measured one -26 dB cue where the two-treat chain enters its last second. No repeat within that second, no cue on a single treat, and the same lost-chain sound and reset at zero. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:23 SGT.

## Cycle 318 - match audible warnings to the active timer (82e27a8)
- What: a quiet note sounds in the magnet's final second. While the magnet owns the timer bar, it takes priority over the chain reminder, matching the visual warning.
- Verdict: improved. tools/w26_c318_magnet_warning.gd measured the shared warning frame playing a chain coin before and one magnet note at -25 dB after. The cue did not repeat and expiry sounded unchanged. The independent chain cue still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:23 SGT.

## Cycle 319 - mark the end of a grounded slide (96cb56a)
- What: a very quiet higher whoosh marks standing up after a slide, distinct from the deeper slide entry cue.
- Verdict: improved. tools/w26_c319_slide_release.gd measured silence before and one -30 dB cue on the slide-end frame after, with no repeat and the same timer. The baseline standalone run emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:23 SGT.

## Cycle 320 - identify the aimed-bolt clear by sound (031a861)
- What: jumping the Guardian's aimed bolt plays a lower clear cue than jumping a standard block, and is distinct from the higher eclipse ring cue.
- Verdict: improved. tools/w26_c320_bolt_clear.gd measured 1.08x for the aimed bolt after vs. 1.24x before, and an unchanged 1.24x block cue. Both still earned +20 once and preserved all hearts. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites including jump buffering, Guardian aim and shadow bolt. Last full native regression: 106/106 at 12:23 SGT.

## Cycle 321 - avoid chime overlap at the partial distance goal (3d73c25)
- What: crossing the 250m leg without enough treats no longer adds a second chime if the personal record already sounds on that frame.
- Verdict: improved. tools/w26_c321_distance_overlap.gd measured 0.84x plus 1.33x before versus only 1.33x for the shared distance-record case after. Unshared 250m progress and a complete gold unlock retained their separate cues. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:23 SGT.

## Cycle 322 - keep a shared treat progress beat to one chime (f4319f6)
- What: the partial ten-treat goal no longer adds a star chime when the same frame already played a score-best chime. Standalone progress and full gold clear keep their audio.
- Verdict: improved. tools/w26_c322_treat_progress_mix.gd measured two star clips before vs. one after on the shared score-best frame. Both unshared cases stayed at one, with the same pickup and unlock outcomes. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 13:24 SGT (27/27/27/25).

## Cycle 323 - one chime for the distance tape and partial treat goal (0da7b94)
- What: a partial ten-treat goal that lands on the personal distance tape frame no longer adds a competing chime, even after the tape has been cleared from the track.
- Verdict: improved. tools/w26_c323_treat_tape.gd measured two star clips before vs. one after. Unshared treat progress, full gold clear and the previously fixed score-best overlap kept their single cue and the same treat and unlock outcomes. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:24 SGT.

## Cycle 324 - keep the sky-treat pickup clear at the crest (5b59f04)
- What: when a treat is caught at the jump crest, only the pickup sound plays. The quiet crest note is unchanged without a pickup, and the visual sparkle keeps its existing gate.
- Verdict: improved. tools/w26_c324_crest_pickup_mix.gd measured crest plus pickup before versus pickup only after, with identical crest height and collection. The unshared crest and mute probe still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:24 SGT.

## Cycle 325 - one jump cue while clearing a hazard at the crest (dd6b0f8)
- What: a scored hazard clear at the jump crest gets its clear sound without the overlapping crest note. A solo crest still sounds normally.
- Verdict: improved. tools/w26_c325_crest_ring_mix.gd measured ring clear plus crest before versus only the ring clear after, with the same +20 bonus and height. The separate pickup overlap still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:24 SGT.

## Cycle 326 - give the top-speed sound room to stand out (a93e98b)
- What: early speed increases use quieter cues than the speed cap, so the highest speed has its own emphasis without raising the maximum sound level.
- Verdict: improved. tools/w26_c326_ramp_mix.gd measured -14, -11 and -8 dB instead of -8 dB at all three steps. The pitch sequence and top-speed volume in all three modes were unchanged. Candidate standalone run emitted cleanup warnings.
- Validation: 6/6 targeted native suites including the difficulty matrix. Last full native regression: 106/106 at 13:24 SGT.

## Cycle 327 - keep the shadow warning clear of magnet expiry (dd6d7d7)
- What: when the shadow enters danger range as the magnet expires, the shadow warning plays alone. Safe expiry still sounds normally.
- Verdict: improved. tools/w26_c327_shadow_magnet_mix.gd measured the two simultaneous clips at 0.80x and 0.68x before versus only the 0.68x warning after, with the same timer and warning state. Neighboring recovery and magnet-reactivation probes passed. Standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 14:18 SGT (27/27/27/25).

## Cycle 328 - avoid overlapping near-miss notes (d9c8097)
- What: simultaneous near misses play one chime pitched for the resulting streak, rather than competing notes.
- Verdict: improved. tools/w26_c328_dodge_pair.gd measured two notes before and the single higher streak note after, with the same +30 and streak of two. The separate-frame streak still sounded each time and reset correctly. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:18 SGT.

## Cycle 329 - balance the near-miss and pickup mix (045af64)
- What: a near miss that shares the frame with a treat now plays a softer note alongside the pickup instead of two full-level notes.
- Verdict: improved. tools/w26_c329_dodge_pickup_mix.gd measured -8/-8 dB before and -8/-17 dB after, with unchanged pitches, one treat, +30 and the resulting streak of two. The dodge-only case still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:18 SGT.

## Cycle 330 - distinguish the final hit by sound (11c199c)
- What: a final hit in Chase or Mission plays a deeper impact, while a surviving hit and the Story checkpoint bell keep their own sounds.
- Verdict: improved. tools/w26_c330_fatal_impact.gd measured a 0.82x fatal impact after instead of 1.0x, with the same end state, surviving impact, Story bell and mute behavior. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:18 SGT.

## Cycle 331 - consistent fatal impact on one-hit routes (51629c3)
- What: the fatal impact in Daily and the three standard endless modes now matches the heavier last-heart cue in Chase and Mission.
- Verdict: improved. tools/w26_c331_defeat_consistency.gd measured the normal-mode defeat cue at 0.82x after, matching Chase and Mission, instead of 1.0x. The correct hazard advice, stopped run and silent mute case were unchanged. Candidate standalone run emitted cleanup warnings.
- Validation: 6/6 targeted native suites including Daily Ritual. Last full native regression: 106/106 at 14:18 SGT.

## Cycle 332 - a lower defeat cue when the shadow catches up (0a9d4ca)
- What: the shadow catching you in Chase has a lower ending sound than a fatal collision. The Story checkpoint bell stays as it was.
- Verdict: improved. tools/w26_c332_shadow_defeat.gd measured 1.0x before and 0.65x after for the Chase catch, with unchanged result text, mute behavior and Story bell. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:18 SGT.

## Cycle 333 - balance the treat and breathing-room sounds (47d6192)
- What: the relief note is softer when a treat pushes the shadow back, avoiding two full-level clips on the same pickup.
- Verdict: improved. tools/w26_c333_relief_mix.gd measured the relief note at -15 dB instead of -8 dB, with the pickup unchanged at -8 dB, the same gap and text, and no cue when muted. Standalone probes emitted cleanup warnings.
- Validation: full native regression 106/106 at 15:26 SGT (27/27/27/25).

## Cycle 334 - one shield cue for simultaneous pickups (5d4dfe0)
- What: if two shield tokens are collected together, the equip sound isn't doubled by the spare sound. A separate spare pickup still sounds softly.
- Verdict: improved. tools/w26_c334_shield_pair.gd measured -8 and -20 dB clips before versus the single -8 dB clip after, with both tokens consumed and protection unchanged. Separate equip, spare and mute checks still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:26 SGT.

## Cycle 335 - hear the save when a shield is spent instantly (7c42ac4)
- What: if a newly collected shield absorbs a hit on the same frame, the save is heard without the overlapping equip cue.
- Verdict: improved. tools/w26_c335_shield_impact_mix.gd measured pickup plus absorption before versus absorption alone after, with the same shield consumption, hearts and save text. Solo, dual-token, spare and mute checks still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:26 SGT.

## Cycle 336 - avoid sounding a guard release on instant renewal (0af335b)
- What: when a hit immediately renews post-hit protection, the old guard-release sound no longer competes with the impact.
- Verdict: improved. tools/w26_c336_guard_refresh.gd measured release plus impact before versus impact alone after, with the same 1.2-second guard and two hearts. A true release still sounds exactly once and muted play stayed silent. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:26 SGT.

## Cycle 337 - distinguish standing up from jumping out of a slide (78acf30)
- What: a slide ending on the jump's takeoff frame no longer plays the grounded stand-up cue. A slide ending on the ground still has its quiet release sound.
- Verdict: improved. tools/w26_c337_slide_jump.gd measured one false stand-up clip before and none after the jump input; the ordinary grounded release probe still measured exactly one cue with the same timer. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites including jump buffer. Last full native regression: 106/106 at 15:26 SGT.

## Cycle 338 - keep world music moving across loop seams (702d83c)
- What: world music wraps in the audio mixer at the existing WAV seam, instead of ending playback and waiting for a frame callback to restart it.
- Verdict: improved. tools/w26_c338_music_seam.gd checked all six tracks around their ends, with six end signals before and zero after. Each track wrapped to its beginning and kept playing. This was a playback-state measurement, not a listening test. Both standalone probes emitted cleanup warnings.
- Validation: full native regression 106/106 at 16:24 SGT (27/27/27/25). The first batch resumed on the same candidate after a tool timeout at 26 passes.

## Cycle 339 - mark the Moon Dew vial filling (db4c99e)
- What: the sixth Meadow dew has a bright pickup cue before the discovery card appears, so filling the vial stands apart from gathering ordinary dew.
- Verdict: improved. tools/w26_c339_last_dew.gd measured 1.31x for the sixth drop after versus 1.0x before. The fifth stayed at 1.0x, and the dew count, advance state and discovery card cue matched. Candidate standalone run emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:24 SGT.

## Cycle 340 - mark the full bridge-piece set (588c0f6)
- What: earning the last bridge piece has a brighter reward note than the individual pieces before it.
- Verdict: improved. tools/w26_c340_final_bridge_piece.gd measured both notes at 1.0x before and only the fifth piece changing to 1.26x after. Piece counts, the two chapter advances and music playback matched. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:24 SGT.

## Cycle 341 - distinguish a treat shower without adding a second note (6eb13b2)
- What: collecting three treats on a frame brightens the existing pickup note when one is queued, instead of adding any overlapping clip.
- Verdict: improved. tools/w26_c341_shower_note.gd measured one 1.40x cue after versus one 1.0x cue before, with the same three treats, +25 bonus and shower callout. The next pickup and the standalone magnet cues still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:24 SGT.

## Cycle 342 - no ground shuffle during takeoff (a3f6740)
- What: changing lanes right after triggering a jump no longer plays the ground shuffle while the character is already rising.
- Verdict: improved. tools/w26_c342_lane_takeoff.gd measured takeoff plus shuffle before and only takeoff after, with the same lane and launch velocity. The grounded, edge, aerial, mute and rapid-input probes still passed. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:24 SGT.

## Cycle 343 - let the hit sound lead at the jump crest (1454e97)
- What: a hit that costs a heart on the jump-crest frame plays its damage feedback without a competing crest note.
- Verdict: improved. tools/w26_c343_crest_damage.gd measured hit plus crest before and hit alone after with the same height and hearts. Solo crest, pickup and scored ring-clear probes passed. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:24 SGT.

## Cycle 344 - give a landing collision the clearest impact sound (12027e3)
- What: if touching down also costs a heart, the damage clip plays without the routine touchdown clip.
- Verdict: improved. tools/w26_c344_landing_hit.gd measured landing plus impact before and impact alone after, at the same zero height and velocity and two hearts. Solo landing and both speed-based volume levels were unchanged. Standalone probes emitted cleanup warnings.
- Validation: 106/106 full native regression at 17:29 SGT (22/22/22/22/18), including jump buffer.

## Cycle 345 - let a shield save cut through on touchdown (f21c88c)
- What: when a shield absorbs a hit on the landing frame, the save plays without the quieter touchdown clip using the same sample.
- Verdict: improved. tools/w26_c345_landing_save.gd measured two pitches from the same clip before and the single save after, with the same shield consumption, three hearts and 0.8 seconds of protection. Solo touchdown and the ordinary damaging hit still sounded the same. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:29 SGT.

## Cycle 346 - prioritize a shield save over the jump crest chime (e07797b)
- What: a shield save at the top of a jump now takes priority over the routine crest chime.
- Verdict: improved. tools/w26_c346_crest_save.gd measured absorption plus crest before and absorption alone after, with the same height, shield consumption, hearts and protection. An isolated crest, the damaging crest collision and the touchdown cases still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:29 SGT.

## Cycle 347 - keep impact feedback clear when a slide ends (70b2f62)
- What: if a slide ends on an impact frame, the hit or shield save plays without the unrelated stand-up whoosh.
- Verdict: improved. tools/w26_c347_slide_impact.gd measured two cues before and one after for both hit and save, with the same slide time, hearts and shield state. A normal stand-up and a jump out of the slide still passed their existing checks. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:29 SGT.

## Cycle 348 - keep hit feedback distinct from close-call chimes (3b8eed7)
- What: a close call on an impact frame no longer mixes a reward chime over the hit or shield save. Points still count.
- Verdict: improved. tools/w26_c348_dodge_hit.gd measured hit plus close-call chime before and just the hit after, with the same +15, heart cost and streak reset. Isolated close calls, double close calls and the pickup-mix case still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:29 SGT.

## Cycle 349 - play one clear chime for simultaneous jump rewards (2563a58)
- What: multiple jump rewards on one frame share a chime, with a ring clear taking priority over an ordinary block or bolt clear. Each still awards its points.
- Verdict: improved. tools/w26_c349_double_clear.gd measured two overlaps before and one 1.42x ring note after in both entity orders, with the same +40 bonus. Single block and ring tones and ring/crest mixing still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:29 SGT.

## Cycle 350 - soften the jump reward chime when a hit lands (38c00d3)
- What: when a jump-clear reward and an impact happen together, the reward still sounds, but the impact takes priority in the mix.
- Verdict: improved. tools/w26_c350_clear_impact.gd measured both clips at -8 dB before and impact at -8 dB with the reward at -20 dB after. The +20, heart cost and solo ring sound were unchanged. The double-clear probe still passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 18:36 SGT (22/22/22/22/18).

## Cycle 351 - keep a slide-clear chime from masking an impact (dbf6238)
- What: the Limbo slide-clear tone still sounds under a simultaneous impact, but no longer competes at the impact volume.
- Verdict: improved. tools/w26_c351_limbo_impact.gd measured both clips at -8 dB before and the hit at -8 dB with the slide-clear at -20 dB after. Heart and bonus outcomes and the single Limbo pitch and level matched. The jump-clear mix still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:36 SGT.

## Cycle 352 - lower the treat pickup sound under an impact (ff8a40f)
- What: the treat pickup still sounds if it shares a frame with an impact, but the hit or shield save takes priority in the mix.
- Verdict: improved. tools/w26_c352_treat_impact.gd measured both clips at -8 dB before and the treat at -20 dB with the hit unchanged after. Collected count, heart cost and solo pickup level matched. Treat showers and the near-miss pickup mix still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:36 SGT.

## Cycle 353 - separate the treat and obstacle-clear sounds (c64fde2)
- What: an obstacle-clear chime plays more softly when it shares a frame with a treat, as the close-call chime already does.
- Verdict: improved. tools/w26_c353_treat_clear.gd measured two -8 dB clips before, versus -8 dB for the treat and -17 dB for the clear after. The treat and +20 still counted, and the double-clear and impact mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:36 SGT.

## Cycle 354 - give new shields priority over treat sounds (25a4bb7)
- What: the sound of equipping a new shield stands out if a treat is collected at the same time.
- Verdict: improved. tools/w26_c354_treat_shield.gd measured two clips at -8 dB before versus shield at -8 dB and treat at -17 dB after, with the same collected count and active shield. Impact, dual-token, spare and shield-save probes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:36 SGT.

## Cycle 355 - keep the magnet chime clear of damage feedback (65fbbac)
- What: the new-magnet chime still confirms the chain reward on an impact frame, but plays beneath the damage cue.
- Verdict: improved. tools/w26_c355_magnet_impact.gd measured two -8 dB notes before versus -20 dB for the magnet and unchanged -8 dB for the hit after. The +25, treat, heart cost and three-second magnet matched. Solo magnet, active magnet, mute and plain pickup mix still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:36 SGT.

## Cycle 356 - let a new shield stand out when a magnet starts (cb1f4ae)
- What: if the magnet chain and a shield both activate on one frame, the magnet chime makes room for the equip sound.
- Verdict: improved. tools/w26_c356_magnet_shield.gd measured two -8 dB notes before versus -17 dB for the magnet and unchanged -8 dB for the shield after. Collection, +25, protection and three seconds of magnet time matched. The solo magnet, damage overlap and plain-treat shield mix still passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 19:39 SGT (22/22/22/22/18).

## Cycle 357 - let a clear chime mark a slide through the arch (1724206)
- What: when a slide ends as its arch clear is confirmed, the Limbo chime plays without the redundant stand-up whoosh.
- Verdict: improved. tools/w26_c357_limbo_release.gd measured the chime plus whoosh before and the chime alone after, with the same hearts and slide timing. A plain release and a clear during the slide were unchanged. Impact and standalone Limbo probes also passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:39 SGT.

## Cycle 358 - let the treat pickup lead on touchdown (702a4aa)
- What: if a treat is collected at touchdown, the pickup chime sounds without the routine landing clip.
- Verdict: improved. tools/w26_c358_landing_treat.gd measured a pickup plus touchdown before versus pickup alone after, with the same treat count, hearts and grounded state. Solo landings and collision and shield-save cases still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:39 SGT.

## Cycle 359 - let a new shield announce itself on touchdown (7e8245e)
- What: equipping a shield at touchdown plays the shield chime without the routine landing clip. An extra shield while already protected does not suppress the landing cue.
- Verdict: improved. tools/w26_c359_landing_shield.gd measured two clips before and just the equip chime after, with the same hearts, active shield and grounded state. Treat, save, impact, solo landing and spare-shield probes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:39 SGT.

## Cycle 360 - keep the new shield chime clear at a jump crest (28bf7f5)
- What: a new shield collected at the top of a jump sounds on its own instead of being layered with the ordinary crest chime.
- Verdict: improved. tools/w26_c360_crest_equip.gd measured the equip and crest clips before versus the single equip clip after, at the same jump height and shield state. The standalone crest, shield save, touchdown and magnet mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:39 SGT.

## Cycle 361 - keep the treat chime clear as a slide ends (8240078)
- What: if the runner collects a treat as a slide ends, the pickup plays without the quieter stand-up whoosh.
- Verdict: improved. tools/w26_c361_slide_treat.gd measured the pickup and release before versus only the pickup after, with the same collected count, hearts and slide timing. Pickup during a slide, solo release and Limbo checks still passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 20:45 SGT (22/22/22/22/18).

## Cycle 362 - keep the shield equip sound distinct from a near miss (74a3a07)
- What: a new shield gets the louder chime when equipping it and completing a near miss on the same frame.
- Verdict: improved. tools/w26_c362_dodge_shield.gd measured two -8 dB clips before versus a -19 dB close-call note and an unchanged -8 dB shield note after. The +15, streak and equipped protection matched. Solo dodge, damage and treat mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:45 SGT.

## Cycle 363 - let the new shield chime lead as a slide ends (df5522f)
- What: equipping a new shield as the runner stands up from a slide plays the equip sound without the slide-release whoosh.
- Verdict: improved. tools/w26_c363_slide_shield.gd measured two clips before and only the shield chime after, at the same slide time and with the same hearts and protection. Equipping mid-slide, plain release, treat, Limbo, damage and save checks passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:45 SGT.

## Cycle 364 - make a new shield audible over a ring clear (d636d9e)
- What: when a shield equips on the same frame as a clear, the clear chime plays softly under the shield sound.
- Verdict: improved. tools/w26_c364_clear_shield.gd measured -8 dB for both clips before versus -17 dB for the clear and unchanged -8 dB for the shield after. The protection and +20 still counted, and the treat, impact and simultaneous-clear mix probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:45 SGT.

## Cycle 365 - let the shadow warning lead on touchdown (17089fe)
- What: the first shadow warning on a landing frame plays on its own instead of competing with the routine touchdown sound.
- Verdict: improved. tools/w26_c365_shadow_landing.gd measured the landing plus warning before and the warning alone after, with the same grounded state and danger flag. Safe landing, standalone warning, relief, magnet expiry and landing weight still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:45 SGT.

## Cycle 366 - let the shadow warning cut through at slide end (18a6706)
- What: the slide-release whoosh no longer plays over the first shadow warning.
- Verdict: improved. tools/w26_c366_shadow_slide_end.gd measured release and warning clips before versus only the warning after, with the same zero slide time and danger flag. Safe release, solo warning, shadow landing and treat-release checks passed. Standalone probes emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:45 SGT.

## Cycle 367 - keep the shadow warning clear at the jump crest (837a0ae)
- What: the first shadow warning rings alone if it sounds at the height of a jump.
- Verdict: improved. tools/w26_c367_shadow_crest.gd measured crest plus warning before versus only warning after, with the same jump height and danger flag. A normal crest, shield equip, ring clear and the slide-warning mix still passed.
- Validation: 106/106 full native regression at 21:47 SGT (22/22/22/22/18).

## Cycle 368 - keep the shadow warning distinct when protection ends (555bd90)
- What: the first shadow warning takes priority over the post-hit protection release cue when both occur on one frame.
- Verdict: improved. tools/w26_c368_guard_shadow.gd measured 1.52x plus 0.68x cues before versus only the 0.68x warning after. The same protection expiry, danger state and standalone release were preserved. Renewed protection and the magnet and crest warning mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:47 SGT.

## Cycle 369 - prioritize the protection release when two timers end (2bb95a3)
- What: if the magnet and post-hit protection expire on the same frame, the protection release sounds without a second pitch from the same sample.
- Verdict: improved. tools/w26_c369_guard_magnet.gd measured 1.52x and 0.80x power-down cues before versus the single 1.52x protection cue after. Both timers still reached zero. Separate expiries, shadow priority and renewed protection still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:47 SGT.

## Cycle 370 - prioritize a hit over the magnet expiration tone (e487bfd)
- What: magnet expiry is still shown, but its sound no longer competes with damage or a shield save on the same frame.
- Verdict: improved. tools/w26_c370_expiry_impact.gd measured hit and expiry before versus just the hit after, with the same heart cost and expired magnet. Solo expiry, simultaneous protection expiry, shadow danger and magnet activation mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:47 SGT.

## Cycle 371 - make magnet expiry clear on touchdown (2db164d)
- What: a magnet running out on touchdown plays its expiry sound without the routine landing clip.
- Verdict: improved. tools/w26_c371_expiry_landing.gd measured two clips before versus expiry alone after, with the same grounded height and expired timer. Solo landing and expiry, shadow warning, collision and landing-weight cases still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:47 SGT.

## Cycle 372 - let the magnet expiry cue lead at slide end (17c3884)
- What: a magnet expiring as a slide ends plays the expiry sound without the routine stand-up whoosh.
- Verdict: improved. tools/w26_c372_expiry_slide.gd measured both clips before and only expiry after, with the same zero slide and magnet timers. Solo release and expiry, landing and the shadow warning still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:47 SGT.

## Cycle 373 - keep magnet expiry audible at the jump crest (e25730d)
- What: a magnet expiring at the top of a jump plays its expiry sound without the routine crest chime.
- Verdict: improved. tools/w26_c373_expiry_crest.gd measured two clips before and only expiry after, with the same crest height and zero magnet time. A solo crest, the slide and landing cases and the shadow warning still passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 22:50 SGT (22/22/22/22/18).

## Cycle 374 - keep a lost chain from competing with damage feedback (1121a18)
- What: the missed-chain sound makes room for an impact or imminent shadow warning on the same frame. A chain ending on its own still plays its quiet loss note.
- Verdict: improved. tools/w26_c374_chain_expiry_hit.gd measured chain loss plus impact before versus only impact after, with the same heart cost and chain reset. Solo chain loss, both-window expiry and the magnet warning probes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:50 SGT.

## Cycle 375 - let protection expiry stand out when a chain ends (3252eb6)
- What: when the post-hit protection and two-treat chain end together, the protection release plays without another pitch of the same power-down clip.
- Verdict: improved. tools/w26_c375_guard_chain.gd measured 1.52x and 1.00x before versus the 1.52x release alone after. The chain and protection timers still cleared, and solo chain loss, impact and magnet expiry cases passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:50 SGT.

## Cycle 376 - let the missed-chain cue lead on touchdown (04a4fd8)
- What: when the two-treat chain expires on a landing frame, the quiet loss sound is no longer layered with the routine touchdown clip.
- Verdict: improved. tools/w26_c376_chain_landing.gd measured both clips before and only the chain cue after, with grounded height and the expired chain unchanged. Solo landing and loss, the protection overlap and magnet expiry still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:50 SGT.

## Cycle 377 - keep the missed-chain cue clear as a slide ends (3e41ce2)
- What: if the two-treat chain expires as a slide ends, the quiet loss note plays without the stand-up whoosh.
- Verdict: improved. tools/w26_c377_chain_slide.gd measured the two clips before and just the chain note after, with unchanged chain and slide timers. Solo release and chain loss, landing and magnet expiry still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:50 SGT.

## Cycle 378 - let the missed-chain tone lead at the jump crest (e4deb89)
- What: when a two-treat chain expires at jump crest, the quiet loss tone plays without an overlapping crest chime.
- Verdict: improved. tools/w26_c378_chain_crest.gd measured both clips before and only the chain loss after, with the same crest height and zero chain count. Solo crest and nearby magnet, shadow and slide overlap probes still passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 23:50 SGT (22/22/22/22/18).

## Cycle 379 - let protection expiry sound clearly on touchdown (00e50d5)
- What: when post-hit protection ends as the runner lands, the protection release sounds alone.
- Verdict: improved. tools/w26_c379_guard_landing.gd measured release plus touchdown before and release alone after, with unchanged landing and guard state. Solo cues, chain expiry, shield save and landing weight passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:50 SGT.

## Cycle 380 - hear protection expire cleanly as a slide ends (b9cba3c)
- What: the sound of post-hit protection expiring plays without the stand-up whoosh when a slide ends on the same frame.
- Verdict: improved. tools/w26_c380_guard_slide.gd measured both clips before and only the protection cue after, with both timers at zero as before. Solo release, solo protection expiry, touchdown and the missed-chain overlap still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:50 SGT on Dec 13.

## Cycle 381 - let protection expiry lead at the top of a jump (124dd53)
- What: the crest chime makes room for the post-hit protection release when both occur on one frame.
- Verdict: improved. tools/w26_c381_guard_crest.gd measured two clips before and only protection release after, with the same height and zero guard timer. A solo crest, slide release, chain expiry and shield save still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:50 SGT on Dec 13.

## Cycle 382 - give the shadow warning priority over a near miss (32fca56)
- What: when a near miss and the first shadow warning happen together, the near-miss chime plays more quietly so the warning stands out.
- Verdict: improved. tools/w26_c382_dodge_shadow.gd measured both clips at -8 dB before versus the near miss at -19 dB and the warning unchanged after. The +15 reward, streak and danger flag matched; the shield, treat and magnet expiry mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:50 SGT on Dec 13.

## Cycle 383 - let the shadow warning stand out over a ring clear (5400a9f)
- What: when the shadow warning arrives on the same frame as an obstacle clear, the reward chime makes room for the warning.
- Verdict: improved. tools/w26_c383_clear_shadow.gd measured two clips at -8 dB before versus the clear at -17 dB and the warning unchanged after. The +20 and danger state matched; separate clears and the near-miss, shield and damage mixes passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:50 SGT on Dec 13.

## Cycle 384 - keep magnet expiry distinct from a close call (63e3033)
- What: the near-miss chime plays more quietly if the magnet runs out on the same frame, so the expiry cue remains clear.
- Verdict: improved. tools/w26_c384_dodge_expiry.gd measured two clips at -8 dB before versus a -19 dB near-miss note and unchanged expiry after. The +15, streak, and zero magnet time matched. Solo dodge, treat and shadow mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 00:50 SGT (22/22/22/22/18).

## Cycle 385 - keep magnet expiry distinct from a ring clear (83213db)
- What: the ring-clear chime plays more quietly when the magnet runs out on the same frame.
- Verdict: improved. tools/w26_c385_clear_expiry.gd measured two -8 dB clips before and the clear at -17 dB with expiry unchanged after. The +20 and expired magnet matched. Solo clear and the shadow, dodge and impact mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:50 SGT.

## Cycle 386 - separate the missed-chain and close-call notes (01614c1)
- What: a near-miss note softens if it shares a frame with the quiet missed-chain signal, so the chain timeout remains audible.
- Verdict: improved. tools/w26_c386_dodge_chain_loss.gd measured the loss note unchanged at -18 dB and the close-call note moving from -8 to -24 dB only on the shared frame. The same +15, streak and chain reset were preserved. Solo loss and dodge, magnet expiry and treat mixes passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:50 SGT.

## Cycle 387 - keep the missed-chain cue distinct from a ring clear (6bea340)
- What: if a ring clear and a missed chain share one frame, the ring chime softens so the quiet loss cue can still be heard.
- Verdict: improved. tools/w26_c387_clear_chain_loss.gd measured the clear at -8 dB before and -24 dB after, with loss unchanged at -18 dB. The +20, zero chain, standalone clear and adjacent impact and timer cases all matched. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:50 SGT.

## Cycle 388 - keep protection expiry audible over a close call (ef61b1e)
- What: a near-miss chime plays more quietly when protection expires, so the release cue still tells the player they are vulnerable.
- Verdict: improved. tools/w26_c388_dodge_guard.gd measured the close call at -8 dB before and -32 dB after under an unchanged -28 dB release. The +15, streak and expired protection matched. Solo dodges and shadow, chain, magnet and treat mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:50 SGT.

## Cycle 389 - keep protection expiry audible during a ring clear (d4a4b8f)
- What: a ring-clear chime plays more softly if post-hit protection ends on the same frame.
- Verdict: improved. tools/w26_c389_clear_guard.gd measured clear gain dropping from -8 dB to -32 dB under the unchanged -28 dB release, with the same +20 and expired protection. Isolated clears and chain, shadow and impact mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:50 SGT.

## Cycle 390 - let the shadow warning stand out when a magnet starts (40a69b4)
- What: if a pickup activates a magnet but leaves the shadow in warning range, the reward sound plays beneath the warning. A pickup that moves the shadow out of danger still plays the relief beat.
- Verdict: improved. tools/w26_c390_magnet_shadow.gd measured both clips at -8 dB before, and the magnet at -17 dB with the warning unchanged after. The +25, treat, duration and danger flag all matched. Relief, damage and shield mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 01:50 SGT (22/22/22/22/18).

## Cycle 391 - keep the magnet expiry cue audible over a treat (5e3e84a)
- What: a treat pickup softens if the magnet ends on the same frame, so the transition back to normal pickup range still sounds clearly.
- Verdict: improved. tools/w26_c391_treat_expiry.gd measured two -8 dB clips before and the treat at -17 dB with expiry unchanged after. The collected count, zero timer and isolated treat matched. Same-frame magnet renewal and the shadow and impact mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:50 SGT.

## Cycle 392 - keep a missed-chain cue audible over a treat (72b6dc1)
- What: a treat collected just as the old chain expires still chimes, but at a lower level so the timeout remains distinct.
- Verdict: improved. tools/w26_c392_treat_chain_loss.gd measured the treat moving from -8 to -24 dB on the shared frame, with the timeout unchanged at -18 dB. One treat and a fresh one-treat chain matched. Solo pickups and the expiry, shield and loss cases passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:50 SGT.

## Cycle 393 - keep protection release audible over a treat pickup (9530734)
- What: the pickup chime plays quietly when post-hit protection ends on the same frame, making room for the release cue.
- Verdict: improved. tools/w26_c393_treat_guard.gd measured pickup at -8 dB before and -32 dB after, under an unchanged -28 dB release, with the same treat count and expired protection. Solo pickup, impact, chain and magnet expiry, and guard renewal still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:50 SGT.

## Cycle 394 - prioritize the shadow over the magnet countdown (e99c523)
- What: if the last-second magnet reminder and the first shadow warning fall on one frame, only the warning plays. The visual magnet timer still runs normally.
- Verdict: improved. tools/w26_c394_magnet_warning_shadow.gd measured both 0.93x and 0.68x clips before versus just the 0.68x warning after, with unchanged 0.99 seconds left and danger flag. A separate last-second reminder, chain warning and magnet expiry still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:50 SGT.

## Cycle 395 - prioritize the shadow over the chain countdown (5938292)
- What: the first shadow warning plays alone if it shares a frame with the last-second chain countdown. The countdown note also waits until contact handling can confirm the chain is still about to expire.
- Verdict: improved. tools/w26_c395_chain_warning_shadow.gd measured a 1.62x chain note and 0.68x warning before versus the warning alone after, at the same remaining chain time and shadow state. Isolated chain and magnet reminders still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:50 SGT.

## Cycle 396 - let impact feedback lead over the magnet reminder (61388d2)
- What: an impact takes priority over the magnet's last-second reminder on the same frame. The timer still counts down as before.
- Verdict: improved. tools/w26_c396_reminder_impact.gd measured damage plus countdown before and only damage after, with unchanged heart cost and 0.99 seconds left. Standalone countdown, shadow overlap and magnet expiry still passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 02:51 SGT (22/22/22/22/18).

## Cycle 397 - let the shield save lead over the chain reminder (80de1ef)
- What: if a shield save falls on the same frame as the last-second chain reminder, only the save plays. The countdown continues.
- Verdict: improved. tools/w26_c397_chain_reminder_save.gd measured save and reminder before, and just the save after, with the same shield consumption, three hearts and 0.99 seconds left. Solo countdown and the shadow and magnet overlaps still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:51 SGT.

## Cycle 398 - keep the magnet countdown clear at slide end (ffe4645)
- What: the last-second magnet reminder plays without the stand-up whoosh if it falls on the slide-end frame.
- Verdict: improved. tools/w26_c398_reminder_slide.gd measured both clips before and only the reminder after, with unchanged slide time and 0.99 seconds left on the magnet. Solo release, standalone countdown, guard release and damage overlap still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:51 SGT.

## Cycle 399 - keep the magnet countdown clear on touchdown (b79ea19)
- What: when the last-second magnet note falls on the landing frame, the ordinary touchdown sound makes room for it.
- Verdict: improved. tools/w26_c399_reminder_landing.gd measured both clips before and only the countdown after, with the same landing height and 0.99 seconds of magnet time. Solo landing and warning, landing weight, slide and impact overlaps still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:51 SGT.

## Cycle 400 - keep the magnet countdown distinct at the jump crest (3e943c0)
- What: the last-second magnet countdown sounds on its own if it falls at the jump crest, instead of overlapping a second pitch of the same clip.
- Verdict: improved. tools/w26_c400_reminder_crest.gd measured 1.75x and 0.93x clips before versus only the 0.93x countdown after, with unchanged crest height and 0.99 seconds remaining. Solo crest and landing, chain and impact mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:51 SGT.

## Cycle 401 - keep the chain countdown clear at slide end (683820b)
- What: the chain reminder plays without the stand-up whoosh when both land on the slide-end frame.
- Verdict: improved. tools/w26_c401_chain_reminder_slide.gd measured both clips before and only the reminder after, with the same zero slide time and 0.99 seconds left on the chain. Solo release, solo countdown, magnet reminder and shield-save cases still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:51 SGT.

## Cycle 402 - keep the chain countdown clear on touchdown (1db6b2c)
- What: a last-second chain countdown plays without the ordinary landing sound when the two share a frame.
- Verdict: improved. tools/w26_c402_chain_reminder_land.gd measured two clips before and just the chain note after, with the same grounded state and 0.99 seconds left. Solo landing, chain and magnet reminders, and the slide-end mix passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 03:51 SGT (22/22/22/22/18).

## Cycle 403 - keep the chain countdown clear at the jump crest (cd4cbae)
- What: the last-second chain reminder plays without the ordinary crest chime if both land on the same frame.
- Verdict: improved. tools/w26_c403_chain_reminder_crest.gd measured two clips before and only the chain reminder after, at the same crest height and 0.99 seconds remaining. Solo crest and the landing and magnet reminder cases still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:51 SGT.

## Cycle 404 - keep the magnet reminder audible over a near miss (285e596)
- What: a close-call chime softens if it shares the frame with the magnet's last-second reminder.
- Verdict: improved. tools/w26_c404_dodge_magnet_reminder.gd measured the near miss changing from -8 dB to -30 dB with the reminder unchanged at -25 dB. The +15, streak and 0.99 seconds left matched. Solo dodge, expiry, shadow and crest mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:51 SGT.

## Cycle 405 - keep the magnet reminder audible during a ring clear (38b8052)
- What: the ring-clear chime plays more softly when it shares a frame with the magnet's last-second reminder.
- Verdict: improved. tools/w26_c405_clear_magnet_reminder.gd measured the clear moving from -8 to -30 dB under the unchanged -25 dB reminder. The +20 and 0.99 seconds remaining matched. Solo clear, close-call, expiry and protection mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:51 SGT.

## Cycle 406 - keep the chain reminder distinct from a close call (38b4f40)
- What: the near-miss chime softens if it shares a frame with the last-second chain reminder.
- Verdict: improved. tools/w26_c406_dodge_chain_reminder.gd measured near-miss gain changing from -8 dB to -30 dB while the reminder stayed at -26 dB, with the same +15, streak and 0.99 seconds left. Solo dodge and the magnet, crest and chain loss mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:51 SGT.

## Cycle 407 - keep the chain reminder clear during a ring clear (e7b6cf7)
- What: the ring-clear sound plays more softly when the last-second chain reminder falls on the same frame.
- Verdict: improved. tools/w26_c407_clear_chain_reminder.gd measured the clear moving from -8 dB to -30 dB, with the countdown unchanged at -26 dB. The same +20 and 0.99 seconds remaining were measured. Solo clear, magnet reminder, near miss and missed-chain overlap cases passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:51 SGT.

## Cycle 408 - keep the magnet countdown audible over a pickup (89f242a)
- What: the treat note makes room for the last-second magnet reminder when both occur on one frame.
- Verdict: improved. tools/w26_c408_treat_magnet_reminder.gd measured the treat changing from -8 dB to -30 dB under an unchanged -25 dB reminder, with the same treat count and 0.99 seconds left. Solo treats, expiry, release and clear mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 04:52 SGT (22/22/22/22/18).

## Cycle 409 - let a new shield sound without the chain reminder (6ec57b2)
- What: if a shield equips on the last-second chain reminder frame, the equip sound plays without a competing pitch from the same clip.
- Verdict: improved. tools/w26_c409_chain_reminder_equip.gd measured two notes before and just the equip note after, with the same protection, hearts and 0.99 seconds of chain time. Standalone reminder, shield save and spare pickup cases passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:52 SGT.

## Cycle 410 - give a new shield priority over the magnet reminder (4d974b6)
- What: when a new shield equips on the last-second magnet reminder frame, only the equip sound plays.
- Verdict: improved. tools/w26_c410_magnet_reminder_equip.gd measured both clips before and just the equip clip after, with unchanged protection, hearts and 0.99 seconds remaining. Solo magnet reminder, chain reminder and shield save still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:52 SGT.

## Cycle 411 - give the shield equip a clear cue as old protection ends (8c73d60)
- What: if a new shield takes over on the frame post-hit protection ends, the equip cue sounds without the old protection release.
- Verdict: improved. tools/w26_c411_guard_release_equip.gd measured release and equip before versus equip alone after, with the same hearts, zero guard timer and new shield. Solo expiry, guard renewal and nearby ring and magnet reminder mixes passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:52 SGT.

## Cycle 412 - keep the shield equip chime clear as the magnet ends (b6b50cf)
- What: when a shield equips just as the magnet expires, the equip sound takes priority. The magnet still expires normally.
- Verdict: improved. tools/w26_c412_magnet_expiry_equip.gd measured two -8 dB clips before and just the equip clip after, with unchanged hearts, new shield and zero magnet time. Solo expiry, last-second reminder, renewal and shadow warning cases passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:52 SGT.

## Cycle 413 - keep a shield pickup clear when a chain expires (86bfc3d)
- What: if a chain expires while a new shield equips, the shield sound plays on its own. The chain still times out.
- Verdict: improved. tools/w26_c413_chain_loss_equip.gd measured shield and timeout clips before and only the shield clip after, with the same hearts, zero chain timer and equipped protection. Solo loss, chain reminder and old-protection overlap probes passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:52 SGT.

## Cycle 414 - keep the shadow warning audible over a new shield (5c6c53d)
- What: if the shadow warning and a shield pickup happen together, the equip chime makes room for the warning. A spare shield stays at its quieter level.
- Verdict: improved. tools/w26_c414_shadow_equip.gd measured both clips at -8 dB before versus shield at -17 dB and the warning unchanged after. The same protection, hearts and warning state were measured. Solo shield, spare shield, missed-chain and magnet overlap probes still passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 05:54 SGT (22/22/22/22/18).

## Cycle 415 - keep the protection release distinct from the magnet reminder (98aadbd)
- What: when protection ends on the magnet countdown frame, the release cue plays without the slightly louder countdown note.
- Verdict: improved. tools/w26_c415_magnet_reminder_guard.gd measured release and countdown before versus only release after, with the same hearts, expired guard and 0.99 seconds of magnet time. Solo countdown, shield equip and magnet expiry overlap still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:54 SGT.

## Cycle 416 - prioritize protection expiry over the chain reminder (eb91245)
- What: if the chain countdown sounds on the same frame that post-hit protection ends, only the protection release plays.
- Verdict: improved. tools/w26_c416_chain_reminder_guard.gd measured both clips before and only the release after, with the same zero guard and 0.99 seconds left on the chain. Solo reminder, magnet countdown and chain-expiry overlap probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:54 SGT.

## Cycle 417 - keep chain loss distinct from the magnet reminder (849ba24)
- What: the last-second magnet reminder makes room if a two-treat chain times out on that frame, so the timeout and the still-active magnet are not signaled with competing sounds.
- Verdict: improved. tools/w26_c417_magnet_reminder_chain_loss.gd measured two clips before versus just the chain loss after, with 0.99 seconds of magnet time and a zero chain count in both. Solo countdown, chain loss and simultaneous expiry still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:54 SGT.

## Cycle 418 - let the tenth-treat milestone chime stand out (2489706)
- What: when the tenth treat completes the treat part of the gold goal, its ordinary pickup sound plays more softly under the milestone chime.
- Verdict: improved. tools/w26_c418_tenth_treat.gd measured pickup gain moving from -8 dB to -18 dB with the milestone unchanged at -8 dB. The same ten treats and goal flag were recorded; an ordinary treat remained at -8 dB. The standalone probe emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:54 SGT.

## Cycle 419 - keep the shadow warning clear over the tenth-treat chime (0688814)
- What: when the tenth treat still leaves the shadow in danger range, both treat notes make room for the warning.
- Verdict: improved. tools/w26_c419_treat_goal_shadow.gd measured the milestone dropping from -8 dB to -17 dB, with warning unchanged at -8 dB and the pickup staying at -18 dB rather than being raised to -17 dB. Count and danger matched. Solo milestone and immediate shadow relief still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:54 SGT.

## Cycle 420 - keep impact feedback clear on the tenth treat (10e6918)
- What: the tenth-treat milestone chime softens if a hit or shield save happens on the same frame, as the ordinary pickup sound already does.
- Verdict: improved. tools/w26_c420_treat_goal_impact.gd measured the milestone falling from -8 dB to -20 dB only on the shared frame, with the hit unchanged at -8 dB. Heart cost and ten treats matched. Solo milestone, shadow warning and full gold cues continued to pass. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 06:55 SGT (22/22/22/22/18).

## Cycle 421 - give new shields priority over the tenth-treat chime (5f284ea)
- What: when the tenth treat and a new shield are collected in one frame, the milestone chime makes room for the equip note.
- Verdict: improved. tools/w26_c421_treat_goal_shield.gd measured the milestone at -17 dB instead of -8 dB and the equip unchanged at -8 dB. The tenth treat and shield still counted. Solo milestone and the impact and shadow cases passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:55 SGT.

## Cycle 422 - keep magnet expiry clear over the tenth-treat chime (8c4626e)
- What: if the magnet expires as the tenth treat is collected, the milestone chime softens under the expiry cue.
- Verdict: improved. tools/w26_c422_treat_goal_expiry.gd measured the milestone moving from -8 dB to -17 dB while expiry stayed at -8 dB. The tenth treat, reward flag and zero magnet time matched. Solo milestone, shield and shadow overlaps, and magnet renewal still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:55 SGT.

## Cycle 423 - keep chain timeout audible on the tenth treat (0cfc140)
- What: if the previous chain times out as the tenth treat is collected, the milestone chime plays more softly so the loss of the old chain still reads.
- Verdict: improved. tools/w26_c423_treat_goal_chain_loss.gd measured the milestone changing from -8 to -24 dB with the timeout unchanged at -18 dB. Ten treats, the milestone and the fresh one-treat chain matched. Isolated milestone and magnet expiry and plain pickup mixes still passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:55 SGT.

## Cycle 424 - keep the magnet reminder audible on the tenth treat (565d90b)
- What: if a last-second magnet reminder coincides with the tenth treat, the milestone chime softens so the reminder stays distinct.
- Verdict: improved. tools/w26_c424_treat_goal_magnet_reminder.gd measured the milestone moving from -8 dB to -30 dB under the unchanged -25 dB reminder, with ten treats and 0.99 seconds of magnet time unchanged. Solo milestone, chain timeout and ordinary pickup mixes passed. Standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:55 SGT.

## Cycle 425 - keep protection release audible on the tenth treat (3fa25eb)
- What: the tenth-treat milestone makes room for the release cue if post-hit protection ends on the same frame.
- Verdict: improved. tools/w26_c425_treat_goal_guard.gd measured the milestone moving from -8 to -32 dB under an unchanged -28 dB release. Ten treats and the expired protection matched. Solo milestone, magnet reminder and ordinary pickup tests passed. Standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 07:56 SGT (22/22/22/22/18).

## Cycle 426 - separate the tenth-treat chime from magnet activation (f6a2173)
- What: if the tenth treat starts a magnet at the same time, the magnet chime sounds more softly beneath the milestone.
- Verdict: improved. tools/w26_c426_treat_goal_magnet_start.gd measured magnet activation at -18 dB instead of -8 dB, with the milestone unchanged at -8 dB. The tenth treat and three seconds of magnet time matched. Ordinary pickups, the solo milestone and shield and shadow mixes still passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:56 SGT.

## Cycle 427 - give impacts priority over the 250m progress chime (0e84bfe)
- What: the partial 250m goal chime softens when an impact lands on the same frame.
- Verdict: improved. tools/w26_c427_distance_contact.gd measured the partial chime declining from -8 dB to -20 dB under the unchanged -8 dB hit while 250m progress and heart cost matched. Solo progress, the shared personal record, full gold unlock and tenth-treat impact probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:56 SGT.

## Cycle 428 - keep a new shield audible over the 250m progress cue (b9a377a)
- What: if a new shield is collected on the 250m progress frame, the milestone chime makes room for the equip cue. A spare shield does not lower the milestone.
- Verdict: improved. tools/w26_c428_distance_shield.gd measured the progress chime dropping from -8 dB to -17 dB, with the equip cue unchanged at -8 dB. Distance progress and shield state matched. Solo progress, spare shield, impact and shared-record probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:56 SGT.

## Cycle 429 - keep the shadow warning clear over the 250m progress cue (83b4fe9)
- What: if the 250m chime and an approaching-shadow warning coincide in Chase, the progress chime plays more softly. A shadow that has already warned does not lower it.
- Verdict: improved. tools/w26_c429_distance_shadow.gd measured the chime dropping from -8 dB to -17 dB, with the warning at its existing -8 dB and both flags unchanged. Solo progress, already-warned danger, shield, impact and tenth-treat shadow probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:56 SGT.

## Cycle 430 - keep magnet expiry clear over the 250m progress cue (748eeac)
- What: the partial 250m chime makes room for the cue that the magnet has stopped pulling.
- Verdict: improved. tools/w26_c430_distance_magnet_expiry.gd measured the chime dropping from -8 dB to -17 dB under the unchanged -8 dB expiry cue. The distance flag and zero remaining magnet time matched. Solo progress, still-active magnet, shadow, shield, impact and tenth-treat expiry probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:56 SGT.

## Cycle 431 - keep the last-second magnet reminder clear at 250m (fedf830)
- What: if the magnet has one second left on the 250m progress frame, the distance chime makes room for the reminder.
- Verdict: improved. tools/w26_c431_distance_magnet_reminder.gd measured the distance chime dropping from -8 dB to -30 dB, with the reminder unchanged at -25 dB. Distance progress and 0.98 seconds of magnet time matched. Solo progress, active magnet, expiry, shadow, shield, impact and tenth-treat reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 08:56 SGT (22/22/22/22/18).

## Cycle 432 - keep the protection release audible at 250m (6c469ea)
- What: if post-hit protection ends as the runner reaches 250m, the progress chime makes room for the protection release.
- Verdict: improved. tools/w26_c432_distance_guard_release.gd measured the chime dropping from -8 dB to -32 dB and release unchanged at -28 dB. Distance progress and remaining protection matched. Solo progress, still-active protection, magnet, shadow, shield and impact probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:56 SGT.

## Cycle 433 - keep the chain timeout audible at 250m (1e7dad0)
- What: if a treat chain times out on the 250m progress frame, the distance chime leaves room for the timeout.
- Verdict: improved. tools/w26_c433_distance_chain_timeout.gd measured the distance chime dropping from -8 dB to -24 dB while the timeout held at -18 dB. Distance progress and zero remaining chain matched. Solo progress, an active chain, the tenth-treat timeout and the existing 250m overlap probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:56 SGT.

## Cycle 434 - keep the chain reminder audible at 250m (e233339)
- What: the 250m progress chime makes room for the last-second chain reminder only if the reminder actually plays.
- Verdict: improved. tools/w26_c434_distance_chain_reminder.gd measured the distance chime dropping from -8 dB to -30 dB with the reminder unchanged at -26 dB. The 250m flag, two-treat chain and 0.98 seconds remaining matched. Solo progress, a chain not yet due for reminder and the prior 250m overlap probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:56 SGT.

## Cycle 435 - keep magnet activation distinct at 250m (a951f64)
- What: if a treat starts the magnet at 250m, the distance progress chime makes room for the activation cue.
- Verdict: improved. tools/w26_c435_distance_magnet_start.gd measured distance progress at -18 dB instead of -8 dB with activation unchanged at -8 dB, the same treat collected and three seconds of magnet time. Separate distance progress and activation, tenth-treat activation, magnet expiry and the chain reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:56 SGT.

## Cycle 436 - keep the 250m chime distinct from routine treat pickups (45104a5)
- What: if a routine treat pickup and the 250m cue coincide, the pickup note plays underneath the milestone. A newly activated magnet keeps its higher priority.
- Verdict: improved. tools/w26_c436_distance_pickup.gd measured pickup gain dropping from -8 dB to -18 dB with the milestone steady at -8 dB. The treat count and goal flag matched. Solo pickup and distance, magnet activation, impact and tenth-treat milestone probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:56 SGT.

## Cycle 437 - keep the 250m chime clear on landing (69e9f7a)
- What: if the 250m progress chime plays on a landing frame, it takes the place of the routine landing sound.
- Verdict: improved. tools/w26_c437_distance_landing.gd measured two cues before versus just the -8 dB milestone after. Landing height, velocity and hearts matched. Solo landing kept its -21 dB thud, and weight, treat and distance-pickup probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 09:56 SGT (22/22/22/22/18).

## Cycle 438 - keep the 250m chime distinct at a jump crest (89e6476)
- What: if the runner reaches 250m at the top of a jump, the progress chime plays on its own instead of stacking two pitches of the same sound.
- Verdict: improved. tools/w26_c438_distance_crest.gd measured two star clips before versus only the -8 dB progress clip after, with the same crest at 1.44m. A solo crest still plays at -30 dB. Landing, treat and ring cue probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:56 SGT.

## Cycle 439 - keep the 250m chime clear as a slide ends (caf2694)
- What: the 250m chime plays by itself if a slide ends on the same frame.
- Verdict: improved. tools/w26_c439_distance_slide.gd measured two clips before versus only the -8 dB milestone after, with the same slide and heart state. Solo release kept its -30 dB whoosh. A milestone mid-slide, treat and slide release, landing and crest probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:56 SGT.

## Cycle 440 - keep close calls distinct from the 250m chime (dfda4dc)
- What: a close-call reward that lands at 250m plays more softly underneath the distance chime.
- Verdict: improved. tools/w26_c440_distance_dodge.gd measured -17 dB instead of -8 dB for the same close-call cue while the milestone stayed at -8 dB. The two-dodge streak and 30 bonus points matched. Solo progress, solo dodge and pickup and shadow mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:56 SGT.

## Cycle 441 - keep ring clears distinct from the 250m chime (05c6c71)
- What: when a ring clear and 250m progress coincide, the ring reward sounds underneath the distance chime.
- Verdict: improved. tools/w26_c441_distance_clear.gd measured the ring cue at -17 dB instead of -8 dB, with the progress cue unchanged at -8 dB and the same 20-point bonus. Separate ring and progress cues, close calls, treat overlaps and shadow mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:56 SGT.

## Cycle 442 - use one gold chime when both goal legs finish together (3cab65e)
- What: a tenth treat on the same frame as 250m leaves the chime to the full gold unlock instead of playing the partial distance chime immediately before it.
- Verdict: improved. tools/w26_c442_simultaneous_gold_legs.gd measured a partial chime plus the unlock chime before, and only the unlock chime after. The pickup sound, ten-treat count and unlock on the next frame matched. Distance first with nine treats, treats first below 250m, personal record and solo progress probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:56 SGT.

## Cycle 443 - give impacts priority over the 500m milestone chime (73fcc99)
- What: when a hit or shield save coincides with a solo 500m milestone chime, the milestone plays more softly. The shared score-best cue is unchanged.
- Verdict: improved. tools/w26_c443_big_mark_impact.gd measured the 500m cue at -20 dB instead of -8 dB and the hit unchanged at -8 dB, with the same distance milestone and heart cost. Solo impact and milestone, shared score best, the 250m impact and simultaneous gold progress probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 10:57 SGT (22/22/22/22/18).

## Cycle 444 - keep new shields clear over the 500m chime (3891c3b)
- What: a new shield takes priority over a solo 500m milestone cue. A spare shield and shared score-best cue retain their prior mix.
- Verdict: improved. tools/w26_c444_big_mark_shield.gd measured the milestone at -17 dB instead of -8 dB with the equip cue steady at -8 dB. The distance mark and shield state matched. Spare shield, impact, 250m equip and shared score-best probes also passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:57 SGT.

## Cycle 445 - keep the Chase shadow warning clear at 500m (4012037)
- What: a solo 500m milestone sounds more softly if the approaching shadow warns on the same frame. A shadow that has already warned does not lower it.
- Verdict: improved. tools/w26_c445_big_mark_shadow.gd measured the milestone at -17 dB instead of -8 dB and the warning steady at -8 dB. The distance mark and warning state matched. Solo milestone, already-active warning, shield, impact and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:57 SGT.

## Cycle 446 - keep magnet expiry clear over the 500m chime (b780e5f)
- What: when the magnet stops pulling on the same frame as a solo 500m milestone, its expiry cue takes priority over the chime.
- Verdict: improved. tools/w26_c446_big_mark_expiry.gd measured the milestone at -17 dB instead of -8 dB and the expiry cue steady at -8 dB, with the same distance mark and zero magnet time. Solo milestone, still-active magnet, shield, impact, shadow, 250m expiry and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:57 SGT.

## Cycle 447 - keep protection release clear over the 500m chime (458b84a)
- What: when post-hit protection ends at a solo 500m milestone, the distance chime makes room for the release cue.
- Verdict: improved. tools/w26_c447_big_mark_guard.gd measured the milestone at -32 dB instead of -8 dB, while release held at -28 dB. The distance mark and zero protection matched. Solo milestone, still-active protection, magnet expiry, shadow, impact, 250m release and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:57 SGT.

## Cycle 448 - keep the chain timeout clear over the 500m chime (2c70280)
- What: if a treat chain breaks from timeout on the same frame as a solo 500m milestone, the milestone chime plays more softly than the timeout cue.
- Verdict: improved. tools/w26_c448_big_mark_chain_timeout.gd measured the milestone at -24 dB instead of -8 dB while timeout held at -18 dB. The distance marker and expired chain matched. Solo milestone, ongoing chain, guard release, magnet expiry, 250m timeout and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:57 SGT.

## Cycle 449 - keep the last-second magnet reminder clear at 500m (792fd33)
- What: a solo 500m milestone chime makes room for the magnet reminder when both play on the same frame.
- Verdict: improved. tools/w26_c449_big_mark_magnet_reminder.gd measured the milestone at -30 dB instead of -8 dB and the reminder unchanged at -25 dB, with the same milestone and 0.98 seconds left. Solo milestone, active magnet, expiry, chain timeout and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 11:58 SGT (22/22/22/22/18).

## Cycle 450 - keep the chain reminder clear at 500m (489e4f0)
- What: the solo 500m chime plays more softly if the last-second treat-chain reminder sounds on the same frame.
- Verdict: improved. tools/w26_c450_big_mark_chain_reminder.gd measured the chime at -30 dB instead of -8 dB, with the reminder unchanged at -26 dB. The same distance mark, two-treat chain and 0.98 seconds remaining matched. Solo milestone, ongoing chain, timeout, magnet reminder, 250m reminder and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:58 SGT.

## Cycle 451 - keep magnet activation distinct at 500m (3adeaf5)
- What: when a treat starts the magnet at a solo 500m milestone, the milestone plays more softly than the activation cue.
- Verdict: improved. tools/w26_c451_big_mark_magnet_start.gd measured the milestone at -18 dB instead of -8 dB with activation steady at -8 dB. The milestone, treat pickup and three seconds of magnet time matched. Separate activation and milestone, existing reminders, 250m activation and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:58 SGT.

## Cycle 452 - keep the 500m chime distinct from routine treat pickups (b5b4b3b)
- What: if a routine treat pickup coincides with a solo 500m milestone, the pickup note plays underneath the milestone. Magnet activation and impact retain priority.
- Verdict: improved. tools/w26_c452_big_mark_pickup.gd measured the pickup note at -18 dB rather than -8 dB, with the chime unchanged at -8 dB. The same distance marker and treat count matched. Solo pickup and milestone, magnet activation, impact, 250m pickup and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:58 SGT.

## Cycle 453 - keep the 500m chime clear on landing (80dc990)
- What: the solo 500m chime plays by itself if the runner lands on the same frame.
- Verdict: improved. tools/w26_c453_big_mark_landing.gd measured two clips before versus only the -8 dB chime after. Landing height, velocity and hearts matched. A solo landing kept its -21 dB cue, and 250m landing, light and firm landings, treat pickup and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:58 SGT.

## Cycle 454 - keep the 500m chime clear at a jump crest (4095455)
- What: if a solo 500m milestone lands at the top of a jump, the game plays the distance chime without layering a second pitch of the same sound.
- Verdict: improved. tools/w26_c454_big_mark_crest.gd measured two chimes before versus only the -8 dB milestone after, with the same 1.44m crest and distance mark. A solo crest kept its -30 dB cue. Landing, 250m crest, treat and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 12:59 SGT (22/22/22/22/18).

## Cycle 455 - keep the 500m chime clear as a slide ends (eb79af2)
- What: the solo 500m chime plays without the routine release whoosh if a slide ends on the same frame.
- Verdict: improved. tools/w26_c455_big_mark_slide.gd measured two cues before versus only the -8 dB milestone after, with the same slide time, distance mark and hearts. A separate slide release still sounds at -30 dB. Mid-slide milestone, 250m release, crest and shared score-best probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:59 SGT.

## Cycle 456 - keep close-call rewards distinct from the 500m chime (748bac4)
- What: a close-call reward at a solo 500m milestone sounds underneath the distance chime.
- Verdict: improved. tools/w26_c456_big_mark_dodge.gd measured the close-call cue at -17 dB instead of -8 dB, with the milestone steady at -8 dB. The two-dodge streak, 30-point bonus and distance mark matched. Standalone cues, 250m dodge, treat and shadow mixes, and shared score best passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:59 SGT.

## Cycle 457 - keep ring clears distinct from the 500m chime (968890c)
- What: if a ring clear lands at a solo 500m milestone, the ring reward sounds more softly beneath the chime.
- Verdict: improved. tools/w26_c457_big_mark_clear.gd measured the ring reward at -17 dB instead of -8 dB, with the milestone steady at -8 dB. The 20-point bonus and distance mark matched. Solo cues, 250m ring clear, treat and shadow mixes, close calls and shared score best passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:59 SGT.

## Cycle 458 - give impacts priority over a new score best (72f3842)
- What: the score-best chime softens when a hit lands on the same frame, including when a distance milestone shares the score-best cue.
- Verdict: improved. tools/w26_c458_score_best_impact.gd measured the record cue at -20 dB instead of -8 dB with the hit unchanged at -8 dB, with or without the 500m mark. The best flag and heart cost matched. An unharmed shared best retained its -8 dB cue. Separate distance impact and treat-progress probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:59 SGT.

## Cycle 459 - keep a new shield audible over a score best (c71a03b)
- What: a shield equip takes priority over a score-best chime. A spare shield does not lower it.
- Verdict: improved. tools/w26_c459_score_best_shield.gd measured the shared record chime at -17 dB instead of -8 dB, with the equip cue steady at -8 dB. The score-best flag, distance marker and shield state matched. Spare shield, impact and solo distance shield probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:59 SGT.

## Cycle 460 - keep the shadow warning clear over a score best (ec56751)
- What: when the Chase shadow warns on a score-best frame, the record chime plays more softly. If the shadow has already warned and no warning plays, the record stays at its usual level.
- Verdict: improved. tools/w26_c460_score_best_shadow.gd measured the record cue at -17 dB instead of -8 dB and the warning steady at -8 dB. The best flag, distance marker and shadow state matched. Solo record, already-active warning, shield, impact and solo 500m warning probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 13:59 SGT (22/22/22/22/18).

## Cycle 461 - keep magnet expiry clear over a score best (fd8cff2)
- What: when a magnet expires on the frame of a new score best, the record chime makes room for the expiry cue.
- Verdict: improved. tools/w26_c461_score_best_expiry.gd measured the record chime at -17 dB instead of -8 dB under an unchanged -8 dB expiry cue. The score-best flag and zero magnet time matched. An active magnet did not lower the record chime. Shadow, shield, impact and solo 500m expiry probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:59 SGT.

## Cycle 462 - keep protection release clear over a score best (5e25366)
- What: when post-hit protection ends on a score-best frame, the record chime plays underneath the release cue.
- Verdict: improved. tools/w26_c462_score_best_guard.gd measured the record cue at -32 dB instead of -8 dB and release steady at -28 dB. The best flag and zero protection matched. A record while protection was still active kept its usual gain. Magnet expiry, shadow, impact and 500m release probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:59 SGT.

## Cycle 463 - keep chain timeout clear over a score best (5f9247b)
- What: when a treat chain times out on the frame of a score best, the record chime leaves room for the timeout cue.
- Verdict: improved. tools/w26_c463_score_best_chain_timeout.gd measured the record chime at -24 dB instead of -8 dB and timeout steady at -18 dB, with the same best flag and expired chain. A still-active chain did not lower the record cue. Guard release, magnet expiry, impact and solo 500m timeout probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:59 SGT.

## Cycle 464 - keep the magnet reminder clear over a score best (9a0cd89)
- What: if the magnet has one second left when the runner sets a score best, the record chime plays underneath the reminder.
- Verdict: improved. tools/w26_c464_score_best_magnet_reminder.gd measured the record cue at -30 dB instead of -8 dB and the reminder steady at -25 dB. The best flag and 0.98 seconds of magnet time matched. An active magnet before the warning did not lower the record cue. Chain timeout, expiry, shadow and solo 500m reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:59 SGT.

## Cycle 465 - keep the chain reminder clear over a score best (c8720dd)
- What: the score-best chime plays more softly when the last-second treat-chain reminder sounds on the same frame.
- Verdict: improved. tools/w26_c465_score_best_chain_reminder.gd measured the record at -30 dB instead of -8 dB, with the reminder unchanged at -26 dB. The score-best flag, two-treat chain and 0.98 seconds remaining matched. The record held at its usual level without a reminder. Magnet reminder, chain timeout, shadow and solo 500m reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:59 SGT.

## Cycle 466 - keep magnet activation distinct on a score best (36d14df)
- What: when a treat starts the magnet on a score-best frame, the record chime makes room for the activation cue.
- Verdict: improved. tools/w26_c466_score_best_magnet_start.gd measured the record cue at -18 dB instead of -8 dB, with the magnet cue steady at -8 dB, both with and without the 500m mark. The best flag, treat count and three seconds of magnet time matched. Solo record, chain and magnet reminders, and solo distance and tenth-treat magnet overlaps passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 15:00 SGT (22/22/22/22/18).

## Cycle 467 - keep the score-best chime distinct from routine pickups (2e12f3b)
- What: when a routine treat lands on the score-best frame, its pickup note plays underneath the record chime. Magnet activation keeps priority.
- Verdict: improved. tools/w26_c467_score_best_pickup.gd measured the pickup dropping from -8 dB to -18 dB, with the record cue at its usual -8 dB. The best flag, distance marker and pickup count matched. Solo pickup, solo record, magnet activation, solo 500m pickup and tenth-treat progress probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:00 SGT.

## Cycle 468 - keep a score best clear on landing (b9eb6e3)
- What: if a score-best chime plays on a landing frame, it takes the place of the routine landing sound.
- Verdict: improved. tools/w26_c468_score_best_landing.gd measured two clips before versus just the -8 dB record after, with the same landing height, velocity, hearts and record state. Solo landing kept its -21 dB cue. 250m and solo 500m landing, landing weight and record pickup probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:00 SGT.

## Cycle 469 - keep a score-best chime distinct at a jump crest (57f03c2)
- What: if the score-best chime plays at the top of a jump, it plays by itself instead of layering two pitches of the same clip.
- Verdict: improved. tools/w26_c469_score_best_crest.gd measured two cues before versus only the -8 dB record cue after. The 1.44m crest and best flag matched. A separate crest kept its -30 dB cue. Distance crests, treat overlap and landing on a score best passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:00 SGT.

## Cycle 470 - keep a score-best chime clear as a slide ends (8674371)
- What: when a slide ends on the score-best frame, the record chime plays without the routine release whoosh.
- Verdict: improved. tools/w26_c470_score_best_slide.gd measured two clips before versus only the -8 dB record after. The slide state, hearts, distance mark and best flag matched. A separate release retained its -30 dB cue. Mid-slide record, distance releases and score-best crest probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:00 SGT.

## Cycle 471 - keep close calls distinct from the score-best chime (f6c9c9f)
- What: a close-call reward on a score-best frame sounds underneath the record chime.
- Verdict: improved. tools/w26_c471_score_best_dodge.gd measured the close-call cue dropping from -8 dB to -17 dB, with the record steady at -8 dB. The best flag, two-dodge streak and 30-point bonus matched. Solo cues, distance dodges, shadow and slide probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:00 SGT.

## Cycle 472 - keep ring rewards distinct from the score-best chime (d04d821)
- What: if a ring clear lands on a score-best frame, the ring reward plays underneath the record chime.
- Verdict: improved. tools/w26_c472_score_best_clear.gd measured the ring cue at -17 dB instead of -8 dB, with the record steady at -8 dB. The best flag, distance mark and 20-point bonus matched. Standalone cues, close calls, distance ring clears and shadow mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 16:02 SGT (22/22/22/22/18).

## Cycle 473 - give impacts priority over the distance-record chime (9b408e4)
- What: if the runner hits an obstacle while crossing the personal distance record, the tape chime plays more softly than the impact.
- Verdict: improved. tools/w26_c473_tape_impact.gd measured the tape chime at -20 dB instead of -8 dB, with the hit steady at -8 dB and the same heart cost and feedback. Solo tape and solo hit kept their usual mix. Shared-distance, score-best and 500m probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:02 SGT.

## Cycle 474 - keep a new shield clear over the distance-record chime (ebc1d0c)
- What: when a new shield is collected on the distance-record frame, the tape chime makes room for the equip sound. A spare shield does not lower it.
- Verdict: improved. tools/w26_c474_tape_shield.gd measured the tape cue at -17 dB instead of -8 dB with the equip cue steady at -8 dB. Shield state and the crossed tape matched. Spare shield, solo tape, tape impact, score-best equip and shared distance probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:02 SGT.

## Cycle 475 - keep the shadow warning clear over a distance record (6ff49a0)
- What: the distance-record tape chime softens when it shares a frame with a new shadow warning. An already-warned shadow does not affect it.
- Verdict: improved. tools/w26_c475_tape_shadow.gd measured the chime at -17 dB instead of -8 dB with the warning unchanged at -8 dB. The tape and shadow state matched. Solo tape, already-active warning, tape shield and impact and score-best shadow probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:02 SGT.

## Cycle 476 - keep magnet expiry clear over a distance record (b22d225)
- What: when the magnet expires as the runner crosses the distance-record tape, the record chime plays more softly than the expiry cue.
- Verdict: improved. tools/w26_c476_tape_expiry.gd measured the record chime at -17 dB instead of -8 dB with expiry steady at -8 dB. The tape state and zero remaining magnet time matched. Solo tape, an active magnet, shadow, shield, impact and score-best expiry probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:02 SGT.

## Cycle 477 - keep protection release clear over a distance record (52cb9d4)
- What: the distance-record tape chime makes room for the release sound if post-hit protection ends on the same frame.
- Verdict: improved. tools/w26_c477_tape_guard.gd measured the tape cue at -32 dB instead of -8 dB, with release steady at -28 dB and the same tape and zero protection state. Solo tape and still-active protection retained their previous mix. Expiry, shadow, impact and score-best release probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:02 SGT.

## Cycle 478 - keep chain timeout clear over a distance record (1d99874)
- What: if the treat chain times out on the distance-record frame, the tape cue makes room for the timeout sound.
- Verdict: improved. tools/w26_c478_tape_chain_timeout.gd measured the tape chime at -24 dB instead of -8 dB, with timeout steady at -18 dB. The crossed tape and expired chain matched. A still-active chain left the tape cue unchanged. Release, expiry, shadow and score-best timeout probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 17:00 SGT (22/22/22/22/18).

## Cycle 479 - keep the magnet reminder clear over a distance record (32c876c)
- What: if the last-second magnet reminder sounds at the distance-record tape, the record chime plays underneath it.
- Verdict: improved. tools/w26_c479_tape_magnet_reminder.gd measured the record cue at -30 dB instead of -8 dB and the reminder unchanged at -25 dB. The crossed tape and 0.98 seconds left matched. Solo tape, active magnet, timeout, expiry, shadow and score-best reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:00 SGT.

## Cycle 480 - keep the chain reminder clear over a distance record (be753f5)
- What: the distance-record tape chime plays more softly if the last-second chain reminder sounds on the same frame.
- Verdict: improved. tools/w26_c480_tape_chain_reminder.gd measured the tape cue at -30 dB instead of -8 dB with reminder steady at -26 dB. The crossed tape, two-treat chain and 0.98 seconds remaining matched. Solo tape, active chain, timeout and magnet and record reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:00 SGT.

## Cycle 481 - keep magnet activation distinct at a distance record (8f8334b)
- What: if a treat starts the magnet on the distance-record frame, the tape chime makes room for the activation cue.
- Verdict: improved. tools/w26_c481_tape_magnet_start.gd measured the tape chime at -18 dB instead of -8 dB and activation unchanged at -8 dB, with the same treat, tape state and three seconds of magnet time. Solo tape, solo activation, chain and magnet reminders and score-best activation passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:00 SGT.

## Cycle 482 - keep the distance-record chime distinct from routine pickups (2e29c77)
- What: if a routine treat pickup coincides with crossing the distance-record tape, the pickup sounds more softly beneath the tape chime.
- Verdict: improved. tools/w26_c482_tape_pickup.gd measured pickup gain at -18 dB instead of -8 dB, with the record cue steady at -8 dB. The crossed tape and pickup count matched. Solo tape and pickup, magnet activation, impact, score-best pickup and shared distance probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:00 SGT.

## Cycle 483 - keep the distance-record chime clear on landing (5fce89b)
- What: when the runner lands on the frame they cross the distance-record tape, the chime takes the place of the routine landing cue.
- Verdict: improved. tools/w26_c483_tape_landing.gd measured two cues before versus only the -8 dB record chime after. Landing, hearts and tape state matched. An ordinary landing retained its -21 dB sound. Score-best and 500m landing, landing weight and tape pickup probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:00 SGT.

## Cycle 484 - keep the distance-record chime clear at a jump crest (ec2ad01)
- What: crossing the distance-record tape at the top of a jump plays the record chime without the second pitch of the same clip.
- Verdict: improved. tools/w26_c484_tape_crest.gd measured two clips before versus only the -8 dB record after, with the same tape state and 1.44m crest. A separate crest retained the -30 dB cue. Score and distance crest, tape landing and treat overlap probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 18:01 SGT (22/22/22/22/18).

## Cycle 485 - keep the distance-record chime clear as a slide ends (684f983)
- What: when a slide ends as the runner crosses the distance-record tape, the record chime plays without the routine slide-release whoosh.
- Verdict: improved. tools/w26_c485_tape_slide.gd measured two cues before versus only the -8 dB record chime after, with the same slide state, hearts and tape status. A separate slide release kept its -30 dB cue. A record mid-slide, other milestone slide cues and tape crest probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:01 SGT.

## Cycle 486 - keep close calls distinct from the distance-record chime (48d5625)
- What: close calls that coincide with the distance record sound more softly beneath the tape chime.
- Verdict: improved. tools/w26_c486_tape_dodge.gd measured the dodge cue at -17 dB instead of -8 dB, with the record steady at -8 dB. The same two-dodge streak, 30-point bonus and tape state matched. Separate dodge and tape cues, score and 500m overlaps, shadow warning and tape slide probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:01 SGT.

## Cycle 487 - keep ring rewards distinct from the distance-record chime (89c16c1)
- What: if the runner clears a ring on the distance-record frame, the reward sounds more softly under the tape chime.
- Verdict: improved. tools/w26_c487_tape_clear.gd measured the ring reward at -17 dB instead of -8 dB, with tape steady at -8 dB and the same crossed tape and 20-point bonus. Separate ring and tape cues, score and 500m overlaps, close calls and shadow mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:01 SGT.

## Cycle 488 - keep impact feedback clear on a gold unlock (e13331b)
- What: if the runner takes a hit on the gold unlock frame, the unlock chime plays underneath the impact cue.
- Verdict: improved. tools/w26_c488_gold_impact.gd measured the unlock chime at -20 dB instead of -8 dB with the hit still at -8 dB. Unlock state, treats and heart cost matched. A gold unlock without a hit kept its -8 dB chime. Partial progress, simultaneous goal legs and score-best mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:01 SGT.

## Cycle 489 - keep a new shield audible on a gold unlock (0075a3a)
- What: when a new shield is collected on the gold unlock frame, the unlock chime plays underneath the equip sound. A spare shield does not lower the chime.
- Verdict: improved. tools/w26_c489_gold_shield.gd measured the gold chime at -17 dB instead of -8 dB, with equip steady at -8 dB and no change to unlock or shield state. Solo gold, spare shield, impact, partial-goal shield and shared goal-leg probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:01 SGT.

## Cycle 490 - keep the shadow warning clear on a gold unlock (41bd18b)
- What: a new shadow warning in Chase takes priority over a gold unlock chime. If the shadow has already warned, the unlock sounds as usual.
- Verdict: improved. tools/w26_c490_gold_shadow.gd measured the unlock chime at -17 dB instead of -8 dB and the warning steady at -8 dB. The unlock and warning states matched. Solo unlock, already-active warning, shield, impact, partial progress and simultaneous goal-leg probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 19:01 SGT (22/22/22/22/18).

## Cycle 491 - keep magnet expiry clear on a gold unlock (975b10e)
- What: the gold unlock chime plays beneath the expiry cue if the magnet stops pulling on the same frame.
- Verdict: improved. tools/w26_c491_gold_expiry.gd measured the gold chime at -17 dB instead of -8 dB, with expiry steady at -8 dB and both the unlock and zero magnet time unchanged. Solo gold, active magnet, shadow, shield, impact and partial progress expiry probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:01 SGT.

## Cycle 492 - keep protection release clear on a gold unlock (392d545)
- What: if post-hit protection ends on the gold unlock frame, the unlock chime makes room for the release cue.
- Verdict: improved. tools/w26_c492_gold_guard.gd measured the unlock at -32 dB instead of -8 dB, with release unchanged at -28 dB. The same gold unlock and zero protection matched. Protection that was still active did not lower the chime. Expiry, shadow, impact and distance-record release probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:01 SGT.

## Cycle 493 - keep chain timeout clear on a gold unlock (8440c9c)
- What: when a treat chain times out on the gold unlock frame, the unlock note plays underneath the timeout cue.
- Verdict: improved. tools/w26_c493_gold_chain_timeout.gd measured the gold chime at -24 dB instead of -8 dB with timeout steady at -18 dB. The unlock and expired chain matched. Solo gold and still-active chain kept the normal chime. Protection release, expiry, impact and partial progress timeout probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:01 SGT.

## Cycle 494 - keep the last-second magnet reminder clear on a gold unlock (dfacf57)
- What: when the last-second magnet reminder sounds on a gold unlock frame, the unlock chime plays more softly.
- Verdict: improved. tools/w26_c494_gold_magnet_reminder.gd measured the unlock chime at -30 dB instead of -8 dB, with the reminder steady at -25 dB. The unlock and 0.98 seconds left matched. Solo gold, an active magnet before the warning, timeout, expiry, shadow and partial-distance reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:01 SGT.

## Cycle 495 - keep the chain reminder clear on a gold unlock (93d27fc)
- What: if the last-second treat-chain reminder plays on a gold unlock frame, the unlock chime makes room for it.
- Verdict: improved. tools/w26_c495_gold_chain_reminder.gd measured the unlock chime at -30 dB instead of -8 dB, with the reminder steady at -26 dB. Unlock, two-treat chain and 0.98 seconds remaining matched. Solo gold, still-active chain before the reminder, magnet reminder, chain timeout and distance record reminder probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 19:01 SGT.

## Cycle 496 - keep magnet activation distinct on a gold unlock (43c8e1e)
- What: when a treat starts the magnet on the gold unlock frame, the unlock chime plays underneath the activation sound.
- Verdict: improved. tools/w26_c496_gold_magnet_start.gd measured the gold chime at -18 dB instead of -8 dB, with activation steady at -8 dB. The unlock, treat count and three seconds of magnet time matched. Separate cues, chain reminder, magnet reminder, partial-distance activation and simultaneous goal-leg probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 20:04 SGT (22/22/22/22/18).

## Cycle 497 - keep the gold unlock chime distinct from routine pickups (5150532)
- What: if an ordinary treat pickup lands on the gold unlock frame, its sound plays underneath the unlock cue. A newly activated magnet retains priority.
- Verdict: improved. tools/w26_c497_gold_pickup.gd measured the pickup at -18 dB instead of -8 dB, with the chime steady at -8 dB and the same unlock and treat count. Separate pickup and unlock, magnet activation, both goal legs, partial progress and impact probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:04 SGT.

## Cycle 498 - keep a gold unlock clear on landing (6434521)
- What: when the runner lands on the gold unlock frame, the unlock chime plays without the routine landing sound.
- Verdict: improved. tools/w26_c498_gold_landing.gd measured two clips before versus only the -8 dB unlock chime after, with the same landing and unlock state. A separate landing kept its -21 dB cue. Gold pickup, tape and partial-progress landing and landing-weight probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:04 SGT.

## Cycle 499 - keep a gold unlock chime clear at a jump crest (e4ecaca)
- What: when the gold unlock lands at the top of a jump, its chime plays without the second pitch of the same clip.
- Verdict: improved. tools/w26_c499_gold_crest.gd measured two clips before versus only the -8 dB gold cue after, with the same 1.44m crest and unlock flag. A separate crest retained the -30 dB cue. Gold landing, tape and partial-distance crests and treat overlap passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:04 SGT.

## Cycle 500 - keep the gold unlock chime clear as a slide ends (c1fe18b)
- What: if a slide ends on a gold unlock frame, the gold chime takes the place of the routine slide-release whoosh.
- Verdict: improved. tools/w26_c500_gold_slide.gd measured two cues before versus just the -8 dB gold chime after, with the same slide timer, hearts and unlock. A separate release still sounds at -30 dB. Mid-slide unlock, gold crest and other slide-release probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:04 SGT.

## Cycle 501 - keep close calls distinct from the gold unlock chime (61c1ad4)
- What: when a close-call reward lands on a gold unlock frame, the reward plays more softly underneath the chime.
- Verdict: improved. tools/w26_c501_gold_dodge.gd measured the close-call cue at -17 dB instead of -8 dB, with gold steady at -8 dB and the same unlock, two-dodge streak and 30-point bonus. Solo cues, gold slide, distance dodges and shadow mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:04 SGT.

## Cycle 502 - keep ring rewards distinct from the gold unlock chime (add2ecf)
- What: when a ring clear lands on the gold unlock frame, its reward note plays under the unlock chime.
- Verdict: improved. tools/w26_c502_gold_clear.gd measured the ring cue at -17 dB instead of -8 dB, with the gold chime steady at -8 dB. The unlock and 20-point bonus matched. Separate cues, gold close calls, distance ring rewards and shadow probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 21:05 SGT (22/22/22/22/18).

## Cycle 503 - keep the top-speed cue clear over a score best (db02de4)
- What: when a score best lands on the frame the runner reaches top speed, the record chime plays underneath the speed cue.
- Verdict: improved. tools/w26_c503_score_best_top_speed.gd measured the record at -17 dB instead of -8 dB at the Normal and Hard caps, with the speed cue steady at -8 dB and no change to speed, record flag or status text. Separate record and cap, other ramps, impact and magnet activation probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:05 SGT.

## Cycle 504 - keep the top-speed cue clear on a gold unlock (98711e9)
- What: when a gold unlock lands on the frame the runner reaches top speed, the unlock chime makes room for the speed cue.
- Verdict: improved. tools/w26_c504_gold_top_speed.gd measured the unlock at -17 dB instead of -8 dB at the Normal and Hard caps, with the speed cue steady at -8 dB and no change to cap, unlock or status text. Solo speed and gold, score best, magnet activation and impact probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:05 SGT.

## Cycle 505 - keep the top-speed cue clear over a distance record (12febb7)
- What: when the runner reaches top speed as they cross the distance-record tape, the tape chime makes room for the speed cue.
- Verdict: improved. tools/w26_c505_tape_top_speed.gd measured the tape chime at -17 dB instead of -8 dB at the Normal and Hard caps, with the speed cue steady at -8 dB and the same cap, tape state and status text. Solo cues, score and gold overlaps, shared distance cues and magnet activation passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:05 SGT.

## Cycle 506 - keep the top-speed cue clear over the 500m chime (1673634)
- What: when a solo 500m marker coincides with top speed, the distance chime makes room for the speed cue.
- Verdict: improved. tools/w26_c506_big_mark_top_speed.gd measured the milestone at -17 dB instead of -8 dB at the Normal and Hard caps, with the speed cue steady at -8 dB and the same speed, distance mark and status. Solo cues, best and gold overlaps, and milestone magnet activation passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:05 SGT.

## Cycle 507 - keep the top-speed cue clear over the 250m chime (cf619e0)
- What: the 250m progress chime plays underneath the top-speed cue if both land on the same frame.
- Verdict: improved. tools/w26_c507_distance_top_speed.gd measured progress at -17 dB instead of -8 dB at the Normal and Hard caps, with the speed cue steady at -8 dB and the same speed, progress flag and status. Separate cues, other distance overlaps, speed ramps and magnet activation passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:05 SGT.

## Cycle 508 - keep the top-speed cue clear on the tenth treat (54830c8)
- What: the tenth-treat progress chime plays underneath the speed cue if both land on the frame the runner reaches top speed.
- Verdict: improved. tools/w26_c508_treat_goal_top_speed.gd measured the progress chime at -17 dB instead of -8 dB at the Normal and Hard caps. The speed cue stayed at -8 dB, the pickup at -18 dB, and speed, treat count and progress matched. Separate cues, the 250m overlap, magnet activation, impact and speed ramp probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 22:05 SGT (22/22/22/22/18).

## Cycle 509 - keep the top-speed cue clear on landing (337dc20)
- What: when the runner reaches top speed on touchdown, the speed cue plays without the routine landing thud.
- Verdict: improved. tools/w26_c509_top_speed_landing.gd measured two cues before versus just the -8 dB speed cue after, with the same speed, landing and hearts. A separate landing kept its -21 dB sound. Gold landing, landing weight, tenth-treat overlap and isolated speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT.

## Cycle 510 - keep the top-speed cue clear at a jump crest (e20d652)
- What: if the runner reaches top speed at the top of a jump, the speed cue plays by itself instead of overlapping the routine crest cue.
- Verdict: improved. tools/w26_c510_top_speed_crest.gd measured two cues before versus only the -8 dB speed cue after, with the same cap and 1.44m crest. A separate crest kept its -30 dB sound. Top-speed landing, gold crest, treat overlap and speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT.

## Cycle 511 - keep the top-speed cue clear as a slide ends (9d6b10f)
- What: when a slide ends on the top-speed frame, the speed whoosh plays without a second pitch of the same clip.
- Verdict: improved. tools/w26_c511_top_speed_slide.gd measured two cues before versus only the -8 dB top-speed cue after, with the same cap, slide time and hearts. A separate release kept its -30 dB sound. Top speed mid-slide, the crest, gold release and ordinary speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT.

## Cycle 512 - keep close calls distinct from the top-speed cue (c702893)
- What: if a close-call reward lands as the runner reaches top speed, it plays underneath the speed cue.
- Verdict: improved. tools/w26_c512_top_speed_dodge.gd measured the close-call cue at -17 dB instead of -8 dB, with the speed cue steady at -8 dB. The cap, two-dodge streak and 30-point bonus matched. Solo cues, speed and slide, gold and shadow dodge and ramp probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT.

## Cycle 513 - keep ring rewards distinct from the top-speed cue (8a670bb)
- What: if a ring clear lands as the runner reaches top speed, the ring reward plays more softly than the speed cue.
- Verdict: improved. tools/w26_c513_top_speed_clear.gd measured the ring note at -17 dB instead of -8 dB with speed steady at -8 dB. The cap and 20-point bonus matched. Solo cues, speed and dodge, gold and shadow overlaps and the speed ramp probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT.

## Cycle 514 - keep the shield-save sound clear at top speed (125aa90)
- What: if a shield absorbs a hit on the top-speed frame, the speed whoosh makes room for the impact sound.
- Verdict: improved. tools/w26_c514_top_speed_impact.gd measured the normal cap cue at -20 dB instead of -8 dB, with shield absorption steady at -8 dB and the same cap, spent shield and hearts. Separate speed and absorption, ring clear, tenth-treat mix and isolated ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 106/106 full native regression at 23:06 SGT (22/22/22/22/18).

## Cycle 515 - keep a new shield audible at top speed (dc6b4d1)
- What: a shield equip that coincides with top speed takes priority over the speed whoosh. A spare shield leaves the whoosh unchanged.
- Verdict: improved. tools/w26_c515_top_speed_shield.gd measured the speed cue at -17 dB instead of -8 dB while the equip cue stayed at -8 dB. The cap and shield state matched. Solo speed, spare shield, shield absorption, gold overlap and ordinary speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:06 SGT.

## Cycle 516 - keep magnet expiry clear over the top-speed cue (1d17841)
- What: when the magnet stops pulling on the top-speed frame, the whoosh makes room for the expiry cue.
- Verdict: improved. tools/w26_c516_top_speed_expiry.gd measured the speed cue at -17 dB instead of -8 dB and expiry steady at -8 dB. The cap and expired magnet matched. A still-active magnet did not lower the cue. Shield equip and absorption, gold expiry and the isolated speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:06 SGT.

## Cycle 517 - keep protection release clear over the top-speed cue (8ce7e56)
- What: if protection ends on the top-speed frame, the speed whoosh plays underneath the release cue.
- Verdict: improved. tools/w26_c517_top_speed_guard.gd measured the top-speed cue at -32 dB instead of -8 dB, with release steady at -28 dB. The cap and zero protection matched. Solo speed and still-active protection retained their previous gain. Magnet expiry, equip, absorption and gold release probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:06 SGT.

## Cycle 518 - keep chain timeout clear over the top-speed cue (77a88b9)
- What: when a treat chain times out on the top-speed frame, the speed cue plays underneath the timeout sound.
- Verdict: improved. tools/w26_c518_top_speed_chain_timeout.gd measured the speed whoosh at -24 dB instead of -8 dB while timeout held at -18 dB. The cap and expired chain matched. Solo speed, still-active chain, protection release, magnet expiry, gold timeout and the ramp probes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:06 SGT.

## Cycle 519 - keep the magnet reminder clear at top speed (72283f8)
- What: the last-second magnet reminder takes priority over the whoosh if both play on the top-speed frame.
- Verdict: improved. tools/w26_c519_top_speed_magnet_reminder.gd measured the speed cue at -30 dB instead of -8 dB with the reminder steady at -25 dB. Top speed and 0.98 seconds remaining matched. Solo speed, active magnet, chain timeout, expiry, gold reminder and speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 23:06 SGT on Dec 14.

## Cycle 520 - keep the chain warning clear at top speed (3f5304e)
- What: the 2x chain-break warning takes priority over the whoosh if both play on the top-speed frame, same as the other record chimes.
- Verdict: improved. tools/w26_c520_top_speed_chain_warning.gd measured the speed cue at -30 dB instead of -8 dB with the warning steady at -26 dB. Top speed, 2x chain and 0.98 seconds remaining matched. Solo speed, magnet reminder, chain timeout, magnet expiry and speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 00:17 SGT on Dec 15.

## Cycle 521 - keep magnet activation clear at top speed (20614bf)
- What: the speed whoosh makes room for the new magnet chime when a third treat activates the magnet at top speed.
- Verdict: improved. tools/w26_c521_top_speed_magnet_start.gd measured the whoosh at -18 dB instead of -8 dB while the magnet held at -8 dB. Speed, one treat collected, chain reset and the three-second magnet duration matched. Separate cues, chain warning, magnet reminder, gold unlock and tenth-treat mix passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:17 SGT on Dec 15.

## Cycle 522 - separate ordinary pickups from the top-speed cue (eed365f)
- What: an ordinary treat pickup stays audible underneath the speed whoosh when both land on the top-speed frame. Stronger existing reductions still apply.
- Verdict: improved. tools/w26_c522_top_speed_treat.gd measured the pickup at -18 dB instead of -8 dB and the speed cue steady at -8 dB. Speed, treat count and chain matched. Solo cues, magnet activation, tenth-treat progress, chain warning and isolated speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:17 SGT on Dec 15.

## Cycle 523 - skip the shield-ahead bell when a shield is equipped (d24594d)
- What: if a runner equips a shield on the same frame another shield appears ahead, only the equip sound plays. The shield ahead still spawns.
- Verdict: improved. tools/w26_c523_shield_ahead_equip.gd measured bell plus equip before versus the -8 dB equip cue alone after, with the same equipped shield and one shield still ahead. Solo bell, solo equip, shield held, mute, top-speed equip and absorption passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:17 SGT on Dec 15.

## Cycle 524 - give the magnet reminder priority over the shield-ahead bell (3f5b0d5)
- What: if a shield appears ahead on the same frame as the last-second magnet reminder, keep the reminder and skip the less urgent bell. The shield still spawns.
- Verdict: improved. tools/w26_c524_shield_ahead_magnet_reminder.gd measured two overlapping clips at -26 and -25 dB before versus only the -25 dB reminder after, with one shield ahead and 0.98 seconds of magnet left in both cases. Isolated bell and reminder, an active magnet, shield equip, held and muted controls, and top-speed reminder and expiry passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 00:17 SGT on Dec 15.

## Cycle 525 - keep magnet expiry separate from the shield-ahead bell (d32d742)
- What: when the magnet expires on the frame a shield appears ahead, play the expiry cue alone. The shield still spawns.
- Verdict: improved. tools/w26_c525_shield_ahead_magnet_expiry.gd measured a -26 dB bell plus a -8 dB power-down before versus the same power-down alone after. One shield spawned and the magnet reached zero in both cases. The bell, expiry and active-magnet controls, magnet reminder and shield-equip overlaps, held and muted controls, and top-speed expiry passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 01:24 SGT on Dec 15.

## Cycle 526 - keep the chain warning clear when a shield appears (b2d2705)
- What: the last-second chain warning plays without the shield-ahead bell if both are due on the same frame. The shield still spawns.
- Verdict: improved. tools/w26_c526_shield_ahead_chain_warning.gd measured bell plus warning at -26 dB each before versus the same warning alone after, with one shield ahead and a 2x chain at 0.98 seconds remaining in both cases. Isolated bell and warning, an active chain, shield equip, magnet reminder and expiry, and the top-speed warning passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:24 SGT on Dec 15.

## Cycle 527 - keep the chain timeout clear when a shield appears (8e1db98)
- What: when the treat chain expires on the frame a shield spawns ahead, keep the timeout sound without the bell. The shield still spawns.
- Verdict: improved. tools/w26_c527_shield_ahead_chain_timeout.gd measured the -18 dB timeout plus -26 dB bell before versus the unchanged timeout alone after. One shield spawned and the chain reached zero in both cases. Isolated bell and timeout, an active chain, the chain warning, magnet expiry, shield equip and top-speed timeout passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:24 SGT on Dec 15.

## Cycle 528 - keep protection ending clear when a shield appears (ccc98ad)
- What: when post-hit protection ends on the frame a shield appears ahead, play the protection-end cue alone. The shield still spawns.
- Verdict: improved. tools/w26_c528_shield_ahead_guard_release.gd measured the -28 dB release plus the -26 dB bell before versus the same release alone after. One shield spawned and protection reached zero in both cases. Standalone cues, still-active protection, chain timeout, magnet reminder, shield equip and top-speed release passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:24 SGT on Dec 15.

## Cycle 529 - keep the new magnet cue clear when a shield appears (31c14c9)
- What: the magnet activation chime plays alone if a shield spawns ahead on the same frame. The shield still spawns.
- Verdict: improved. tools/w26_c529_shield_ahead_magnet_start.gd measured the -8 dB magnet plus -26 dB bell before versus the same magnet chime alone after. Shield count, treat count, chain reset and three-second magnet duration matched. Solo cues and overlaps with shield equip, protection ending, magnet reminder and expiry, and top speed passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 01:24 SGT on Dec 15.

## Cycle 530 - keep the tenth-treat milestone clear when a shield appears (19e7e77)
- What: skip the shield-ahead bell when the tenth treat plays its progress chime. The shield still spawns, and ordinary pickups do not suppress the bell.
- Verdict: improved. tools/w26_c530_shield_ahead_treat_goal.gd measured the -18 dB pickup, -8 dB progress chime and -26 dB bell before versus the same pickup and progress chime without the bell after. One shield, ten treats and the recorded milestone matched. Bell alone, milestone alone, ordinary pickup, and magnet, chain, equip and top-speed overlaps passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 02:30 SGT on Dec 15.

## Cycle 531 - keep the 250m progress cue clear when a shield appears (1325f7f)
- What: a shield that spawns ahead on the 250m progress frame stays on the course, but its bell makes room for the progress chime.
- Verdict: improved. tools/w26_c531_shield_ahead_distance_goal.gd measured -8 dB progress and a -26 dB bell before versus the same progress cue alone after. One shield spawned and the distance goal was recorded both times. Separate cues, shield equip, held and muted cases, tenth-treat progress and magnet activation passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:30 SGT on Dec 15.

## Cycle 532 - keep the 500m milestone clear when a shield appears (376a830)
- What: the distance milestone plays without the shield-ahead bell when both are due on the 500m frame. The shield still spawns.
- Verdict: improved. tools/w26_c532_shield_ahead_big_mark.gd measured the -8 dB milestone and -26 dB bell before versus the same milestone alone after. One shield spawned and the distance marker reached 5 in both cases. Separate cues, the 250m and tenth-treat overlaps, shield equip, spare shield and muted bell controls passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:30 SGT on Dec 15.

## Cycle 533 - keep the best-score chime clear when a shield appears (b4443d9)
- What: the personal-best score chime plays without the shield-ahead bell when both are due on one frame. The shield still spawns.
- Verdict: improved. tools/w26_c533_shield_ahead_score_best.gd measured a -8 dB best-score chime and -26 dB bell before versus the same best-score chime alone after. One shield spawned and the best-score flag was set in both cases. Separate cues, 250m and 500m milestones, shield equip, spare shield and mute passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 02:30 SGT on Dec 15.

## Cycle 534 - keep the distance record clear when a shield appears (e72f374)
- What: the distance-record tape chime plays without the shield-ahead bell when both are due on one frame. The shield still spawns.
- Verdict: improved. tools/w26_c534_shield_ahead_distance_record.gd measured an -8 dB record chime and -26 dB bell before versus the same record chime alone after. One shield spawned and the tape was marked crossed both times. Separate cues, best-score, distance milestone, shield equip, spare shield and mute passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 03:38 SGT on Dec 15.

## Cycle 535 - keep the gold unlock clear when a shield appears (75e46dd)
- What: the gold unlock plays without the shield-ahead bell when both happen on the same frame. The shield still spawns.
- Verdict: improved. tools/w26_c535_shield_ahead_gold.gd measured the -8 dB unlock and -26 dB bell before versus the same unlock alone after, with gold earned and one shield ahead in both cases. Separate cues, distance record, 250m progress, shield equip, spare shield and mute passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:38 SGT on Dec 15.

## Cycle 536 - keep the top-speed cue clear when a shield appears (5edb929)
- What: the top-speed whoosh plays without the shield-ahead bell when both are due on one frame. The shield still spawns.
- Verdict: improved. tools/w26_c536_shield_ahead_top_speed.gd measured the -8 dB whoosh and -26 dB bell before versus the same whoosh alone after. One shield spawned at the same Normal speed cap in both cases. Standalone cues, earlier speed ramps, shield equip and spare shield, gold unlock, distance record and mute passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:38 SGT on Dec 15.

## Cycle 537 - keep the shield-ahead bell clear on landing (c90fb1b)
- What: when a shield appears ahead on the landing frame, the bell takes priority over the ordinary landing sound. Standalone landings keep their sound.
- Verdict: improved. tools/w26_c537_shield_ahead_landing.gd measured the -26 dB bell and -21 dB landing before versus the same bell alone after. The runner landed with the same height, velocity and hearts, and one shield spawned. Separate bell and landing, muted and held shields, shield equip and top-speed overlaps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:38 SGT on Dec 15.

## Cycle 538 - keep the shield-ahead bell clear as a slide ends (27d1e74)
- What: when a shield appears ahead as a grounded slide ends, the bell takes priority over the slide-release whoosh. Standalone slide releases keep their sound.
- Verdict: improved. tools/w26_c538_shield_ahead_slide.gd measured the -26 dB bell and -30 dB whoosh before versus the same bell alone after. The slide ended and one shield spawned, with hearts unchanged. Separate cues, landing, top speed, shield equip, held and muted controls passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:38 SGT on Dec 15.

## Cycle 539 - keep the shield-ahead bell clear at the jump crest (6e0ffd7)
- What: the shield-ahead bell takes priority over the jump crest sound when both are due on one frame. Jump crests without the bell keep their sound.
- Verdict: improved. tools/w26_c539_shield_ahead_crest.gd measured the -26 dB bell plus -30 dB crest before versus the unchanged bell alone after. Height was 1.44m at the crest and one shield spawned in both cases. Separate cues, slide release, landing, held and muted shields, and top-speed crest passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 03:38 SGT on Dec 15.

## Cycle 540 - keep the near-miss cue clear when a shield appears (752a4fe)
- What: if a near-miss cue plays on the same frame a shield appears ahead, keep the near-miss cue without the bell. The shield still spawns.
- Verdict: improved. tools/w26_c540_shield_ahead_dodge.gd measured the -26 dB bell plus -8 dB dodge before versus the same dodge cue alone after. One shield spawned, +30 risk points were awarded and the streak reached two in both cases. Standalone cues, crest, slide release, held and muted shields, and top-speed dodge passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 04:50 SGT on Dec 15.

## Cycle 541 - keep ring-clear feedback clear when a shield appears (9f8930b)
- What: the ring-clear cue takes priority over the bell if a shield appears ahead on the same frame. The shield still spawns.
- Verdict: improved. tools/w26_c541_shield_ahead_ring_clear.gd measured the -26 dB bell plus the -8 dB ring-clear cue before versus the same clear cue alone after. One shield spawned and the +20 jump bonus matched. Separate cues, dodge, crest, held and muted shields, and the top-speed clear passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:50 SGT on Dec 15.

## Cycle 542 - keep the first speed ramp clear when a shield appears (7d2b517)
- What: the first speed ramp plays without the shield-ahead bell if both are due on one frame. The shield still spawns.
- Verdict: improved. tools/w26_c542_shield_ahead_first_ramp.gd measured the -14 dB whoosh plus -26 dB bell before versus the same whoosh alone after. Speed and the one shield ahead matched. Standalone cues, speed ramps and caps, ring clear, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:50 SGT on Dec 15.

## Cycle 543 - keep the middle speed ramp clear when a shield appears (9b5b3e6)
- What: the middle speed ramp takes priority over the bell when both land on the same frame. The shield still spawns.
- Verdict: improved. tools/w26_c543_shield_ahead_middle_ramp.gd measured an -11 dB speed cue and -26 dB bell before versus the same speed cue alone after, with identical speed and one shield spawned. Separate cues, first ramp, top speed, all cap sounds, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:50 SGT on Dec 15.

## Cycle 544 - keep the treat shower cue clear when a shield appears (b6f3c37)
- What: the treat-shower chime takes priority over the bell when a shield appears ahead on the same frame. Single pickups still let the bell play.
- Verdict: improved. tools/w26_c544_shield_ahead_shower.gd measured the 1.40x, -8 dB chime plus -26 dB bell before versus the same chime alone after. One shield spawned, three treats were counted and the shower message matched. The standalone shower, ordinary pickup, tenth treat, magnet activation, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:50 SGT on Dec 15.

## Cycle 545 - keep the sky-treat cue clear when a shield appears (235fd3e)
- What: a treat pickup high in a jump plays without the shield-ahead bell when both fall on one frame. Ordinary ground pickups leave the bell unchanged.
- Verdict: improved. tools/w26_c545_shield_ahead_sky_treat.gd measured the 1.16x, -8 dB pickup plus -26 dB bell before versus the same pickup alone after. One treat counted, one shield spawned and jump height was 1.28m in both cases. Standalone sky pickup, ordinary ground pickup, treat shower, tenth treat, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 04:50 SGT on Dec 15.

## Cycle 546 - keep the one-more-treat cue clear when a shield appears (ea4bc6b)
- What: when a pickup brings the chain to two treats on the shield-spawn frame, keep the chain cue without the shield-ahead bell. An ordinary first pickup still lets the bell play.
- Verdict: improved. tools/w26_c546_shield_ahead_chain_setup.gd measured the 1.12x, -8 dB pickup plus -26 dB bell before versus the unchanged pickup alone after. One shield and one treat were recorded and the chain reached two in both cases. Separate chain cue, ordinary pickup, sky treat, shower, magnet activation, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 05:49 SGT on Dec 15.

## Cycle 547 - keep the repeat-chain cue clear when a shield appears (8e41dbc)
- What: a chain completed while the magnet is active keeps its payoff sound without the shield-ahead bell if both happen on one frame. The shield still spawns, and a normal pickup still lets the bell play.
- Verdict: improved. tools/w26_c547_shield_ahead_repeat_chain.gd measured the 1.28x, -8 dB pickup plus -26 dB bell before versus the same pickup alone after. A shield spawned, one treat landed, the chain reset, the +25 bonus posted and the magnet had 1.975 seconds left in both cases. Separate payoff, ordinary pickup, chain setup, sky treat, shower, magnet activation, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:49 SGT on Dec 15.

## Cycle 548 - keep buffered takeoff clear when a shield appears (5541fa9)
- What: when a buffered jump fires as a shield appears ahead, the takeoff sound confirms the input without the shield-ahead bell. The shield still spawns.
- Verdict: improved. tools/w26_c548_shield_ahead_buffered_jump.gd measured the -8 dB jump plus -26 dB bell before versus the same jump alone after. Jump velocity, heights, hearts and the one shield ahead matched. Separate cues, ordinary landing, jump crest, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:49 SGT on Dec 15.

## Cycle 549 - make room for the shield-ahead bell during lane shifts (99afcf8)
- What: an overlapping lane shuffle plays beneath the shield-ahead bell. Lane shifts without the bell keep their usual level.
- Verdict: improved. tools/w26_c549_shield_ahead_lane_shift.gd measured the shuffle dropping from -28 dB to -34 dB while the bell stayed at -26 dB. Lane, position, hearts and the one shield ahead matched. Separate cues, buffered takeoff, near misses, held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:49 SGT on Dec 15.

## Cycle 550 - keep direct takeoff clear when a shield appears (093b65f)
- What: a jump pressed from the ground keeps its takeoff sound without the shield-ahead bell if a shield appears during takeoff. Buffered jumps keep the same priority and the shield still spawns.
- Verdict: improved. tools/w26_c550_shield_ahead_takeoff.gd measured the -8 dB jump plus -26 dB bell before versus the same jump alone after. Launch height, velocity, hearts and one shield ahead matched. Standalone cues, buffered takeoff, lane shift, landing, and held and muted shields passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 05:49 SGT on Dec 15.

## Cycle 551 - give left and right lane shifts distinct footstep pitches (e1d2289)
- What: a grounded shift left sounds slightly lower than a shift right. Lane movement and volume are unchanged.
- Verdict: improved. tools/w26_c551_lane_shift_direction.gd measured both directions at 1.15x pitch before versus 1.08x left and 1.22x right at the same -28 dB after. The same lanes were reached. Muted shifts and blocked edge taps stayed silent. The rapid-tap single shuffle and shield-bell mix passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 at 06:49 SGT on Dec 15.

## Cycle 552 - keep impact sounds distinct from lane shuffles (0aded28)
- What: a hit makes any playing lane shuffle quieter so the impact sound takes priority. A shift with no hit keeps its normal level.
- Verdict: improved. tools/w26_c552_lane_shift_impact.gd measured an overlapping foot shuffle at -34 dB instead of -28 dB while shield absorption held at -8 dB. The target lane, spent shield and hearts matched. Isolated cues, directional shifts, the shield-ahead bell mix and top-speed absorption passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:49 SGT on Dec 15.

## Cycle 553 - keep a new shield audible during lane shifts (85e6119)
- What: a lane shuffle plays more quietly under the new-shield equip cue. Picking up a spare shield leaves the shuffle unchanged.
- Verdict: improved. tools/w26_c553_lane_shift_equip.gd measured the shuffle at -34 dB instead of -28 dB while equip stayed at -8 dB. Lane, shield state and hearts matched. Separate shift and equip, spare shields, absorption, directional shifts, the shield-ahead bell and top-speed equip passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:49 SGT on Dec 15.

## Cycle 554 - keep the last-second magnet reminder clear during lane shifts (edce303)
- What: a lane shuffle plays more quietly under the last-second magnet reminder. A lane shift while the magnet still has plenty of time is unchanged.
- Verdict: improved. tools/w26_c554_lane_shift_magnet_reminder.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the reminder held at -25 dB. Lane, position, hearts and the 0.985-second magnet remainder matched. Isolated reminder, ordinary active magnet, shield equip, shield-ahead bell and top-speed reminder passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:49 SGT on Dec 15.

## Cycle 555 - keep magnet expiry clear during lane shifts (f73a4ce)
- What: a lane shuffle plays more quietly under the magnet expiry cue. Shifts while the magnet is still active retain their level.
- Verdict: improved. tools/w26_c555_lane_shift_magnet_expiry.gd measured the shuffle at -34 dB instead of -28 dB while expiry stayed at -8 dB. Lane, position, hearts and the expired timer matched. Standalone expiry, shifts with an active magnet, the last-second reminder, shield equip and absorption, and top-speed expiry passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:49 SGT on Dec 15.

## Cycle 556 - keep the chain warning clear during lane shifts (f7a8404)
- What: the lane shuffle plays more quietly under the last-second chain warning. Ordinary lane shifts retain their level.
- Verdict: improved. tools/w26_c556_lane_shift_chain_warning.gd measured the overlapping shuffle at -34 dB instead of -28 dB and the warning unchanged at -26 dB. Lane, position, hearts and 0.985 seconds remaining matched. Isolated warning, active chain, magnet timing cues, top-speed chain warning and the shield-ahead mix passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:49 SGT on Dec 15.

## Cycle 557 - keep the chain timeout clear during lane shifts (89981c7)
- What: a lane shuffle plays more quietly under the chain timeout cue. Shifts while the chain is active keep their usual level.
- Verdict: improved. tools/w26_c557_lane_shift_chain_timeout.gd measured the shuffle at -34 dB instead of -28 dB while the timeout held at -18 dB. Lane, position, hearts and the expired timer matched. Isolated timeout, active chain, the chain warning, magnet expiry, and the top-speed and shield-ahead timeout mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 completed at 07:49 SGT on Dec 15.

## Cycle 558 - keep the protection-end cue clear during lane shifts (98e2d30)
- What: when post-hit protection ends, the lane shuffle plays beneath the release sound. Shifts during still-active protection do not change.
- Verdict: improved. tools/w26_c558_lane_shift_guard_release.gd measured the overlapping shuffle at -34 dB rather than -28 dB while release held at -28 dB. Lane, position, hearts and the zero protection timer matched. Isolated release, still-active protection, chain timeout, top-speed release and the shield-ahead release mix passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:49 SGT on Dec 15.

## Cycle 559 - keep the shadow warning clear during lane shifts (3d00985)
- What: in Chase, a playing lane shuffle gets quieter when the shadow enters warning range. Shifts outside warning range keep their sound.
- Verdict: improved. tools/w26_c559_lane_shift_shadow_warning.gd measured the overlapping shuffle at -34 dB rather than -28 dB, with the warning steady at -8 dB. Shadow gap, lane, position and hearts matched. Isolated warning, safe shift, protection-end and chain warning mixes, and immediate relief passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:49 SGT on Dec 15.

## Cycle 560 - keep the shadow relief cue clear during lane shifts (0425d18)
- What: a lane shuffle plays more quietly when a treat pushes the shadow back out of danger. A pickup outside the danger window leaves the shuffle unchanged.
- Verdict: improved. tools/w26_c560_lane_shift_shadow_relief.gd measured the overlapping shuffle at -34 dB instead of -28 dB, with the pickup and relief steady at -8 and -15 dB. Lane, treat count, shadow gap and the BREATHING ROOM message matched. Standalone relief, safe pickup, mute, the warning mix and immediate relief passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:49 SGT on Dec 15.

## Cycle 561 - keep magnet activation clear during lane shifts (9faa012)
- What: a lane shuffle plays more quietly when the third treat activates the magnet. Shifts that do not activate a magnet retain their usual level.
- Verdict: improved. tools/w26_c561_lane_shift_magnet_start.gd measured the shuffle at -34 dB instead of -28 dB and the magnet at the same -8 dB. Lane, treat count, chain reset and the three-second magnet duration matched. Separate cues, shadow relief, magnet expiry, and activation with the shield-ahead bell and top speed passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:49 SGT on Dec 15.

## Cycle 562 - keep the tenth-treat chime clear during lane shifts (1a12652)
- What: a lane shuffle plays more quietly when the tenth-treat progress chime triggers. An ordinary pickup does not change shuffle volume.
- Verdict: improved. tools/w26_c562_lane_shift_treat_goal.gd measured the shuffle dropping from -28 to -34 dB with pickup and milestone steady at -18 and -8 dB. Lane, ten treats and the progress flag matched. Separate cues, ordinary pickup, magnet activation, shield-ahead and top-speed milestone mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 07:49 SGT on Dec 15.

## Cycle 563 - keep the 250m progress chime clear during lane shifts (7f99bc6)
- What: a lane shuffle plays more quietly under the 250m progress chime. Shifts without the milestone keep their usual volume.
- Verdict: improved. tools/w26_c563_lane_shift_distance_goal.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the progress chime stayed at -8 dB. Lane and milestone state matched. Isolated shift and progress, tenth-treat, shield-ahead and top-speed mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 completed at 08:50 SGT on Dec 15.

## Cycle 564 - keep the 500m milestone clear during lane shifts (f7feb66)
- What: a lane shuffle plays more quietly under the 500m milestone chime. Shifts without the milestone stay unchanged.
- Verdict: improved. tools/w26_c564_lane_shift_big_mark.gd measured the shuffle at -34 dB instead of -28 dB while the chime stayed at -8 dB. Lane and distance marker matched. Standalone cues, 250m progress, and the shield-ahead and top-speed milestone mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:50 SGT on Dec 15.

## Cycle 565 - keep the personal-best score chime clear during lane shifts (d63598d)
- What: a lane shuffle plays more quietly when a new personal-best score chimes. Shifts without a record keep their usual level.
- Verdict: improved. tools/w26_c565_lane_shift_score_best.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the score chime stayed at -8 dB. Lane and best-score flag matched. Separate cues, the 500m milestone, shield-ahead and top-speed record mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:50 SGT on Dec 15.

## Cycle 566 - keep the distance-record chime clear during lane shifts (79a17d7)
- What: a lane shuffle plays more quietly when the runner crosses the personal distance record. Shifts without a record keep their usual level.
- Verdict: improved. tools/w26_c566_lane_shift_distance_record.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the distance-record chime stayed at -8 dB. Lane and tape state matched. Separate cues, score best, shield-ahead and top-speed record mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:50 SGT on Dec 15.

## Cycle 567 - keep the gold unlock chime clear during lane shifts (afd8491)
- What: a lane shuffle plays more quietly under the gold unlock chime. Shifts without the unlock keep their usual level.
- Verdict: improved. tools/w26_c567_lane_shift_gold.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the gold chime stayed at -8 dB. Lane and unlock state matched. Separate cues, distance-record, shield-ahead and top-speed gold mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:50 SGT on Dec 15.

## Cycle 568 - keep the top-speed cue clear during lane shifts (800cf1e)
- What: a lane shuffle plays more quietly if the runner reaches top speed at the same time. Shifts away from the cap keep their usual level.
- Verdict: improved. tools/w26_c568_lane_shift_top_speed.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the cap sound stayed at -8 dB. Lane and speed matched. Isolated shift, cap and ramp sounds, gold unlock and the shield-ahead and chain warning top-speed mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 08:50 SGT on Dec 15.

## Cycle 569 - keep speed ramps clear during lane shifts (78353de)
- What: a lane shuffle plays more quietly if it overlaps either early speed ramp. Lane shifts without a ramp keep their usual level.
- Verdict: improved. tools/w26_c569_lane_shift_speed_ramps.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the early and middle ramps stayed at -14 and -11 dB. Lanes and speed matched. Separate shifts and ramps, top speed, shield-ahead ramp mixes and all three speed caps passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 completed at 09:50 SGT on Dec 15.

## Cycle 570 - keep jump-clear feedback distinct from lane shuffles (355f134)
- What: a playing lane shuffle is lowered when a jump-clear sound confirms that the runner cleared a hazard. Isolated shifts stay unchanged.
- Verdict: improved. tools/w26_c570_lane_shift_ring_clear.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the ring clear held at -8 dB. Lane and the +20 jump bonus matched. Standalone cues, shield-ahead and top-speed ring-clear mixes and speed ramps passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:50 SGT on Dec 15.

## Cycle 571 - keep near-miss feedback distinct from lane shuffles (2912d8c)
- What: a playing lane shuffle gets quieter when the near-miss cue confirms a close dodge. Shifts without a close dodge keep their usual volume.
- Verdict: improved. tools/w26_c571_lane_shift_dodge.gd measured the shuffle at -34 dB instead of -28 dB, with the dodge cue held at -8 dB. Lane, 15 risk points and one close dodge matched. Isolated shift and near misses, ring clear, shield-ahead and top-speed dodge mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:50 SGT on Dec 15.

## Cycle 572 - keep the treat shower clear during lane shifts (703810b)
- What: a lane shuffle plays more quietly under the treat shower cue when three treats arrive at once. An ordinary pickup leaves the shuffle unchanged.
- Verdict: improved. tools/w26_c572_lane_shift_shower.gd measured the shuffle at -34 dB instead of -28 dB, with the shower steady at 1.40x and -8 dB. Lane, three treats and the TREAT SHOWER message matched. Standalone shower, ordinary pickup, tenth treat, magnet activation and shield-ahead shower passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:50 SGT on Dec 15.

## Cycle 573 - keep chain pickup cues clear during lane shifts (7e4009c)
- What: the shuffle plays more quietly when a treat leaves one more to collect or completes another chain during an active magnet. Ordinary pickups keep the normal shuffle.
- Verdict: improved. tools/w26_c573_lane_shift_chain_pickups.gd measured the shuffle at -34 dB instead of -28 dB. The two pickup cues stayed at 1.12x and 1.28x, both -8 dB. Lane, count, chain state and payoff matched. Isolated cues, ordinary pickup, treat shower, shield-ahead chain mixes and magnet activation passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:50 SGT on Dec 15.

## Cycle 574 - keep jump takeoff clear after a lane shift (2f0bd6e)
- What: when a grounded shift is followed by a jump, the already-playing foot shuffle drops underneath the takeoff. Moving sideways after takeoff still adds no ground sound.
- Verdict: improved. tools/w26_c574_lane_shuffle_into_jump.gd measured the shuffle at -34 dB instead of -28 dB, with the jump at the same -8 dB and identical target lane and launch velocity. A shift alone held at -28 dB. Reverse input order, directional and muted shifts, and the direct and buffered takeoff mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 09:50 SGT on Dec 15.

## Cycle 575 - keep slide entry clear after a lane shift (9f41c11)
- What: when a grounded shift is followed by a slide, lower the already-playing foot shuffle so the slide entry takes priority. A shift alone still plays at its usual level.
- Verdict: improved. tools/w26_c575_lane_shuffle_into_slide.gd measured the shuffle at -34 dB instead of -28 dB while the slide entry held at -12 dB. Target lane and 0.65-second slide timing matched. Slide-first input, renewed slides, isolated shifts, jump takeoff, shield-ahead slide release and the slide-entry pitch passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 completed at 10:51 SGT on Dec 15.

## Cycle 576 - keep landing feedback clear during lane shifts (82418db)
- What: if the foot shuffle is still playing when the runner lands, lower it under the landing sound. Landing and shifting separately keep their usual sound.
- Verdict: improved. tools/w26_c576_lane_shift_landing.gd measured the overlapping shuffle at -34 dB instead of -28 dB while the landing stayed at -21 dB. Lane, grounded height, velocity and hearts matched. Solo cues, shield-ahead and top-speed landings, and buffered takeoff passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:51 SGT on Dec 15.

## Cycle 577 - keep protection-end audio clear over spare shield pickups (1701dae)
- What: collecting a spare shield as post-hit protection expires now plays its pickup under the protection-end cue. The shield is still held and the spare pickup is still consumed.
- Verdict: improved. tools/w26_c577_spare_shield_guard_release.gd measured the spare at -34 dB instead of -20 dB when release played at -28 dB. Shield state, token consumption and the zero guard timer matched. Solo release, spare while still guarded, fresh equip, the shadow warning mix and lane shift release passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:51 SGT on Dec 15.

## Cycle 578 - keep the magnet reminder clear over spare shield pickups (cfac347)
- What: a spare shield pickup plays beneath the last-second magnet reminder when they coincide. The existing shield stays equipped and the spare is still consumed.
- Verdict: improved. tools/w26_c578_spare_shield_magnet_reminder.gd measured the spare at -32 dB instead of -20 dB while the reminder held at -25 dB. Shield state, token consumption and 0.98 seconds remaining matched. Standalone reminder and spare with time remaining, fresh equip, guard release, chain timeout and top-speed shield mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:51 SGT on Dec 15.

## Cycle 579 - keep magnet expiry clear over spare shield pickups (649949c)
- What: a spare shield pickup plays more quietly if the magnet expires on the same frame. A spare picked up with time still on the magnet keeps its sound.
- Verdict: improved. tools/w26_c579_spare_shield_magnet_expiry.gd measured the spare at -28 dB instead of -20 dB and expiry steady at -8 dB. The timer reached zero, the original shield stayed equipped and the spare was consumed in both cases. Separate cues, the magnet reminder, guard release, fresh equip and shadow warning mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:51 SGT on Dec 15.

## Cycle 580 - keep the chain timeout clear over spare shield pickups (7c25640)
- What: a spare shield pickup plays beneath the chain timeout when both occur together. A pickup while the chain is still active does not change.
- Verdict: improved. tools/w26_c580_spare_shield_chain_timeout.gd measured the spare at -28 dB instead of -20 dB, with timeout steady at -18 dB. Chain reset, timer, shield state and pickup consumption matched. Standalone timeout, active chain, fresh equip, guard release, magnet timing and top-speed timeout passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 10:51 SGT on Dec 15.

## Cycle 581 - keep the last-second chain warning clear over spare shields (e93d551)
- What: the spare shield pickup sound drops underneath the last-second chain warning when both occur together. The existing shield and chain stay active.
- Verdict: improved. tools/w26_c581_spare_shield_chain_warning.gd measured the spare at -32 dB instead of -20 dB while the warning held at -26 dB. The 2x chain, 0.98 seconds remaining, shield state and token consumption matched. Separate cues, shield equip, chain timeout, magnet timing and top-speed warning passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 completed at 11:51 SGT on Dec 15.

## Cycle 582 - keep the shadow warning clear over spare shield pickups (4999be2)
- What: the Chase shadow warning takes priority over the spare-shield sound. A fresh shield still uses its existing mix, and a spare outside warning range plays at its usual level.
- Verdict: improved. tools/w26_c582_spare_shield_shadow_warning.gd measured the spare at -28 dB instead of -20 dB while the shadow warning held at -8 dB. Shadow gap, warning state, shield state and token consumption matched. Separate cues, fresh equip, chain warning, guard release and the lane shuffle warning mix passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:51 SGT on Dec 15.

## Cycle 583 - keep magnet activation clear over spare shield pickups (cb4e14d)
- What: a spare shield plays more quietly if the same frame also activates the magnet. Fresh equip and standalone spare pickups keep their existing levels.
- Verdict: improved. tools/w26_c583_spare_shield_magnet_start.gd measured the spare at -28 dB instead of -20 dB while activation stayed at -8 dB. The held shield, consumed tokens, treat count, chain reset and three-second magnet duration matched. Separate cues, shadow and chain warnings, magnet expiry, shield-ahead activation and fresh equip passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:51 SGT on Dec 15.

## Cycle 584 - keep the tenth-treat chime clear over spare shield pickups (8e7e90a)
- What: a spare shield pickup plays more quietly under the tenth-treat progress chime. A spare collected on its own keeps its usual sound.
- Verdict: improved. tools/w26_c584_spare_shield_treat_goal.gd measured the spare at -28 dB instead of -20 dB with the treat at -18 dB and progress at -8 dB. Shield, token consumption, treat count and progress state matched. Standalone cues, magnet activation, shield-ahead and top-speed treat milestones, and fresh equip passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:51 SGT on Dec 15.

## Cycle 585 - keep the 250m progress chime clear over spare shields (ea7fd90)
- What: a spare shield pickup plays more quietly under the 250m progress chime. Fresh equips and standalone spares keep their existing mix.
- Verdict: improved. tools/w26_c585_spare_shield_distance_goal.gd measured the spare moving from -20 dB to -28 dB while progress held at -8 dB. Shield state, token consumption and the 250m goal flag matched. Updated the c428 probe's spare expectation for the new behavior without changing its fresh-equip assertion. Separate cues, tenth treat, shield-ahead and top-speed progress passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:51 SGT on Dec 15.

## Cycle 586 - keep the 500m milestone clear over spare shields (cef1464)
- What: a spare shield pickup plays below the 500m milestone. Fresh equips and standalone spares keep their existing mix.
- Verdict: improved. tools/w26_c586_spare_shield_big_mark.gd measured the spare at -28 dB instead of -20 dB, with the 500m chime steady at -8 dB. The distance marker, held shield and token consumption matched. Updated only the spare expectation in the c444 probe. Separate cues, fresh equip, 250m progress, shield-ahead and top-speed milestone mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 11:51 SGT on Dec 15.

## Cycle 587 - keep the best-score chime clear over spare shields (43a215d)
- What: a spare shield pickup plays below the personal-best score chime. A fresh shield keeps its existing priority, including on the shared 500m frame.
- Verdict: improved. tools/w26_c587_spare_shield_score_best.gd measured the spare at -28 dB instead of -20 dB while the shared record chime stayed at -8 dB. Best-score and distance flags, shield state and token consumption matched. Updated only the spare expectation in the c459 probe. Standalone milestone, fresh equip, 500m without a record, shield-ahead and top-speed record mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: full native regression 106/106 completed at 12:52 SGT on Dec 15.

## Cycle 588 - keep the distance-record chime clear over spare shields (c9f5617)
- What: a spare shield pickup plays below the personal distance record chime. Fresh equip and spares without a record keep their usual mix.
- Verdict: improved. tools/w26_c588_spare_shield_distance_record.gd measured the spare at -28 dB instead of -20 dB while the record held at -8 dB. Tape crossing, distance marker, held shield and token consumption matched. Updated only the spare-level assertion in the c474 probe. Separate cues, fresh equip, best score, shield-ahead and top-speed record mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:52 SGT on Dec 15.

## Cycle 589 - keep the gold unlock chime clear over spare shields (199837a)
- What: a spare shield pickup plays beneath the gold unlock chime. Standalone spares and fresh equips keep their usual mix.
- Verdict: improved. tools/w26_c589_spare_shield_gold.gd measured the spare at -28 dB instead of -20 dB while gold stayed at -8 dB. Unlock and shield state and token consumption matched. Updated only the spare expectation in the c489 probe. Separate cues, new equip, distance record, shield-ahead and top-speed gold mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:52 SGT on Dec 15.

## Cycle 590 - keep the top-speed cue clear over spare shields (6888528)
- What: a spare shield pickup plays beneath the top-speed whoosh. A fresh shield equip keeps priority, and a spare away from the cap keeps its usual level.
- Verdict: improved. tools/w26_c590_spare_shield_top_speed.gd measured the spare at -28 dB instead of -20 dB with top speed steady at -8 dB. Speed and protection matched. Updated only the spare assertion in the c515 probe. Standalone cues, fresh equip, lane shifts, gold, shield-ahead and chain warning mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:52 SGT on Dec 15.

## Cycle 591 - keep speed ramps clear over spare shields (f0705cc)
- What: a spare shield plays more quietly when either early speed ramp sounds. Fresh equip and spare pickups without a ramp keep their existing levels.
- Verdict: improved. tools/w26_c591_spare_shield_speed_ramps.gd measured the spare at -28 dB instead of -20 dB while the two ramp cues stayed at -14 and -11 dB. Speed and shield state matched. Standalone pickup, fresh equip, top-speed and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:52 SGT on Dec 15.

## Cycle 592 - keep milestone chimes clear over speed ramps (f6cea93)
- What: the early and middle speed-ramp whooshes play more quietly when a milestone chime (500m mark, best score, distance record, gold unlock or distance goal) sounds on the same frame. Ramps without a chime keep their existing levels.
- Verdict: improved. tools/w26_c592_ramp_big_mark.gd measured the ramp at -20 dB instead of -14 and -11 dB while the 500m chime held at -8 dB. Speed and distance markers matched. Solo ramp, chime-only, spare-shield ramp, top-speed and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 12:52 SGT on Dec 15.

Full native regression: 106/106 at 13:44 SGT on Dec 15 (post-cycle 592).

## Cycle 593 - keep the shield-save cue clear over speed ramps (1082837)
- What: the early and middle speed-ramp whooshes play more quietly on a frame where a hit is absorbed by a shield. Ramps without an impact keep their existing levels.
- Verdict: improved. tools/w26_c593_ramp_impact.gd measured the ramp at -20 dB instead of -14 and -11 dB while the shield-save cue held at -8 dB. Speed, shield spend and hearts matched. Ramp-chime, spare-shield ramp, lane-shift ramp and shield-impact mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:44 SGT on Dec 15.

## Cycle 594 - keep fresh shield equips clear over speed ramps (385accf)
- What: the early and middle speed-ramp whooshes play more quietly on the frame a fresh shield equips. Spare shields, impacts and ramps without an equip keep their existing mix.
- Verdict: improved. tools/w26_c594_ramp_fresh_equip.gd measured the ramp at -17 dB instead of -14 and -11 dB while the equip tone held at -8 dB. Speed and shield state matched. Updated only the fresh-equip expectation in the c591 probe. Spare-shield, impact, chime, top-speed and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:44 SGT on Dec 15.

## Cycle 595 - keep the chain-loss note clear over speed ramps (46f5b38)
- What: the early and middle speed-ramp whooshes play more quietly when a 2/3 chain expires on the same frame. Ramps without a chain loss keep their existing levels.
- Verdict: improved. tools/w26_c595_ramp_chain_loss.gd measured the ramp at -24 dB instead of -14 and -11 dB while the chain-loss note held at -18 dB. Speed, chain reset and feedback text matched. Fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:44 SGT on Dec 15.

## Cycle 596 - keep the magnet warning clear over speed ramps (ba8cad6)
- What: the early and middle speed-ramp whooshes play more quietly while the magnet-expiry warning sounds. Ramps without the warning keep their existing levels.
- Verdict: improved. tools/w26_c596_ramp_magnet.gd measured the ramp at -30 dB instead of -14 and -11 dB while the warning held at -25 dB. Speed and magnet timing matched. The same probe documents the c595 magnet-expiry branch holding the ramp at -17 dB under the -8 dB fade note. Chain-loss, fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:44 SGT on Dec 15.

## Cycle 597 - keep the chain warning clear over speed ramps (0adbb5a)
- What: the early and middle speed-ramp whooshes play more quietly while the 2/3 chain warning sounds. Ramps without the warning keep their existing levels.
- Verdict: improved. tools/w26_c597_ramp_chain_warning.gd measured the ramp at -30 dB instead of -14 and -11 dB while the warning held at -26 dB. Speed, chain and its window matched. Magnet, chain-loss, fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:44 SGT on Dec 15.

## Cycle 598 - keep the guard-end note clear over speed ramps (bf21b1d)
- What: the early and middle speed-ramp whooshes play more quietly on the frame the post-hit guard window ends. Ramps without a guard end keep their existing levels.
- Verdict: improved. tools/w26_c598_ramp_guard_end.gd measured the ramp at -32 dB instead of -14 and -11 dB while the guard-end note held at -28 dB. Speed and guard state matched. Chain-warning, magnet, chain-loss, fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 13:44 SGT on Dec 15.

Full native regression: 106/106 at 14:54 SGT on Dec 15 (post-cycle 598).

## Cycle 599 - keep the magnet-start cue clear over speed ramps (ca86c59)
- What: the early and middle speed-ramp whooshes play more quietly on the frame a chain payoff starts the magnet. Ramps without a magnet start keep their existing levels.
- Verdict: improved. tools/w26_c599_ramp_magnet_start.gd measured the ramp at -18 dB instead of -14 and -11 dB while the magnet cue held at -8 dB. Speed, chain reset and magnet timing matched. Guard-end, chain-warning, magnet, chain-loss, fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:54 SGT on Dec 15.

## Cycle 600 - keep hazard-clear cues clear over speed ramps (405076e)
- What: the early and middle speed-ramp whooshes play more quietly on a frame where a jump, limbo or ring clear (or a near-miss dodge) chimes. Ramps without a clear keep their existing levels.
- Verdict: improved. tools/w26_c600_ramp_clear.gd measured the ramp at -17 dB instead of -14 and -11 dB while the clear chime held at -8 dB. Speed and clear feedback matched. An earlier treat-goal chain-warning candidate was reverted uncommitted: chime notes are per-frame locals, so that scenario is unreachable in the current mix architecture. Magnet-start, guard-end, chain-warning, magnet, chain-loss, fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:54 SGT on Dec 15.

## Cycle 601 - keep the chain-loss message over the FASTER! callout (210b674)
- What: when a 2/3 chain expires on the same frame as a speed ramp, the text slot keeps "SO CLOSE! CHAIN LOST" instead of being overwritten by "FASTER!". The ramp pop, whoosh and solo-ramp text are unchanged.
- Verdict: improved. tools/w26_c601_ramp_text_chain_loss.gd measured the text slot holding the chain-loss message while the ramp whoosh stayed ducked at -24 dB and the chain-loss note at -18 dB. Updated only the two text expectations in the c595 probe. Clear, magnet-start, magnet, fresh-equip, chime and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:54 SGT on Dec 15.

## Cycle 602 - keep the magnet-faded message over the FASTER! callout (3c46a36)
- What: when the magnet window closes on the same frame as a speed ramp, the text slot keeps "MAGNET FADED" instead of being overwritten by "FASTER!". The ramp pop, whoosh and solo-ramp text are unchanged.
- Verdict: improved. tools/w26_c602_ramp_text_magnet_faded.gd measured the text slot holding the magnet message while the ramp whoosh stayed ducked at -17 dB and the fade note at -8 dB. Updated only the expired-scenario text expectation in the c596 probe. Chain-loss, magnet, lane-shift and ramp text mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:54 SGT on Dec 15.

## Cycle 603 - keep window messages over the TOP SPEED! callout (00cf467)
- What: in easy and hard, a chain or magnet window closing on the top-speed frame keeps the text slot ("SO CLOSE! CHAIN LOST" / "MAGNET FADED") instead of being overwritten by "TOP SPEED!". The pop, whoosh mix and solo text are unchanged.
- Verdict: improved. tools/w26_c603_top_speed_text_chain_loss.gd measured the text slot holding both window messages while the top-speed whoosh stayed ducked at -24 and -17 dB. Ramp text, magnet fade, chain loss, spare-shield top-speed and ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:54 SGT on Dec 15.

## Cycle 604 - announce big distance marks in the text channel (01c4f23)
- What: crossing a 500m mark now names itself in the feedback text slot ("500m!"), matching its chime. Reduced-motion players, who get no pop, now read the milestone too. Small 100m marks stay quiet in text, as before.
- Verdict: improved. tools/w26_c604_big_mark_text.gd measured the text slot empty before and holding "500m!" after, with the chime steady at -8 dB in both full and reduced motion. Small marks kept an empty slot. Spare-shield, ramp and window-message mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 14:54 SGT on Dec 15.

Full native regression: 106/106 at 15:54 SGT on Dec 15 (post-cycle 604).

## Cycle 605 - keep the jump cue clear over speed ramps (cf58cad)
- What: the early and middle speed-ramp whooshes play more quietly on a jump-takeoff frame. Ramps without a jump keep their existing levels.
- Verdict: improved. tools/w26_c605_ramp_jump.gd measured the ramp at -17 dB instead of -14 and -11 dB while the jump cue held at -8 dB. Speed and jump height matched. Clear, magnet-start, guard-end, chain-warning, magnet, chain-loss, fresh-equip, impact, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:54 SGT on Dec 15.

## Cycle 606 - let speed ramps own the frame over the landing cue (fd0510f)
- What: the quiet landing cue stays silent on a speed-ramp frame, matching what top-speed frames already did. Landings away from ramps keep their cue.
- Verdict: improved. tools/w26_c606_ramp_landing.gd measured only the ramp whoosh at -14 and -11 dB on ramp frames instead of the landing cue playing at -23 dB beneath it; landings without a ramp kept the -23 dB cue. Speed and height matched. Jump, clear, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:54 SGT on Dec 15.

## Cycle 607 - let speed ramps own the frame over the jump-crest cue (5b4e3b9)
- What: the quiet jump-crest spark cue stays silent on a speed-ramp frame, matching what top-speed frames already did. Crests away from ramps keep their cue.
- Verdict: improved. tools/w26_c607_ramp_jump_crest.gd played out a full jump: on the crest frame crossing the early ramp only the -14 dB whoosh sounds instead of the -30 dB crest cue beneath it, while a ramp-free crest kept the cue. Speed and height matched. Landing, jump, clear and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:54 SGT on Dec 15.

## Cycle 608 - restore the rising ramp build in hard mode (5e92678)
- What: in hard mode the 32 speed ramp (not the cap there) played the first ramp's quiet low whoosh, so the build toward top speed sagged before the final cue. It now sits between the 26 ramp and the cap at -11 dB and 1.28 pitch. Easy and normal ramps are unchanged.
- Verdict: improved. tools/w26_c608_hard_ramp_build.gd measured the four hard speed cues rising (-14/1.00, -11/1.13, -11/1.28, -8/1.28) instead of the third falling back to -14/1.00. Normal-mode ramp, lane-shift, spare-shield and top-speed text mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:54 SGT on Dec 15.

## Cycle 609 - clear the 1 MORE! callout when the chain expires (38e16b4)
- What: a lingering "1 MORE!" pop is removed when the 2/3 chain expires, the same cleanup the +25 payoff already did. The "SO CLOSE!" pop and chain-loss text are unchanged.
- Verdict: improved. tools/w26_c609_chain_loss_pop.gd measured the pop list going from ["GO!", "+50", "1 MORE!", "SO CLOSE!"] to ["GO!", "+50", "SO CLOSE!"] on the loss frame, with the chain reset and feedback text matched. Chain-loss, chain-warning, ramp-text and chain-audio mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:54 SGT on Dec 15.

## Cycle 610 - keep treat pickups clear over speed ramps (94ef8b3)
- What: the early and middle speed-ramp whooshes play more quietly on a frame with a treat pickup, the same yield the ramps already give clears, dodges and jumps. Ramps without a pickup keep their existing levels.
- Verdict: improved. tools/w26_c610_ramp_treat.gd measured the ramp at -17 dB instead of -14 and -11 dB while the pickup coin held at -8 dB. Speed and collection matched. Jump, clear, chime, spare-shield and lane-shift ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 15:54 SGT on Dec 15.

Full native regression: 106/106 at 16:55 SGT on Dec 15 (post-cycle 610).

## Cycle 611 - keep the jump cue clear over the top-speed whoosh (d651e07)
- What: the top-speed whoosh plays more quietly on a jump-takeoff frame, matching how it already yields to pickups and the magnet. A top-speed frame without a jump keeps its full whoosh.
- Verdict: improved. tools/w26_c611_top_speed_jump.gd measured the whoosh at -17 dB instead of sharing -8 dB with the jump cue in easy mode. Speed and jump height matched. Ramp jump, spare-shield top-speed, top-speed text and ramp mixes passed. Some standalone runs emitted cleanup warnings.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:55 SGT on Dec 15.

## Cycle 612 - keep chain pickup cues clear at top speed (68849ff)
- What: the top-speed whoosh yields to the distinct chain pickup cue. Ordinary treats still yield to the top-speed whoosh. More urgent feedback keeps its existing priority.
- Verdict: improved. tools/w26_c612_top_speed_chain_pickup.gd measured the 1.12x chain note rising from -18 to -8 dB while the top-speed whoosh dropped from -8 to -17 dB on the same frame. Speed, collection and chain state matched. Solo and ordinary pickups, jump overlap, window messages and tenth-treat mixes passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:55 SGT on Dec 15.

## Cycle 613 - keep airborne treat cues clear at top speed (6330d51)
- What: the top-speed whoosh yields to the higher-pitched airborne treat sound, matching the priority a sky treat already has over the shield-ahead bell. Ordinary ground pickups still yield to the top-speed whoosh.
- Verdict: improved. tools/w26_c613_top_speed_sky_treat.gd measured the 1.16x sky-treat cue at -8 dB instead of -18 dB, with the top-speed whoosh dropping from -8 to -17 dB on the overlap frame. Speed, pickup count, chain and height matched. Ground pickups, chain pickups, jumps and standalone sky-treat pitches passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:55 SGT on Dec 15.

## Cycle 614 - keep the treat shower cue clear at top speed (f6d1067)
- What: a magnet treat shower keeps its bright pickup sound when three or more treats arrive on the same frame as top speed. Ordinary ground pickups still yield to the top-speed whoosh.
- Verdict: improved. tools/w26_c614_top_speed_treat_shower.gd measured the 1.40x shower note at -8 dB instead of -18 dB, with the cap whoosh dropping from -8 to -17 dB. Speed, pickup count and feedback matched. Standalone showers and ground, sky and chain pickup mixes passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:55 SGT on Dec 15.

## Cycle 615 - give the treat goal the same ramp priority as other milestones (b7045a6)
- What: when the tenth treat chimes during a speed ramp, the whoosh uses the quieter milestone mix already used for other goals. The ordinary pickup mix is unchanged.
- Verdict: improved. tools/w26_c615_ramp_treat_goal.gd measured the early and middle whooshes at -20 dB instead of -17 dB on the goal frame, with the progress chime at -8 dB and the pickup note at -18 dB. Speed and pickup count matched. Standalone goals, ordinary treats, 500m marks and top-speed mixes passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 16:55 SGT on Dec 15.

## Cycle 616 - keep the new-best message when a speed milestone overlaps (4463780)
- What: a new personal score record keeps its status-line message when the speed milestone lands on the same frame, so reduced-motion players still see the record. Speed cues and their audio mix are unchanged.
- Verdict: improved. tools/w26_c616_cap_record_hud.gd read the actual status label in reduced motion: both the normal and hard cap overlap now show "NEW BEST!" instead of the speed callout. Score-record and speed state, audio levels, solo cap, solo record, and window-message checks passed. Updated the c503 probe's two superseded feedback assertions only.
- Validation: full native regression 106/106 at 17:54 SGT on Dec 15.

## Cycle 617 - keep the 250m goal message when speed ramps overlap (8b48734)
- What: the 250m gold-goal leg still tells the player how many treats are left when a speed milestone lands on the same frame. This works with sound off.
- Verdict: improved. tools/w26_c617_distance_goal_hud.gd read the status label in reduced motion: normal and hard cap overlaps now keep the 250m goal message, including a muted normal cap. Standalone speed and distance messages, score-record and window precedence, and cue levels matched. Updated only the two intended text assertions in c507.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:54 SGT on Dec 15.

## Cycle 618 - keep big distance marks visible over speed milestone text (cce791e)
- What: a big distance mark keeps its status-line callout when a speed milestone fires on the same frame. The change also applies with sound off.
- Verdict: improved. tools/w26_c618_big_mark_hud.gd read the status label in reduced motion: the 500m callout survives both normal and hard cap overlaps, including a muted normal cap. Solo calls, cue levels, score record, 250m goal and ramp mixes passed. The c506 probe now expects the current big-mark text, including the standalone mark from c604.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:54 SGT on Dec 15.

## Cycle 619 - show shield readiness over the speed callout on equip (c06ee1f)
- What: newly equipped protection clears an active speed callout so the existing "SHIELD READY" status appears right away. Spare shields and other active messages keep their existing behavior.
- Verdict: improved. tools/w26_c619_ramp_shield_hud.gd read the actual status label with reduced motion and sound off: early and middle ramp equip now show "SHIELD READY" instead of "FASTER!" with identical speed and shield ownership. Solo ramps, spares, shield saves, distance messages and shield cue levels passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:54 SGT on Dec 15.

## Cycle 620 - show the new magnet timer over the speed callout (5dfdfc7)
- What: starting an unshielded magnet clears an active speed callout so the existing countdown is visible from the start. Shield status and other active messages keep their existing behavior.
- Verdict: improved. tools/w26_c620_ramp_magnet_hud.gd read the actual status label with reduced motion and sound off: the early and middle ramp overlaps now show "MAGNET 3.0s" instead of "FASTER!". Speed and magnet duration matched. Solo starts, normal ramps, shield status, magnet fade and the treat-goal mix passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:54 SGT on Dec 15.

## Cycle 621 - show the one-treat-left timer over the speed callout (3b364cd)
- What: getting to two of three treats clears an active speed callout so the existing chain countdown is visible for the whole window. Active power-ups and other messages keep their existing priority.
- Verdict: improved. tools/w26_c621_ramp_chain_hud.gd read the actual status label with reduced motion and sound off: early and middle ramp overlaps show "CHAIN 2 / 3 - 4.0s" instead of "FASTER!". Speed and chain timing matched. Solo chain, magnet and shield labels, the top-speed chain mix and chain loss passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 17:54 SGT on Dec 15.

## Cycle 622 - keep the 250m goal treat count current (eba36ba)
- What: the 250m goal message updates as treats arrive while it is visible, without extending its display time. It disappears when the tenth treat lands instead of showing a stale count before the gold celebration.
- Verdict: improved. tools/w26_c622_distance_goal_live_remainder.gd reproduced the stale count with sound off and reduced motion on. The HUD now shows three treats remaining after collecting the seventh on the same frame or a later frame, and drops the reminder at ten. Goal flags, pickup totals and related goal audio checks passed.
- Validation: full native regression 106/106 at 18:54 SGT on Dec 15.

## Cycle 623 - keep the tenth-treat goal distance current (903aee0)
- What: the tenth-treat message counts down the meters left to 250 while it is visible. It clears at 250m instead of showing an outdated distance alongside the gold unlock.
- Verdict: improved. tools/w26_c623_treat_goal_live_distance.gd reproduced a stale 6m message at and after the finish. With reduced motion and sound off, it now reads 6m then 4m, and clears once gold unlocks. The display timer still counts down. Related goal and ramp probes passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:54 SGT on Dec 15.

## Cycle 624 - clear the fade notice when the magnet restarts (3138314)
- What: a restarted magnet clears a lingering "MAGNET FADED" message. If no shield is held, the new magnet countdown shows right away; otherwise the shield status stays in its usual place.
- Verdict: improved. tools/w26_c624_magnet_restart_hud.gd reproduced the stale fade text when a magnet restarted on the same frame or the next. Both now show "MAGNET 3.0s" without a shield, and a shielded restart shows "SHIELD READY". Ordinary fades and cue order are unchanged. Reduced-motion and speed-ramp magnet probes passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:54 SGT on Dec 15.

## Cycle 625 - let a rebuilt chain replace the old loss message (c6c426a)
- What: getting back to two treats after a lost chain shows the new countdown instead of hanging on to the old loss notice. One new treat alone does not dismiss the notice.
- Verdict: improved. tools/w26_c625_chain_rebuild_hud.gd read the HUD with reduced motion and sound off: the second pickup now shows "CHAIN 2 / 3 - 4.0s" instead of "SO CLOSE! CHAIN LOST". The normal loss message and chain totals matched. Fixed the older c609 probe to evaluate its unchanged assertions before freeing the scene; the corrected probe exits successfully. Chain audio and speed overlaps passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:54 SGT on Dec 15.

## Cycle 626 - keep the impact cue clear when a shield is replaced (133ca47)
- What: picking up a replacement shield on an impact frame plays the equip cue underneath the impact, rather than at the same level. Equips without impacts are unchanged.
- Verdict: improved. tools/w26_c626_shield_replace_mix.gd measured the replacement cue at -17 dB instead of -8 dB with the shield-save sound steady at -8 dB. The player kept the replacement shield and all three hearts. Standalone equip and save, pickup spent in the same frame, ramp and HUD checks passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:54 SGT on Dec 15.

## Cycle 627 - keep jump takeoff clear over ordinary treat pickups (881cac7)
- What: an ordinary treat pickup plays below the jump sound when both happen on takeoff. Especially distinct chain, airborne and shower pickups keep their existing mix.
- Verdict: improved. tools/w26_c627_jump_treat_mix.gd measured the pickup at -17 dB instead of -8 dB with the jump at -8 dB. Jump height and pickup count matched. Standalone cues, speed overlaps and special pickup checks passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 18:54 SGT on Dec 15.

## Cycle 628 - let the near-miss cue lead when a jump lands (c3a9a9f)
- What: the quiet landing cue stays silent when a near miss earns its chime on the same frame. Landing and dodge cues still play normally on their own.
- Verdict: improved. tools/w26_c628_dodge_landing_mix.gd measured only the -8 dB dodge chime on the overlap frame instead of layering the -23 dB landing cue under it. Risk bonus, height and hearts matched. Ramp landing and jump-takeoff pickup mixes passed.
- Validation: full native regression 106/106 at 20:05 SGT on Dec 15.

## Cycle 629 - keep slide-release audio out of the near-miss cue (b472efc)
- What: when a slide ends as a close dodge pays out, the dodge chime plays without the quiet slide-release whoosh. Standalone slide releases and dodge cues still sound as before.
- Verdict: improved. tools/w26_c629_dodge_slide_mix.gd measured the -8 dB near-miss chime alone in Chase instead of also playing the -30 dB whoosh. Risk bonus, slide timer and hearts matched. Landing and gold-unlock overlaps passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:05 SGT on Dec 15.

## Cycle 630 - keep jump takeoff clear when a shield equips (85d7b50)
- What: a shield equipped on takeoff keeps its pickup cue below the jump sound. Shield equips without takeoff keep their existing mix.
- Verdict: improved. tools/w26_c630_jump_shield_mix.gd measured the equip at -17 dB rather than sharing -8 dB with the jump cue. Jump height and shield ownership matched. Standalone cues, shield replacement and ordinary pickup overlaps passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:05 SGT on Dec 15.

## Cycle 631 - keep jump takeoff audible over the near-miss chime (cc264aa)
- What: when a near miss pays out on a jump-takeoff frame, its chime plays below the jump cue. Ordinary near misses keep the existing volume.
- Verdict: improved. tools/w26_c631_dodge_takeoff_mix.gd measured the chime moving from -8 to -17 dB while takeoff stayed at -8 dB. Height, risk bonus and hearts matched. Standalone cues, landing and slide overlaps, top speed and shield equip passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:05 SGT on Dec 15.

## Cycle 632 - show shield readiness after a later replacement (43fa798)
- What: a replacement shield collected after a save shows the current shield status right away. If the save and replacement happen on the same frame, the HUD still confirms the impact was blocked.
- Verdict: improved. tools/w26_c632_shield_replacement_hud.gd read "SHIELD READY" instead of the old "SHIELD SAVED YOU" message on the later pickup, with sound off and reduced motion on. Hearts, shield ownership, same-frame feedback and standalone cues matched.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 20:05 SGT on Dec 15.

## Cycle 633 - clear the relief message when the shadow closes in again (39b7700)
- What: the Chase HUD drops "BREATHING ROOM" when the shadow gets too close again, so the relief text no longer contradicts the warning. If the gap stays open, the relief message retains its usual display time.
- Verdict: improved. tools/w26_c633_shadow_relief_hud.gd reproduced both messages at once with sound off and reduced motion on. The warning remained and the stale relief message cleared on the re-entry frame. The safe gap, pickup count and shield-warning audio checks passed.
- Validation: full native regression 106/106 at 21:06 SGT on Dec 15.

## Cycle 634 - keep a shield save audible over the shadow warning (86fb41a)
- What: when the shadow warning coincides with an impact, it plays beneath the impact without dropping the warning. Standalone warnings keep their usual level.
- Verdict: improved. tools/w26_c634_shadow_impact_mix.gd measured the Chase warning dropping from -8 to -17 dB on a shield-save frame, with the save cue still at -8 dB. Hearts and the danger text matched. Standalone cues, shield equip, lane shift and the relief HUD passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:06 SGT on Dec 15.

## Cycle 635 - play the shadow relief chime only if the gap stays open (60d027a)
- What: the relief chime waits until contacts for the frame are settled. A collision that puts the shadow back in danger range cancels the misleading chime.
- Verdict: improved. tools/w26_c635_shadow_relief_impact_mix.gd measured a treat and a hit on the same frame: the -15 dB relief chime no longer plays when the HUD still warns of danger. Hearts, pickup and impact audio matched. Safe relief, warning and lane-mix checks passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:06 SGT on Dec 15.

## Cycle 636 - warn on the frame a hit brings the shadow too close (5cce3f1)
- What: the shadow warning uses the gap after collisions. When a hit brings the shadow into warning range, its quieter cue sounds with the impact rather than waiting for the following frame.
- Verdict: improved. tools/w26_c636_impact_shadow_warning.gd measured the -17 dB warning on the impact frame with no repeat on the next frame. Hearts and the danger HUD matched. Standalone danger, safe impacts, sustained danger, relief and shield mixes passed. Updated the c635 safe-gap impact comparison to reflect the warning; its interrupted relief still has no relief chime.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:06 SGT on Dec 15.

## Cycle 637 - keep the magnet countdown above zero until it fades (2048ef5)
- What: the magnet HUD shows 0.1s for the last fraction of a second instead of reading 0.0s while the magnet is still active. The real duration and fade are unchanged.
- Verdict: improved. tools/w26_c637_magnet_last_tenth_hud.gd read the actual HUD at 0.04s remaining: it now shows 0.1s and then "MAGNET FADED" when the timer hits zero. Ordinary rounding, restart and ramp overlaps passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:06 SGT on Dec 15.

## Cycle 638 - keep the chain countdown above zero while it is active (3a03731)
- What: the chain HUD no longer reads 0.0s before the chain actually expires. Its last displayed tenth now matches how the magnet countdown works.
- Verdict: improved. tools/w26_c638_chain_last_tenth_hud.gd read the status at 0.04s remaining: it shows 0.1s and then the existing loss message at expiry. Ordinary rounding, underlying duration, chain rebuild and ramp overlap checks passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 21:06 SGT on Dec 15.

## Cycle 639 - keep the shadow distance display consistent with its warning (4bc8d73)
- What: the live shadow HUD no longer rounds an unsafe gap up to the 6.0m safe threshold while showing "TOO CLOSE!". The actual gap and warning threshold are unchanged.
- Verdict: improved. tools/w26_c639_shadow_threshold_hud.gd reads 6.0m without a warning at an actual 6.01m, and 5.9m with the warning at 5.99m. The 5.12m control still reads 5.1m. Impact and relief probes passed.
- Validation: full native regression 106/106 at 22:05 SGT on Dec 15.

## Cycle 640 - match shadow distance rounding on the pause card (8d94035)
- What: pausing a chase no longer makes the shadow gap appear to increase to 6.0m while the danger warning is active. The live HUD and pause summary now share the same display rule.
- Verdict: improved. tools/w26_c640_shadow_threshold_pause.gd measured 5.99m displaying as 5.9m both before and after pausing, rather than switching from 5.9m to 6.0m on the pause card. The 6.01m and 5.12m controls, real gap and impact warning passed.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT on Dec 15.

## Cycle 641 - keep the displayed shadow gap above the catch threshold until reached (b019279)
- What: the shadow readout no longer shows the 2.5m catch threshold while the player still has a fraction of a meter left before it. The actual gap and catch point stay the same.
- Verdict: improved. tools/w26_c641_shadow_catch_hud.gd measured an unchanged 2.51m gap displaying 2.6m with the danger warning instead of rounding down to 2.5m. The warning cutoff and intermediate rounding controls passed, as did pause and impact probes. An attempted bolt-HUD change was dropped because the ordinary bolt stays in flight until the shield opens.
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 22:05 SGT on Dec 15.

## Cycle 642 - keep the ring jump warning visible over a late shot (9dc5b9f)
- What: after the guardian starts warning about a ring, a late shot hitting the closed shield no longer replaces the status warning with advice to wait. The usual shot feedback still appears outside the telegraph.
- Verdict: improved. tools/w26_c642_ring_warning_shot_hud.gd fired before the shield closed and read the actual status when that shot reached it during the telegraph. It now still reads "ECLIPSE RING INBOUND - READY TO JUMP" with reduced motion and sound off. Shield and guardian health matched. Outside the ring window, the same late shot still gives the normal wait message.
- Validation: 9/9 targeted native suites, including eclipse rings, guardian aim and the finale. Last full native regression: 106/106 at 22:05 SGT on Dec 15.

## Cycle 643 - keep the ring warning audible over a blocked shot (6ad1cd1)
- What: a shot blocked during the ring telegraph plays its thud beneath the warning rather than at the same volume. Shots blocked outside the ring telegraph keep their normal thud.
- Verdict: improved. tools/w26_c643_ring_warning_shot_mix.gd fired from the player before closure and measured the thud moving from -8 to -17 dB when it arrived on the telegraph frame. The jump warning stayed at -8 dB and guardian health, shield state and HUD text matched. The ordinary blocked shot still played its full cue.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 22:05 SGT on Dec 15.

## Cycle 644 - keep the aimed bolt warning audible over a blocked shot (9da8315)
- What: a blocked shot also plays below the aimed bolt warning, matching the ring warning mix. The thud keeps its usual level outside the attack warnings.
- Verdict: improved. The aimed-bolt case in tools/w26_c643_ring_warning_shot_mix.gd measured the thud dropping from -8 to -17 dB while the bolt warning stayed at -8 dB. The ring mix, shield state, boss health and status text matched.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 22:05 SGT on Dec 15.

## Cycle 645 - keep blocked-shot text from competing with the bolt warning (f5493ac)
- What: a blocked shot no longer adds a separate instruction to wait when the guardian is already telling the player to move or jump to dodge a bolt.
- Verdict: improved. tools/w26_c645_bolt_warning_shot_hud.gd fired before the shield closed and measured the live warning with sound off and reduced motion on. The lane-specific bolt instruction stayed visible without the contradictory wait message. Ring text, the warning audio and boss health matched. Updated c642's bolt-window control to reflect this change.
- Validation: full native regression 106/106 at 23:05 SGT on Dec 15.

## Cycle 646 - keep the eclipse ring launch audible over a blocked shot (2e0cff3)
- What: a shot arriving on the ring launch frame plays its blocked-shot thud below the incoming ring cue. This change is limited to the launch frame rather than the whole flight.
- Verdict: improved. tools/w26_c646_ring_launch_shot_mix.gd followed a timed player shot into the launch frame. The thud dropped from -8 to -17 dB with the launch cue fixed at -8 dB. The ring still launched, and boss and player health matched. Telegraph audio and warning HUD probes passed.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 23:05 SGT on Dec 15.

## Cycle 647 - keep the aimed bolt launch audible over a blocked shot (d64df9c)
- What: a shot blocked on the aimed bolt launch frame plays underneath the incoming bolt cue. The change is limited to launch, not the rest of the bolt's flight.
- Verdict: improved. tools/w26_c647_bolt_launch_shot_mix.gd measured the thud at -17 dB instead of -8 dB on the overlap, with the bolt launch at -8 dB. Health and launch state matched. Ring launch, both warning mixes and the warning HUD passed.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 23:05 SGT on Dec 15.

## Cycle 648 - let the starlight note play cleanly on landing (a86bbf0)
- What: catching a finale star on the landing frame lets the pickup note sound on its own, as with pickups outside the finale. Standalone landings still play their usual sound.
- Verdict: improved. tools/w26_c648_starlight_landing_mix.gd measured the -8 dB starlight note on its own rather than layered with a -23 dB landing cue. Star count, height and hearts matched. Near-miss and ramp landing mixes passed.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 23:05 SGT on Dec 15.

## Cycle 649 - keep the starlight pickup distinct at the top of a jump (6ff29e5)
- What: a finale star caught at the top of a jump now plays its own note without the higher-pitched jump-crest note. The usual crest cue still plays on jumps without a pickup.
- Verdict: improved. tools/w26_c649_starlight_crest_mix.gd measured a single -8 dB star cue on the overlap instead of adding the -30 dB crest note from the same sample. Star count, jump height and hearts matched. Solo crests, starlight landings and ramp crests passed.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 23:05 SGT on Dec 15.

## Cycle 650 - let the starlight note lead at slide release (937e89e)
- What: catching a finale star as a slide ends lets the pickup note sound on its own. The slide-release whoosh still plays when no star is collected.
- Verdict: improved. tools/w26_c650_starlight_slide_mix.gd measured only the -8 dB star cue on the overlap instead of the extra -30 dB whoosh. Star count, slide timer and hearts matched. Crest, landing and near-miss checks passed.
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 23:05 SGT on Dec 15.

## Cycle 651 - show the full starlight score for catches on the same frame (e0d1c0d)
- What: if several finale stars are caught on the same frame, the HUD shows their combined points instead of just the last star's ten points.
- Verdict: improved. tools/w26_c651_starlight_catch_total_hud.gd staged one, two and three catches. The HUD now matches the actual +10, +20 and +30 point totals. Pickup counts and the existing layered notes are unchanged. Landing, crest and slide-release mixes passed.
- Validation: full native regression 106/106 at 00:06 SGT on Dec 16.

## Cycle 652 - keep starlight catches clear over lane shuffles (a32b715)
- What: the first starlight catch on a frame lowers an active lane shuffle, so the finale pickup melody stays clear when the player changes lanes.
- Verdict: improved. tools/w26_c652_starlight_lane_shift_mix.gd measured the shuffle at -34 dB instead of -28 dB under the unchanged -8 dB pickup. Lane, star count and score matched. Solo shuffles, catches, slide-release and treat-shower checks passed.
- Validation: 7/7 targeted native suites. Last full native regression: 106/106 at 00:06 SGT on Dec 16.

## Cycle 653 - separate jump takeoff from the starlight catch melody (08ba7ed)
- What: on a simultaneous jump takeoff and finale catch, the melody still plays but sits below the jump cue. Catching a star without taking off preserves the full pickup note.
- Verdict: improved. tools/w26_c653_starlight_takeoff_mix.gd measured the overlap note dropping from -8 to -14 dB while takeoff stayed at -8 dB. Height, star count and hearts matched. Standalone cues, lane shifts, multi-catch and ordinary treat takeoff passed.
- Validation: 7/7 targeted native suites. Last full native regression: 106/106 at 00:06 SGT on Dec 16.

## Cycle 654 - disable fire input during the starlight celebration (3721403)
- What: after the guardian is calmed, the fire key no longer creates an inert shot or plays the firing sound. The finale is still playable with the movement and jump controls.
- Verdict: improved. tools/w26_c654_finale_ignore_fire.gd measured that fight input still creates one shot, plays its whoosh and starts its cooldown. The same input in the finale now creates no shot and no cue or cooldown. Lane changes and jumps behaved the same in both phases.
- Validation: full native regression 106/106 at 00:36 SGT on Dec 16.

## Cycle 655 - hide the fire button as soon as the starlight finale starts (6f463fb)
- What: touch controls refresh at the start of the starlight finale, so the inactive fire button no longer remains on-screen. Left, jump, slide and right remain available.
- Verdict: improved. Inspected rendered before/after captures at both sizes. The fire button disappears and the remaining controls stay readable and within the viewport. The capture also checked that the movement control remains visible.
- Rendered evidence: [390x844 before](sprint-shots/c655-390x844-before.png), [390x844 after](sprint-shots/c655-390x844-after.png), [844x390 before](sprint-shots/c655-844x390-before.png), [844x390 after](sprint-shots/c655-844x390-after.png).
- Validation: 10/10 targeted native suites, including touch cancellation and control options. Last full native regression: 106/106 at 00:36 SGT on Dec 16.

## Cycle 656 - dim fire when the guardian window has no hits left (a9b4a0a)
- What: the fire button stops glowing after the second successful shot in a green window. It lights up again in the next open window. The shot rules and two-hit limit are unchanged.
- Verdict: improved. Inspected rendered before/after captures of two actual hits. The old button stayed green while the status said to wait; the updated button is dim in both orientations and still reads FIRE. The capture script also verified that the button lights up again when the hit count resets on the next opening.
- Rendered evidence: [390x844 before](sprint-shots/c656-390x844-before.png), [390x844 after](sprint-shots/c656-390x844-after.png), [844x390 before](sprint-shots/c656-844x390-before.png), [844x390 after](sprint-shots/c656-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 00:36 SGT on Dec 16.

## Cycle 657 - match the guardian health bar to its spent shield window (94fd68a)
- What: the guardian health bar uses amber after the two hits allowed in a green window, matching the guardian itself. Green returns on the next opening. Health, hit limits and timing are unchanged.
- Verdict: improved. Inspected portrait and landscape renders after two actual hits. The bar no longer stays mint under the instruction to wait, and its width and the health count remain the same. The capture confirmed the green bar returns on reopening.
- Rendered evidence: [390x844 before](sprint-shots/c657-390x844-before.png), [390x844 after](sprint-shots/c657-390x844-after.png), [844x390 before](sprint-shots/c657-844x390-before.png), [844x390 after](sprint-shots/c657-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 00:36 SGT on Dec 16.

## Cycle 658 - make the lingering guardian bolt warning actionable (5ec05e9)
- What: when the Story guardian's bolt is still approaching during an open window, the banner now says "BOLT IN FLIGHT - DODGE". The progress line still describes when to fire. Hazard timing and hit rules are unchanged.
- Verdict: improved. The open-window banner no longer repeats the shield state while firing is available or implies another shot is useful once both hits are spent. Inspected both viewport sizes at a real overlapping bolt with the hit count staged to show the spent HUD; neither line wraps or overlaps. The HUD test independently covers both hit states, pause, and clearing the warning when the bolt passes.
- Rendered evidence: [390x844 before](sprint-shots/c658-390x844-before.png), [390x844 after](sprint-shots/c658-390x844-after.png), [844x390 before](sprint-shots/c658-844x390-before.png), [844x390 after](sprint-shots/c658-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 00:36 SGT on Dec 16.

## Cycle 659 - name the live guardian bolt lane after the shield opens (3706e4e)
- What: the Story guardian warning retains the lane name when a launched bolt outlasts the closed shield. It reads the bolt itself, so switching lanes after the aim does not change the warning. Combat and dodge timing are unchanged.
- Verdict: improved. In the seeded center attack, the player shifted right but the banner still identified the center bolt. The previous generic warning lacked the lane. Inspected the staged spent-window HUD in portrait and landscape; the lane fits the existing strip and the separate prompt to wait remains legible. The native HUD test asserts the center lane and checks that the banner disappears once the bolt passes.
- Rendered evidence: [390x844 before](sprint-shots/c659-390x844-before.png), [390x844 after](sprint-shots/c659-390x844-after.png), [844x390 before](sprint-shots/c659-844x390-before.png), [844x390 after](sprint-shots/c659-844x390-after.png).
- Validation: full 106/106 native regression on unchanged source at 01:26 SGT on Dec 16, resumed from recorded passing verdicts after a runner time limit.

## Cycle 660 - match the lingering bolt advice to the player lane (62eb75b)
- What: when the Story guardian's bolt is still approaching during an open window, the HUD says "MOVE OR JUMP" if the player is in its lane and "STAY CLEAR" if the player is already out of that lane. The named lane, combat and dodge timing are unchanged.
- Verdict: improved. In the seeded replay with the player on the right and the bolt in the center, the banner no longer tells the player to dodge again. Both before/after pairs were inspected with the spent window staged; the new advice and the separate firing prompt remain legible at both sizes. The native HUD test also moves back into the bolt lane and verifies the immediate change to "MOVE OR JUMP".
- Rendered evidence (using the cycle 659 capture script): [390x844 before](sprint-shots/c660-390x844-before.png), [390x844 after](sprint-shots/c660-390x844-after.png), [844x390 before](sprint-shots/c660-844x390-before.png), [844x390 after](sprint-shots/c660-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 01:26 SGT on Dec 16.

## Cycle 661 - warn that the eclipse ring covers all lanes (ce19067)
- What: the Story guardian's eclipse ring telegraph replaces a repeated inbound banner with "RING COVERS ALL LANES". The jump prompt remains, and attack behavior and timing are unchanged.
- Verdict: improved. Compared the seeded telegraph before/after in portrait and landscape with reduced motion on. The new banner fits and explains why changing lanes does not avoid this attack, unlike the preceding single-lane bolts.
- Rendered evidence: [390x844 before](sprint-shots/c661-390x844-before.png), [390x844 after](sprint-shots/c661-390x844-after.png), [844x390 before](sprint-shots/c661-844x390-before.png), [844x390 after](sprint-shots/c661-844x390-after.png).
- Validation: 9/9 targeted native suites, including the ring timing, all-lane hit, and jump-clear regression. Last full native regression: 106/106 at 01:26 SGT on Dec 16.

## Cycle 662 - show the all-lane eclipse warning in Mission (ace2e6a)
- What: Mission now says "ALL LANES - READY TO JUMP" in the progress strip of its guardian fight during the eclipse ring telegraph. The ring status, launch and combat behavior are unchanged.
- Verdict: improved. Mission has no Story banner, so the progress strip now explains why switching lanes will not help, where it previously repeated the status above. Both before/after sizes were inspected on the first ring telegraph with reduced motion on.
- Rendered evidence: [390x844 before](sprint-shots/c662-390x844-before.png), [390x844 after](sprint-shots/c662-390x844-after.png), [844x390 before](sprint-shots/c662-844x390-before.png), [844x390 after](sprint-shots/c662-844x390-after.png).
- Validation: 9/9 targeted native suites, including the Mission ring HUD expectation. Last full native regression: 106/106 at 01:26 SGT on Dec 16.

## Cycle 663 - clear the eclipse ring jump cue when the jump is scored (4fd9694)
- What: the on-track JUMP label hides once the eclipse ring has been cleared, rather than asking for another jump as the scored ring passes the player. The ring art, points, collision and timing are unchanged.
- Verdict: improved. The Mission capture reached the same first scored frame at z=-0.967 before and after: three hearts and +20 RING CLEAR in both runs. The old JUMP label remained visible alongside the reward; the new capture has only the reward. Inspected in both viewport sizes and asserted the cue stays hidden for the remainder of the passage in the native Story ring suite.
- Rendered evidence: [390x844 before](sprint-shots/c663-390x844-before.png), [390x844 after](sprint-shots/c663-390x844-after.png), [844x390 before](sprint-shots/c663-844x390-before.png), [844x390 after](sprint-shots/c663-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 01:26 SGT on Dec 16.

## Cycle 664 - name the eclipse ring when it costs a heart (82c2213)
- What: the HUD now names the ring in its heart-loss message, after the hazard has disappeared. The same cost and number of hearts left are still shown. Ordinary hits, shield saves and fatal hits keep their messages and behavior.
- Verdict: improved. In both Mission captures the ring hit at 14.115s, with two hearts and no jump bonus after contact. The old HUD showed `-1 HEART - 2 LEFT`; the new `RING HIT: -1 HEART (2 LEFT)` explains the source. Both viewport sizes were inspected, with the message on a single line and no overlap. The Story ring suite asserts the same feedback on an actual hit.
- Rendered evidence: [390x844 before](sprint-shots/c664-390x844-before.png), [390x844 after](sprint-shots/c664-390x844-after.png), [844x390 before](sprint-shots/c664-844x390-before.png), [844x390 after](sprint-shots/c664-844x390-after.png).
- Validation: full native regression 106/106 at 02:17 SGT on Dec 16, with all per-suite verdicts checked.

## Cycle 665 - teach the eclipse ring jump on a Mission retry (16ef500)
- What: when an eclipse ring takes the last heart in Mission, name the ring and explain when to jump. Other Mission failure tips, retry action, and results stay the same.
- Verdict: improved. The same contact ends both runs at 14.115s with 395 points over 197m. The old card advises dodging and firing; the new card tells the player to jump as the shadow bar reaches them. Inspected the settled card at both sizes; the shorter tip fits in two lines and leaves the full button stack visible in landscape.
- Rendered evidence: [390x844 before](sprint-shots/c665-390x844-before.png), [390x844 after](sprint-shots/c665-390x844-after.png), [844x390 before](sprint-shots/c665-844x390-before.png), [844x390 after](sprint-shots/c665-844x390-after.png).
- Validation: 9/9 targeted native suites, including a Mission ring contact that takes the final heart. Last full native regression: 106/106 at 02:17 SGT on Dec 16.

## Cycle 666 - confirm when a shield is spent to block an eclipse ring (7c51008)
- What: name the ring and the spent shield in the HUD after a block. Ordinary shield feedback and shield, heart, contact, and audio rules stay the same.
- Verdict: improved. The same Mission contact at 14.115s spent the shield and left three hearts before and after. The old `SHIELD SAVED YOU` now reads `RING BLOCKED - SHIELD USED`, which explains why the ring vanished without damage and confirms the shield is gone. Inspected both viewport sizes; each fits on one line. The native Story ring suite asserts the same feedback and state on contact.
- Rendered evidence: [390x844 before](sprint-shots/c666-390x844-before.png), [390x844 after](sprint-shots/c666-390x844-after.png), [844x390 before](sprint-shots/c666-844x390-before.png), [844x390 after](sprint-shots/c666-844x390-after.png).
- Validation: 9/9 targeted native suites. The older ordinary shield-save probe confirmed unchanged audible and muted results, with its resource cleanup warning at exit. Last full native regression: 106/106 at 02:17 SGT on Dec 16.

## Cycle 667 - explain a fatal eclipse ring hit on the Story checkpoint (fbf9da7)
- What: when the ring takes the last heart in Story, the checkpoint card names the ring and tells the player when to jump, instead of listing both the bolt and ring rules. The preserved bridge piece count and Retry Checkpoint action are unchanged.
- Verdict: improved. The reduced-motion Story replay took the same ring hit at 12.200s with zero hearts and all five pieces safe before and after. Inspected both viewport sizes: the specific timing tip still fits in two lines, above the unchanged retry controls. The ring suite verifies the fatal hit, preserved pieces and retry message.
- Rendered evidence: [390x844 before](sprint-shots/c667-390x844-before.png), [390x844 after](sprint-shots/c667-390x844-after.png), [844x390 before](sprint-shots/c667-844x390-before.png), [844x390 after](sprint-shots/c667-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 02:17 SGT on Dec 16.

## Cycle 668 - show lane-specific bolt advice while the shield is closed (f169bb9)
- What: extend the live bolt lane cue to the closed shield window. The cue says to stay clear if already out of the bolt lane, or to move or jump if in its lane. The separate shield line says to wait for green, rather than suggesting a move back toward the bolt.
- Verdict: improved. The reduced-motion Story replay shows the same center bolt and three hearts at 1.517s with the runner to the right. The old banner says only to avoid the bolt and lists its launch lane separately; the new one names the danger lane and gives the right action in one line. The native HUD suite confirms both lane states, plus the existing open shield and pause behavior. Both viewport sizes were inspected; the text fits the same space.
- Rendered evidence: [390x844 before](sprint-shots/c668-390x844-before.png), [390x844 after](sprint-shots/c668-390x844-after.png), [844x390 before](sprint-shots/c668-844x390-before.png), [844x390 after](sprint-shots/c668-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 02:17 SGT on Dec 16.

## Cycle 669 - say to stay clear after leaving the Guardian aim lane (9a8fd69)
- What: once the player leaves the targeted lane during the aim warning, show `STAY CLEAR` rather than telling them to move or jump again. If they are in the aim lane, the original escape prompts still apply. The target lock, timing and release are unchanged.
- Verdict: improved. At 0.650s in both reduced-motion Story replays, the Guardian remained aimed at center and the player was on the right with three hearts. The old cue still said to dodge; the new cue confirms the player is clear and to wait for green. Inspected before and after in both viewport sizes, and the native HUD suite asserts both in-lane and off-lane warning states.
- Rendered evidence: [390x844 before](sprint-shots/c669-390x844-before.png), [390x844 after](sprint-shots/c669-390x844-after.png), [844x390 before](sprint-shots/c669-844x390-before.png), [844x390 after](sprint-shots/c669-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 02:17 SGT on Dec 16.

## Cycle 670 - point the player inward when a Guardian bolt aims at an edge lane (8466f5c)
- What: an aimed-at player in the left lane sees `RIGHT OR JUMP`; one in the right lane sees `LEFT OR JUMP`. Center still permits either direction; once out of the aim lane, the cue still says `STAY CLEAR`. No aim, movement or timing changes.
- Verdict: improved. Both reduced-motion Story renders show the same 0.650s left-lane lock and three hearts. The warning now names the direction the player can actually move and fits without wrapping in both layouts. The native HUD suite verifies both edge directions, plus center and off-lane cues.
- Rendered evidence: [390x844 before](sprint-shots/c670-390x844-before.png), [390x844 after](sprint-shots/c670-390x844-after.png), [844x390 before](sprint-shots/c670-844x390-before.png), [844x390 after](sprint-shots/c670-844x390-after.png).
- Validation: full native regression 106/106 at 03:17 SGT on Dec 16, matched to all root suites and verified from each test verdict.

## Cycle 671 - keep edge-lane dodge directions visible while the bolt is in flight (fbf0611)
- What: the in-flight bolt HUD uses the same dodge directions as the aim warning. The only lateral escape from the left edge is right, and the right edge mirrors it. Center and off-lane advice remain the same. No movement, timing or projectile changes.
- Verdict: improved. At 1.517s, the released bolt and player are both left, the shield is still closed and three hearts remain. The warning retains the right-or-jump advice instead of reverting to a generic move cue at release. Visually inspected all four frames; each version fits, and the next shield cue stays visible. The HUD suite checks both edge directions in flight and verifies off-lane players still see `STAY CLEAR`.
- Rendered evidence: [390x844 before](sprint-shots/c671-390x844-before.png), [390x844 after](sprint-shots/c671-390x844-after.png), [844x390 before](sprint-shots/c671-844x390-before.png), [844x390 after](sprint-shots/c671-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 106/106 at 03:17 SGT on Dec 16.

## Cycle 672 - name the Guardian bolt when it costs a heart (950b4b5)
- What: the surviving-heart-loss status strip names a Guardian bolt when the bolt caused the hit. Normal low blocks keep the generic cue and eclipse rings keep their own cue. Damage, collision, cooldowns and the on-track cue are unchanged.
- Verdict: improved. In the same reduced-motion Story replay, both versions register a center-lane impact at 2.417s and leave two hearts. `BOLT HIT: -1 HEART (2 LEFT)` explains what happened, fits both viewed layouts without overlap, and leaves the shield-open advice visible. The native HUD test asserts the cue after a real bolt contact.
- Rendered evidence: [390x844 before](sprint-shots/c672-390x844-before.png), [390x844 after](sprint-shots/c672-390x844-after.png), [844x390 before](sprint-shots/c672-844x390-before.png), [844x390 after](sprint-shots/c672-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 03:17 SGT on Dec 16.

## Cycle 673 - name the blocked bolt and the shield spent (8515f91)
- What: the shield-block status strip names the Guardian bolt and confirms the shield was used. Other hazards keep their previous text; a later replacement shield clears the spent-shield cue as before.
- Verdict: improved. At the same 2.417s center-lane impact in both replays, the bolt uses the shield and leaves all three hearts. The new wording states the blocked attack and what it cost instead of just saying the shield saved the player. It fits on one line at both sizes without crowding the shield-open advice. The native HUD test verifies the cue after physical contact.
- Rendered evidence: [390x844 before](sprint-shots/c673-390x844-before.png), [390x844 after](sprint-shots/c673-390x844-after.png), [844x390 before](sprint-shots/c673-844x390-before.png), [844x390 after](sprint-shots/c673-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 03:17 SGT on Dec 16. No shield, health or collision behavior changed.

## Cycle 674 - give a specific Story retry tip after a fatal Guardian bolt (a935dff)
- What: the Story retry screen after a fatal Guardian bolt names the cause and tells the player when to change lanes. Other failures keep their existing tips, and the retry button and piece summary stay the same.
- Verdict: improved. Both reduced-motion replays end on the same bolt at 2.417s, with zero hearts, five pieces safe and `RETRY CHECKPOINT` available. The replacement advice gives one response instead of asking the player to sort through both attacks. Both inspected layouts keep the tip on two lines with clear space above Retry. The native HUD asserts the real fatal hit, retained pieces, and retry text.
- Rendered evidence: [390x844 before](sprint-shots/c674-390x844-before.png), [390x844 after](sprint-shots/c674-390x844-after.png), [844x390 before](sprint-shots/c674-844x390-before.png), [844x390 after](sprint-shots/c674-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 106/106 at 03:17 SGT on Dec 16.

## Cycle 675 - confirm when a jump clears the Guardian bolt (cac619e)
- What: a successful jump over a Guardian bolt gets a bolt-specific status cue. Ordinary jumps retain their original wording. The same jump check, point award, sound and visuals apply.
- Verdict: improved. The same reduced-motion jump at 2.600s scores +20 with three hearts and unchanged fire advice. The new single-line cue tells the player which attack they cleared; inspected all four frames. The native HUD suite confirms the same jump award and no damage.
- Rendered evidence: [390x844 before](sprint-shots/c675-390x844-before.png), [390x844 after](sprint-shots/c675-390x844-after.png), [844x390 before](sprint-shots/c675-844x390-before.png), [844x390 after](sprint-shots/c675-844x390-after.png).
- Validation: full native regression 106/106, run started at 04:15 and finished at 04:18 SGT on Dec 16. All root suites matched and every log had a passing verdict.

## Cycle 676 - hide the on-track jump cue after clearing a Guardian bolt (8fba44c)
- What: the bolt's on-track `JUMP` label disappears once its jump points have been awarded. The label still applies on approach; the bolt itself continues to travel and unrelated hazard cues are untouched.
- Verdict: improved. At 2.600s in both reduced-motion replays, the bolt has just passed and the player has +20 and three hearts. The old view showed `JUMP` and `+20 BOLT CLEAR` at once. The revised view retains the confirmation without repeating a stale instruction. Inspected both sizes; native verification checks the label remains hidden on cue refresh.
- Rendered evidence: [390x844 before](sprint-shots/c676-390x844-before.png), [390x844 after](sprint-shots/c676-390x844-after.png), [844x390 before](sprint-shots/c676-844x390-before.png), [844x390 after](sprint-shots/c676-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 106/106 at 04:18 SGT on Dec 16.

## Cycle 677 - put the dodge direction first when a Guardian bolt targets the player (72775f9)
- What: when the player is in the targeted lane, the top aim warning gives the exact dodge advice and the secondary line reports the closed shield. The off-lane presentation is unchanged.
- Verdict: improved. At 0.650s the player is in the left lane with the same left-lane lock and three hearts in both replays. The first warning now contains the useful action, rather than making the player read a second instruction to find it. Inspected both sizes; neither line wraps or covers the track. Native tests cover all aim lanes and the warning remains visible when a player shot hits the closed shield.
- Rendered evidence: [390x844 before](sprint-shots/c677-390x844-before.png), [390x844 after](sprint-shots/c677-390x844-after.png), [844x390 before](sprint-shots/c677-844x390-before.png), [844x390 after](sprint-shots/c677-844x390-after.png).
- Validation: 8/8 targeted native suites plus the c645 warning/shot replay. Last full native regression: 106/106 at 04:18 SGT on Dec 16.

## Cycle 678 - show hits remaining when a Guardian firing window is spent (fca9718)
- What: while waiting for the next green window after landing two hits, the Guardian banner counts the hits still needed. Both Story and Mission read the existing health value. Fire, damage and window behavior are unchanged.
- Verdict: improved. At the same 1.610s reduced-motion Story frame, after two real hits and with the hit feedback gone, the Guardian has one hit left and the runner has three hearts. The old banner says `TWO HITS`, which can be read as shots still needed; the new one says `WAIT FOR GREEN - 1 HIT LEFT`. Both inspected layouts keep the cue on one line. Native assertions cover the real Story window and Mission's singular and plural cue.
- Rendered evidence: [390x844 before](sprint-shots/c678-390x844-before.png), [390x844 after](sprint-shots/c678-390x844-after.png), [844x390 before](sprint-shots/c678-844x390-before.png), [844x390 after](sprint-shots/c678-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 04:18 SGT on Dec 16.

## Cycle 679 - avoid directing Story players into the Guardian bolt lane (4836a07)
- What: when the shield opens while a bolt is still approaching in the Guardian's lane, the secondary cue says to let it pass. The top bolt warning still gives the lane and dodge advice. The normal firing cue returns after the bolt passes; shooting itself is never restricted by this cue.
- Verdict: improved. Both reduced-motion replays reach 2.417s with three hearts, an open Guardian on the left and its bolt in that same lane, while the player is safe at center. The old lines asked the player to stay clear and to line up a shot in that very lane. The new ones agree. Inspected both viewport sizes, and the native HUD test confirms the original firing cue returns once the bolt passes and remains unchanged when the lanes differ.
- Rendered evidence: [390x844 before](sprint-shots/c679-390x844-before.png), [390x844 after](sprint-shots/c679-390x844-after.png), [844x390 before](sprint-shots/c679-844x390-before.png), [844x390 after](sprint-shots/c679-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 04:18 SGT on Dec 16.

## Cycle 680 - call out the final Guardian hit when the shield opens (f6377a3)
- What: when the shield is open and only one hit remains, the Story and Mission combat banner calls it the final hit. It keeps the firing instruction; live hazard priorities and spent-window cues are unchanged.
- Verdict: improved. Both reduced-motion Story replays land two hits, dodge the next bolt, and reach the same reopening at 4.710s with one Guardian hit left and three hearts. The new line immediately tells the player this shot can finish the fight. The center-lane bolt warning stays visible, and all four inspected frames show the cue fitting on one line. Native tests confirm the cue and the normal transition into the Story finale after the last shot.
- Rendered evidence: [390x844 before](sprint-shots/c680-390x844-before.png), [390x844 after](sprint-shots/c680-390x844-after.png), [844x390 before](sprint-shots/c680-844x390-before.png), [844x390 after](sprint-shots/c680-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 04:18 SGT on Dec 16.

## Cycle 681 - tell Story players to wait for the eclipse ring before jumping (5bd9fa0)
- What: the Story telegraph gives the order of actions: wait for the eclipse ring, then jump. It no longer repeats the status strip's ready-to-jump wording. The launched ring still tells players to jump when it reaches them.
- Verdict: improved. At 9.900s in both reduced-motion Story replays, the ring is still charging (0.300s into the telegraph), and the player has all three hearts. The new cue makes it clear a jump during the warning would be early. The all-lanes warning stays visible and the new line fits in both inspected viewport sizes. No attack behavior changed.
- Rendered evidence: [390x844 before](sprint-shots/c681-390x844-before.png), [390x844 after](sprint-shots/c681-390x844-after.png), [844x390 before](sprint-shots/c681-844x390-before.png), [844x390 after](sprint-shots/c681-844x390-after.png).
- Validation: full native regression 106/106, run started at 05:15 and finished at 05:18 SGT on Dec 16. All root suites matched, and every log had a passing verdict.

## Cycle 682 - label the eclipse ring as charging before it launches (6fe4d90)
- What: the eclipse ring status strip says `ECLIPSE RING CHARGING` during the pre-launch warning, instead of calling it inbound before it exists on the track. The separate jump instructions are unchanged.
- Verdict: improved. At the same 9.900s Story frame in reduced motion, with 0.300s spent charging and three hearts, the shorter top strip now describes the attack's actual state and leaves the lower line to explain when to jump. The name, all-lanes warning and wait-then-jump instruction all remain legible at both inspected sizes. Tests check the strip in Story and Mission, and the warning still holds when a player shot arrives.
- Rendered evidence: [390x844 before](sprint-shots/c682-390x844-before.png), [390x844 after](sprint-shots/c682-390x844-after.png), [844x390 before](sprint-shots/c682-844x390-before.png), [844x390 after](sprint-shots/c682-844x390-after.png).
- Validation: 9/9 targeted native suites plus both the c642 and c645 overlapping-shot replays. Last full native regression: 106/106 at 05:18 SGT on Dec 16.

## Cycle 683 - give Mission players the eclipse ring jump timing in the warning (ce27668)
- What: Mission's charging warning now tells players to jump as the ring nears. It still says the attack covers all lanes, and the active ring keeps its existing timing cue.
- Verdict: improved. In both reduced-motion replays, the Mission ring is 0.150s into its charge at 11.865s, with the same three hearts and no ring on track yet. The new warning gives a timing cue instead of saying only to get ready; all-lane coverage stays on the same line. Inspected both viewport sizes before and after. The native ring test checks the Mission telegraph, launch and fatal-hit retry tip.
- Rendered evidence: [390x844 before](sprint-shots/c683-390x844-before.png), [390x844 after](sprint-shots/c683-390x844-after.png), [844x390 before](sprint-shots/c683-844x390-before.png), [844x390 after](sprint-shots/c683-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 05:18 SGT on Dec 16.

## Cycle 684 - keep the all-lanes warning visible as the Story ring approaches (e9d5f83)
- What: the Story HUD keeps the eclipse ring's all-lanes warning after launch rather than repeating the jump instruction. The next line still says when to jump, and the on-track jump label remains.
- Verdict: improved. At 11.217s the same ring is approaching from z=-12.800 and all three hearts remain. The old HUD used both lines to say jump; the new lines tell the player both why a lane change will not help and when to jump. Both inspected sizes retain legible single-line cues. The native ring test checks the two lines at launch.
- Rendered evidence: [390x844 before](sprint-shots/c684-390x844-before.png), [390x844 after](sprint-shots/c684-390x844-after.png), [844x390 before](sprint-shots/c684-844x390-before.png), [844x390 after](sprint-shots/c684-844x390-after.png).
- Validation: 9/9 targeted native suites after replacing a stale exact-text assertion. Last full native regression: 106/106 at 05:18 SGT on Dec 16.

## Cycle 685 - match the eclipse ring jump bar to the amber jump cue (3dedd9e)
- What: amber replaces mint on the eclipse ring's low bar inlay and end caps, separating the part to jump from the purple ring above it and from the Guardian's mint open-shield cue. The shape, text label and collisions remain unchanged. No motion or flashes were added.
- Verdict: improved. At the identical 11.217s reduced-motion Story frame, the bar at z=-12.800 has a warm edge that reads with the default amber JUMP label in both inspected layouts. The purple hoop and moon still identify the eclipse attack, and all three hearts are unchanged. Native verification checks the bar and cap materials on the spawned hazard.
- Replay: `godot/tools/w26_c684_story_ring_coverage_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c685-390x844-before.png), [390x844 after](sprint-shots/c685-390x844-after.png), [844x390 before](sprint-shots/c685-844x390-before.png), [844x390 after](sprint-shots/c685-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 05:18 SGT on Dec 16.

## Cycle 686 - show a dim ring silhouette where the eclipse ring will launch (e019b59)
- What: during the 1.2s eclipse ring warning, a dim purple ring and low bar now stand at the far end of the track where the real ring will appear. The charging warning has a place on the course, not only text. The silhouette is static (no motion or flash), carries no amber and no JUMP cue, never joins the collision set, and is removed at launch, on an open-shield cancel, on retry and at the finale. No attack timing or geometry changed.
- Verdict: improved. At the identical 9.900s reduced-motion Story frame (0.300s into the charge, three hearts), both inspected sizes show the spawn point marked ahead of the runner, while the HUD lines and the Guardian remain unchanged. Native tests check the silhouette's materials, that it never collides, and that it clears at launch, on cancel and in Mission.
- Replay: `godot/tools/w26_c681_story_ring_telegraph_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c686-390x844-before.png), [390x844 after](sprint-shots/c686-390x844-after.png), [844x390 before](sprint-shots/c686-844x390-before.png), [844x390 after](sprint-shots/c686-844x390-after.png).
- Validation: 9/9 targeted native suites, then full native regression 106/106 run started at 06:09 and finished at 06:11 SGT on Dec 16.

## Cycle 687 - paint the aimed lane in reduced motion and light mode (f1b10c8)
- What: the Guardian's aim warning painted the target lane only in full motion, because the strip pulses. Reduced-motion and light-mode players got a text-only warning. The lane paint now always appears during the warning; only the pulse stays feel-gated, so the strip holds a steady 0.28 alpha where flashing is disabled. Warning timing, bolt behavior and the HUD lines are unchanged.
- Verdict: improved. At the identical 0.650s reduced-motion Story frame (bolt aimed left, three hearts), the left lane is visibly painted from the runner to the Guardian in both inspected sizes, matching the BOLT AIM: LEFT line. Native tests check the strip exists in reduced motion, holds a steady alpha across frames and clears at launch.
- Replay: `godot/tools/w26_c677_bolt_warning_priority_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c687-390x844-before.png), [390x844 after](sprint-shots/c687-390x844-after.png), [844x390 before](sprint-shots/c687-844x390-before.png), [844x390 after](sprint-shots/c687-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 106/106 at 06:11 SGT on Dec 16.

## Cycle 688 - brighten the charging ring silhouette as launch nears (cd67106)
- What: in full motion, the eclipse ring's charging silhouette brightens as the 1.2s warning runs down, so the track itself counts down to the launch. Reduced motion holds the silhouette at its steady dim charge. Warning length, launch timing and the HUD lines are unchanged. (An earlier draft of this cycle added Mission aim-warning text; Mission never runs the aimed bolt, so it was reverted and the cycle reworked.)
- Verdict: improved. At the identical 10.500s Story frame (0.900s into the charge, three hearts), the silhouette at the spawn point reads distinctly brighter in both inspected sizes, while the HUD and the Guardian are unchanged. Native tests check the energy rises through the charge in full motion and stays steady in reduced motion.
- Replay: `godot/tools/w26_c688_ring_charge_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c688-390x844-before.png), [390x844 after](sprint-shots/c688-390x844-after.png), [844x390 before](sprint-shots/c688-844x390-before.png), [844x390 after](sprint-shots/c688-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 06:11 SGT on Dec 16.

## Cycle 689 - give the shield pickup a mint bubble charm (e43b23c)
- What: the shield pickup was a plain mint box. It now wears a soft translucent bubble with a bright charm and rim inside, the same green as the bubble that wraps Mochi while the shield is held, so the pickup reads as the protection it grants. Spawn timing, collection envelope and the 18s cadence are unchanged; the visual is static, so reduced motion and light mode see the same shape.
- Verdict: improved. At the identical 2.500s reduced-motion frame (pickup at z=-3.899, three hearts), the approaching pickup is a rounded charm instead of a flat square in both inspected sizes, distinct from the track's hazard blocks. Native tests check the pickup's bubble, charm and rim nodes and the mint emission, and the campaign suite still collects shields through the full story run.
- Replay: `godot/tools/w26_c689_shield_pickup_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c689-390x844-before.png), [390x844 after](sprint-shots/c689-390x844-after.png), [844x390 before](sprint-shots/c689-844x390-before.png), [844x390 after](sprint-shots/c689-844x390-after.png).
- Validation: 6/6 targeted native suites. Last full native regression: 106/106 at 06:11 SGT on Dec 16.

## Cycle 690 - explain the Guardian bolt and eclipse ring in How to Play (aec2bf5)
- What: How to Play's READ THE TRACK covered the Guardian's shield rhythm but never its two attacks. It now says the aimed bolt targets your lane (change lanes or jump clear) and the eclipse ring covers every lane (wait, then jump as it reaches you), matching the on-track cues.
- Verdict: improved. The popup scrolled to READ THE TRACK shows both new sentences wrapped cleanly with the close button in reach at both inspected sizes. The native help test pins the new guidance, keeps every existing required line, and re-verifies focus, resize and close behavior at five viewport sizes.
- Replay: `godot/tools/w26_c180_help.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c690-390x844-before.png), [390x844 after](sprint-shots/c690-390x844-after.png), [844x390 before](sprint-shots/c690-844x390-before.png), [844x390 after](sprint-shots/c690-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 106/106 at 06:11 SGT on Dec 16.

## Cycle 691 - carry the colorblind-safe palette on the eclipse ring jump bar (7141ff1)
- What: with the colorblind-safe palette on, the JUMP cue turns Okabe-Ito yellow but the ring's bar kept its default amber inlay and caps, breaking the pairing the bar and cue share. The bar's jump glow now follows the palette: yellow when the safe set is on, the same amber as before when it is off. Ring geometry, timing and the purple hoop are unchanged.
- Verdict: improved. At the identical 12.133s reduced-motion frame with the safe palette on (ring at z=-1.800, three hearts), the bar's inlay reads yellow in both inspected sizes where it read amber before. Native tests pin the yellow inlay and caps under the safe palette and keep the default amber assertions unchanged.
- Replay: `godot/tools/w26_c691_cbsafe_ring_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c691-390x844-before.png), [390x844 after](sprint-shots/c691-390x844-after.png), [844x390 before](sprint-shots/c691-844x390-before.png), [844x390 after](sprint-shots/c691-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 106/106 at 06:59 SGT on Dec 16.

## Cycle 692 - carry the starlight tally onto the mission results screen (5f33564)
- What: the star-storm finale counts catches live, but the mission results screen forgot them. It now closes with the tally: "guardian calmed. 7 starlight caught." The title, scoring and history outcome are unchanged.
- Verdict: improved. The same synthetic mission resolve shows the tally wrapped cleanly on the results panel at both inspected sizes. The native mission-fight test pins the tally in the results text, and the resolve, finale and mission-record replay probes all pass unchanged.
- Replay: `godot/tools/w26_c692_mission_complete_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c692-390x844-before.png), [390x844 after](sprint-shots/c692-390x844-after.png), [844x390 before](sprint-shots/c692-844x390-before.png), [844x390 after](sprint-shots/c692-844x390-after.png).
- Validation: 7/7 targeted native suites plus the mission resolve, finale and record replays. Last full native regression: 106/106 at 06:59 SGT on Dec 16.

## Cycle 693 - name starlight points on the mission results breakdown (4fe3a01)
- What: the mission results message names the starlight tally (c692), but the breakdown below it folded those points into "distance" - 7 catches read as "270 distance" instead of 200. Starlight now gets its own line, matching the chain/jump/near-miss bonuses: "200 distance + 200 treats / 70 starlight". Scoring, the tally and the title are unchanged.
- Verdict: improved. The same synthetic mission resolve reads "270 distance + 200 treats" before and "200 distance + 200 treats / 70 starlight" after, with the panel and menu unchanged at both inspected sizes. The native mission-fight test pins the split and the no-catch case, and the resolve, finale and mission-record replays pass unchanged.
- Replay: `godot/tools/w26_c693_starlight_breakdown_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c693-390x844-before.png), [390x844 after](sprint-shots/c693-390x844-after.png), [844x390 before](sprint-shots/c693-844x390-before.png), [844x390 after](sprint-shots/c693-844x390-after.png).
- Validation: 8/8 targeted native suites plus the mission resolve, finale and record replays. Last full native regression: 106/106 at 07:30 SGT on Dec 16.

## Cycle 694 - carry the colorblind-safe palette on the guardian open window (d0108ae)
- What: the colorblind-safe option recolors hazards and the eclipse ring's jump bar, but the guardian fight still signaled its fire-now window with the one pairing the option exists to avoid: the HP bar pulsing red-to-green and the guardian's ring turning mint. Under the safe palette the open window now reads Okabe-Ito bluish green (009e73) on both, which still matches the "wait for green" text cues. Window timing, the amber spent-window state, the closed purple and all default colors are unchanged; a mid-fight toggle applies on the next window change, same as hazards on respawn.
- Verdict: improved. At the identical reduced-motion open-window frame with the safe palette on, the bar moved from light mint (0.597, 0.825, 0.618) to (0.300, 0.558, 0.426) and the ring to 009e73 in both inspected sizes, with the SHIELD OPEN - ALIGN AND FIRE cue and HUD unchanged. Native tests pin the safe-palette ring and bar colors and the unchanged defaults.
- Replay: `godot/tools/w26_c694_cbsafe_guardian_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c694-390x844-before.png), [390x844 after](sprint-shots/c694-390x844-after.png), [844x390 before](sprint-shots/c694-844x390-before.png), [844x390 after](sprint-shots/c694-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 106/106 at 07:30 SGT on Dec 16.

## Cycle 695 - carry the colorblind-safe palette on the aimed-bolt lane paint (ce984d7)
- What: the Guardian's aimed-bolt warning painted the target lane plain red even with the colorblind-safe palette on, where red blurs into the yellow the same palette paints low hazards - and the bolt lands as one. Under the safe palette the strip now reads Okabe-Ito vermillion, keeping the warm danger meaning while staying separable from the yellow hazard paint. Warning timing, the pulse gating, the steady reduced-motion alpha and the default red are unchanged.
- Verdict: improved. At the identical 0.650s reduced-motion Story warning frame (bolt aimed left, three hearts), the left lane's paint moved from ff5a4a to d55e00 in both inspected sizes, with the BOLT AIM: LEFT - RIGHT OR JUMP lines and the HUD unchanged. Native tests pin the vermillion strip under the safe palette and the unchanged default red.
- Replay: `godot/tools/w26_c695_cbsafe_bolt_warn_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c695-390x844-before.png), [390x844 after](sprint-shots/c695-390x844-after.png), [844x390 before](sprint-shots/c695-844x390-before.png), [844x390 after](sprint-shots/c695-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 106/106 at 07:30 SGT on Dec 16.

## Cycle 696 - show the shadow creep in reduced motion (eb88fdd)
- What: the shadow's looming vignette (c43) was created only under full motion, so reduced-motion chase and Shadow Comet players had no on-screen sense of the shadow closing in until the bare TOO CLOSE! text - the steady red-flush path written for them in c83 could never run. The vignette now exists for every player: full motion keeps its pulse, reduced motion holds it steady at 0.85 of the proximity ramp, and the red TOO CLOSE flush now reaches reduced motion too. Shadow speed, the gap numbers and the text cues are unchanged.
- Verdict: improved. At the identical reduced-motion chase frame (shadow 7.9m, three hearts), the track showed nothing before and a steady dark rise from the bottom edge after, at both inspected sizes. A new native suite pins the pulse in full motion, the steady alpha and color in reduced motion, and the red flush inside the danger window; the shadow, feel and systems suites pass unchanged.
- Replay: `godot/tools/w26_c696_shadow_creep_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c696-390x844-before.png), [390x844 after](sprint-shots/c696-390x844-after.png), [844x390 before](sprint-shots/c696-844x390-before.png), [844x390 after](sprint-shots/c696-844x390-after.png).
- Validation: new test_shadow_creep suite plus 5/5 related suites, and the new 14-suite regression bucket (the suite count grows to 107 with this test). Last full native regression: 106/106 at 08:19 SGT on Dec 16.

## Cycle 699 - name the run start in reduced motion and light mode (a30bdc5)
- What: full motion marks the run coming alive with a gold GO! pop and burst (c48); reduced motion and light mode got a world that silently starts scrolling. The status line now names the moment for them - "GO!" for the first beat, then the usual story line or status. The pop, burst and whoosh are unchanged, and full motion never sees the text.
- Verdict: improved. At the identical reduced-motion Meadow start frame (t=0.3s), the status slot read the story intro before and reads GO! after, at both inspected sizes, with the HUD, banner and dew line unchanged. The native feel test pins the text under light quality and its absence in full motion.
- Replay: `godot/tools/w26_c699_go_text_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c699-390x844-before.png), [390x844 after](sprint-shots/c699-390x844-after.png), [844x390 before](sprint-shots/c699-844x390-before.png), [844x390 after](sprint-shots/c699-844x390-after.png).
- Validation: 6/6 targeted native suites. Last full native regression: 107/107 at 08:32 SGT on Dec 16.

## Cycle 700 - show the hit direction band in reduced motion and light mode (ae6a352)
- What: a hazard hit from the side paints a red band over that edge of the screen, but the band was created only under full motion - reduced-motion and light-mode players got the -1 HEART text and never learned which side the hit came from. The band now fades in for everyone: one 0.35s one-shot fade on the hit side, no pulse, no shake. The full-screen red flash, the bursts and hit-stop stay feel-gated, and full motion is unchanged.
- Verdict: improved. At the identical reduced-motion Meadow frame right after a right-side hit, the right 38% of the screen showed nothing before and a red band after, at both inspected sizes, with the -1 HEART - 2 LEFT line, story text and HUD unchanged. The native feel test pins the band and its fade under light quality, the correct side for left and right hits, and the still-gated full-screen flash.
- Replay: `godot/tools/w26_c700_hurt_edge_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c700-390x844-before.png), [390x844 after](sprint-shots/c700-390x844-after.png), [844x390 before](sprint-shots/c700-844x390-before.png), [844x390 after](sprint-shots/c700-844x390-after.png).
- Validation: 6/6 targeted native suites. Last full native regression: 107/107 at 08:32 SGT on Dec 16.

## Cycle 701 - full regression and a c699 test repair (73cb017)
- What: no player-facing change. The hourly full regression caught test_story_voice pinning the pre-c699 status strip: it asserted the story intro line at the exact frame where c699 now shows the GO! beat in light mode, and its later level and outro checks needed to step past the beat. The test now pins the new intended behavior: GO! names the start, the intro line follows on its own, and line selection is unchanged for every level and the outro.
- Verdict: suite repaired, no game code touched. The failing frame was the behavior c699 shipped and evidenced, not a defect.
- Validation: full native regression 107/107 at 09:20 SGT on Dec 16 (logs /tmp/c701-full), including the repaired test_story_voice.

## Cycle 702 - fade the magnet aura out in reduced motion and light mode (06eb35a)
- What: when the magnet expired, its cyan aura ring vanished on that exact frame for reduced-motion and light-mode players, while full motion got a 0.4s dim-and-shrink. The fade timer now runs for everyone: outside full motion the ring keeps its steady pose and dims out over the same 0.4s (rotation, pulse and shrink stay gated). The MAGNET FADED text, the pull radius and the timing are unchanged.
- Verdict: improved. At the identical reduced-motion frame 0.2s after expiry, the aura was gone before and reads as a half-dimmed ring around Mochi after, at both inspected sizes, with the MAGNET FADED line and HUD unchanged. The native feel test pins the mid-fade dim and the re-armed alpha under light quality, and the unchanged full-motion fade.
- Replay: `godot/tools/w26_c702_magnet_fade_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c702-390x844-before.png), [390x844 after](sprint-shots/c702-390x844-after.png), [844x390 before](sprint-shots/c702-844x390-before.png), [844x390 after](sprint-shots/c702-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 09:20 SGT on Dec 16.

## Cycle 703 - fade the shield bubble out on a save in reduced motion and light mode (e79c7be)
- What: when a shield absorbed a hit, its mint bubble vanished on that exact frame for reduced-motion and light-mode players, while full motion got a 0.35s expand-and-fade. The save fade now runs for everyone: outside full motion the bubble keeps its steady size and dims out over the same 0.35s (the expanding pop stays gated). The SHIELD SAVED YOU text, the absorb sound and the guard window are unchanged.
- Verdict: improved. At the identical reduced-motion frame 0.15s after a shield save, the bubble was gone before and reads as a fading remnant around Mochi after, at both inspected sizes, with the SHIELD SAVED YOU line and HUD unchanged. The native feel test pins the fade, the dim and the still-gated pop scale under light quality, and the unchanged full-motion fade.
- Replay: `godot/tools/w26_c703_shield_pop_capture.gd`.
- Rendered evidence: [390x844 before](sprint-shots/c703-390x844-before.png), [390x844 after](sprint-shots/c703-390x844-after.png), [844x390 before](sprint-shots/c703-844x390-before.png), [844x390 after](sprint-shots/c703-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 09:20 SGT on Dec 16.

## Cycle 706 - play the HitReact flinch on a surviving hit (b729eb7)
- What: the model ships a HitReact clip that was never played - a hit cost a heart while Mochi kept running unchanged. A surviving hit now plays the flinch for about half a second in full motion, then Run resumes. The flinch is feel-gated like every other motion cue (reduced motion and light mode keep the text, band and tint cues), a jump or slide takes over cleanly instead of waiting out the lockout, and run-ending hits still hand straight off to the beat screen.
- Verdict: improved. The probe timeline shows Run -> HitReact within a frame of the hit, holding ~0.55s, then Run resumes at T+0.60. Rendered shots at both sizes show the full-motion hit moment (shake, -1 HEART pop, red chips) with the HUD and story line unchanged; the still pose difference is subtle, so the animation-state probe is the decisive evidence. The native feel test pins the flinch, the resume and the still-gated light mode.
- Replay: `godot/tools/w26_c706_hitreact_probe.gd` (timeline), `godot/tools/w26_c706_hitreact_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c706-390x844-before.png), [390x844 after](sprint-shots/c706-390x844-after.png), [844x390 before](sprint-shots/c706-844x390-before.png), [844x390 after](sprint-shots/c706-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 09:20 SGT on Dec 16.

## Cycle 708 - throw a punch with each guardian moonlight shot (8121cf1)
- What: firing at the guardian spawned the mint muzzle burst and the shot, but Mochi never moved - the shipped Punch clip was never played. Each shot now throws the punch in full motion, handing back to Run (or a jump or slide) after 0.3s through the same one-shot lockout the c706 flinch uses. The fire cooldown, the shot itself and every fight cue are unchanged; reduced motion and light mode keep the plain shot.
- Verdict: improved. The probe timeline shows Run -> Punch within a frame of the shot, holding the 0.3s fire cooldown, then Run resumes. Rendered shots at both sizes show the raised-arm throw at the identical fight frame (probe-decisive; the pose difference is subtle in stills). The native feel test pins the punch, the resume and the still-gated light mode.
- Replay: `godot/tools/w26_c708_punch_probe.gd` (timeline), `godot/tools/w26_c708_punch_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c708-390x844-before.png), [390x844 after](sprint-shots/c708-390x844-after.png), [844x390 before](sprint-shots/c708-844x390-before.png), [844x390 after](sprint-shots/c708-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 107/107 at 10:15 SGT on Dec 16.

## Cycle 709 - open each jump with the takeoff clip (1de4cd0)
- What: jumps went straight to the held air pose - the shipped Jump takeoff clip was never played, so a hop read as instantly floating. A jump now opens with the takeoff clip for its 0.3s beat, then the air pose holds and Run resumes on landing, as before. Feel-gated like the other motion cues; a cut-short hop hands locomotion straight back. Jump velocity, height, timing and the squash-and-stretch are unchanged.
- Verdict: improved. The probe timeline shows Run -> Jump for the takeoff beat (T+0.00-0.20), Jump_Idle through the air, and Run from touchdown, at the same jump arc as before. Rendered shots at both sizes show no visual regression at the identical airborne frame (the clip difference is motion, so the timeline is the decisive evidence). The native feel test pins the takeoff, the air pose, the landing handoff and the still-gated light mode.
- Replay: `godot/tools/w26_c709_takeoff_probe.gd` (timeline), `godot/tools/w26_c709_takeoff_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c709-390x844-before.png), [390x844 after](sprint-shots/c709-390x844-after.png), [844x390 before](sprint-shots/c709-844x390-before.png), [844x390 after](sprint-shots/c709-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 10:15 SGT on Dec 16.

## Cycle 710 - meet the ground with the landing clip (61f87fc)
- What: hops snapped from the air pose straight back to Run - the shipped Jump_Land clip was never played. Touchdown now holds the landing clip for a 0.2s beat before Run resumes, alongside the existing dust, ring and squash. Feel-gated like the other motion cues; a fresh jump or slide takes over cleanly. The cycle also fixed a latent skip the probe exposed: the landing cluster keyed off a same-frame height > 0.05 check, so a small-dt frame (high refresh rates) could dip below that before touchdown and skip the landing effects entirely; a sticky airborne latch now carries the jump to the ground. Jump velocity, height and timing are unchanged.
- Verdict: improved. The probe timeline shows Jump -> Jump_Idle -> Jump_Land for the touchdown beat -> Run at the same jump arc as before, under both stepped and real frames. Rendered shots at both sizes show no visual regression at the identical grounded frame (the clip difference is motion, so the timeline is the decisive evidence). The native feel test pins the landing clip, the Run handoff and the still-gated light mode, with frame-based waits so uncapped headless FPS cannot drift the assertions.
- Replay: `godot/tools/w26_c710_land_probe.gd` (stepped timeline), `godot/tools/w26_c710_real_probe.gd` (real frames), `godot/tools/w26_c710_land_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c710-390x844-before.png), [390x844 after](sprint-shots/c710-390x844-after.png), [844x390 before](sprint-shots/c710-844x390-before.png), [844x390 after](sprint-shots/c710-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 10:15 SGT on Dec 16.

## Cycle 711 - flash the guardian body on a landed hit (2f9b2cf)
- What: a landed moonlight shot already burst, shook the camera, stopped the clock a beat and named the hit in text - but the guardian's body itself never reacted. A landed hit now flashes the body warm for 0.18s, then the per-frame art pass repaints the shield state. Feel-gated like the other flashes; light quality keeps the plain hit. Shield windows, hit rules and guardian HP are unchanged.
- Verdict: improved. The probe lands a pinned shot: open-window green body -> warm flash at the impact frame -> state art restored 0.18s later, hp 3 -> 2. Rendered shots at both sizes confirm the hit frame with no layout regression (the flash is a brief material pulse at range, so the probe timeline is the decisive evidence). The native feel test pins the flash, the restore, the hp drop and the light-quality skip.
- Replay: `godot/tools/w26_c711_guardian_flash_probe.gd` (hit timeline), `godot/tools/w26_c711_guardian_flash_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c711-390x844-before.png), [390x844 after](sprint-shots/c711-390x844-after.png), [844x390 before](sprint-shots/c711-844x390-before.png), [844x390 after](sprint-shots/c711-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 712 - pop the eclipse ring when the shield absorbs a shot (d27cf1d)
- What: a shot into the closed shield (or a spent green window) already played the absorb thud and named the block in text, but the shield itself never reacted. The eclipse ring now pops outward to 1.15x and settles over 0.18s on an absorb, so a connected block reads on the guardian, not only in the HUD. Feel-gated; light quality keeps the ring steady. Shield windows, hit rules and guardian HP are unchanged.
- Verdict: improved. The probe fires into a pinned closed window: ring scale 1.000 -> 1.136 at the absorb frame -> settles to 1.000 over 0.18s, hp untouched. Rendered shots at both sizes confirm the absorb frame with no layout regression (the pop is brief and at range, so the probe timeline is the decisive evidence). The native feel test pins the pop, the settle and the light-quality skip.
- Replay: `godot/tools/w26_c712_ring_pop_probe.gd` (absorb timeline), `godot/tools/w26_c712_ring_pop_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c712-390x844-before.png), [390x844 after](sprint-shots/c712-390x844-after.png), [844x390 before](sprint-shots/c712-844x390-before.png), [844x390 after](sprint-shots/c712-844x390-after.png).
- Validation: 10/10 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 713 - play the takeoff and landing clips on the launch-pad hop (09eb184)
- What: the story level 1 crossing's scripted launch-pad hop - the literal "hop toward the Silver Moon" beat - went straight to the held air pose and snapped back to Run, because the crossing runs its own physics outside the ordinary jump path. The hop now opens with the takeoff clip and meets the ground with the landing clip, matching ordinary jumps (c709/c710). Feel-gated; the one-shot timers decay inside the crossing update since _process returns early there. Hop velocity, height and timing are unchanged.
- Verdict: improved. The probe timeline shows Run -> Jump at the 1.4s launch, Jump_Idle through the 4.3m arc, Jump_Land at touchdown, Run after 0.2s - the same arc as before. Rendered shots at both sizes show no regression at the identical airborne frame (the clip difference is motion, so the timeline is the decisive evidence). The native feel test pins the takeoff and landing clips on the crossing.
- Replay: `godot/tools/w26_c713_crossing_hop_probe.gd` (timeline), `godot/tools/w26_c713_crossing_hop_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c713-390x844-before.png), [390x844 after](sprint-shots/c713-390x844-after.png), [844x390 before](sprint-shots/c713-844x390-before.png), [844x390 after](sprint-shots/c713-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 714 - squash into the slide entry (964648c)
- What: takeoff and landing already had a squash-and-stretch beat (c7), but the slide - the third core verb - dropped into the Duck clip with no weight. A slide entry now squashes briefly (scale_y to 0.90, gentler than the landing's 0.86, then settling over 0.17s) while the Duck clip holds. Feel-gated; light and reduced-motion keep the plain pose. Slide duration, speed and hit rules are unchanged.
- Verdict: improved. The probe shows scale_y dipping to 0.901 and recovering by 0.17s while Duck holds, and the rendered shots show the squash clearly at the drop-in frame with no layout regression at either size. The native feel test pins the squash, the settle and the light-quality skip.
- Replay: `godot/tools/w26_c714_slide_squash_probe.gd` (timeline), `godot/tools/w26_c714_slide_squash_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c714-390x844-before.png), [390x844 after](sprint-shots/c714-390x844-after.png), [844x390 before](sprint-shots/c714-844x390-before.png), [844x390 after](sprint-shots/c714-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 715 - spring back out of the slide release (2f98733)
- What: the slide entry got a squash beat (c714), but the release handed the Duck clip back to Run with no spring. The release now stretches briefly (scale_y to 1.08, then settling over 0.17s) as Run resumes - the down-up pair matches the takeoff-stretch / landing-squash language. Feel-gated; light and reduced-motion keep the plain handoff. Slide duration, speed and hit rules are unchanged.
- Verdict: improved. The probe shows the full verb: Duck with the entry squash, then Run with scale_y rising to 1.079 at the release and settling by 0.17s. Rendered shots show the stretch clearly at the release frame with no layout regression at either size. The native feel test pins the entry squash, the release stretch, the settle and both light-quality skips.
- Replay: `godot/tools/w26_c715_slide_release_probe.gd` (timeline), `godot/tools/w26_c715_slide_release_capture.gd` (shots).
- Rendered evidence: [390x844 before](sprint-shots/c715-390x844-before.png), [390x844 after](sprint-shots/c715-390x844-after.png), [844x390 before](sprint-shots/c715-844x390-before.png), [844x390 after](sprint-shots/c715-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 716 - restore the guardian art when a hit flash ends inside the finale (76384b0)
- What: defect from c711 - the hit flash's restore cleared the art-pass cache and relied on the fight loop to repaint, but that loop stops the moment the finale begins, so a killing blow left the guardian stuck in the warm flash color through the whole star-storm celebration. The flash now repaints the shield-state art directly when it ends, in and out of the fight. Scout capture before the fix showed the stuck flash at finale+0.75s; after, the guardian wears its state art. Hit rules and flash timing are unchanged.
- Verdict: improved. The finale scout shows body albedo stuck at the flash color before the fix and restored to the open-state green after, with the reunion diorama unchanged. Rendered shots at both sizes show no regression (the difference is a material restore at range, so the albedo timeline is the decisive evidence). The native feel test pins the finale start on the killing blow and the flash restore inside the finale.
- Replay: `godot/tools/w26_c716_finale_scout.gd` (finale capture + albedo).
- Rendered evidence: [390x844 before](sprint-shots/c716-390x844-before.png), [390x844 after](sprint-shots/c716-390x844-after.png), [844x390 before](sprint-shots/c716-844x390-before.png), [844x390 after](sprint-shots/c716-844x390-after.png).
- Validation: 9/9 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 717 - mark the landing spot with a soft shadow under Mochi (f69a2a5)
- What: nothing marked where a jump would set down - the sun casts no shadows and Mochi floated free of the road once airborne. A soft unshaded shadow now hugs the road under her: full strength on the ground, spreading (to 0.5x) and fading (to 0.35 alpha) with height, then tightening again as she lands. It is positional information, not juice, so it tracks in every motion mode including light and reduced. It hides with her on the kindness encounters.
- Verdict: improved. The probe shows spread 1.00 / alpha 0.30 on the ground, 0.67 / 0.17 at the apex, restored at touchdown, pinned to the road at y 0.015. The grounded rendered shot shows the shadow clearly under her; the airborne pair shows it faded mid-jump as designed. The native feel test pins the mid-jump spread, the grounded restore and the light-quality tracking.
- Replay: `godot/tools/w26_c717_shadow_probe.gd` (timeline), `godot/tools/w26_c717_shadow_capture.gd` (airborne shots), `godot/tools/w26_c717_ground_capture.gd` (grounded shot).
- Rendered evidence: [390x844 before](sprint-shots/c717-390x844-before.png), [390x844 after](sprint-shots/c717-390x844-after.png), [844x390 before](sprint-shots/c717-844x390-before.png), [844x390 after](sprint-shots/c717-844x390-after.png), [390x844 grounded after](sprint-shots/c717-390x844-ground-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 11:06 SGT on Dec 16.

## Cycle 718 - hide the landing-spot shadow on the kindness encounters (b9f71bf)
- What: defect from c717 - the shadow syncs its visibility in the run loop, but the beat card stops that loop, so on the kindness encounters (firefly, turtle, shadow offer) Mochi stepped out of the scene while her shadow stayed sitting in the middle of the road. The shadow now hides with her at the encounter and returns with her when the crossing begins. No gameplay change.
- Verdict: improved. The encounter scout showed the orphaned shadow ellipse on the road before the fix and a clean scene after, at both sizes, with the Wu Gang figure, firefly and choice card unchanged. The native feel test pins the encounter hiding Mochi and the shadow following her.
- Replay: `godot/tools/w26_c718_encounter_scout.gd` (encounter capture).
- Rendered evidence: [390x844 before](sprint-shots/c718-390x844-before.png), [390x844 after](sprint-shots/c718-390x844-after.png), [844x390 before](sprint-shots/c718-844x390-before.png), [844x390 after](sprint-shots/c718-844x390-after.png).
- Validation: 8/8 targeted native suites. Last full native regression: 107/107 at 12:11 SGT on Dec 16.

### Cycle 719 (Dec 16) - IMPROVED: breakdown ticks with the count-up
- What: c84/c98 tick the results header points/distance/treats up with an
  ease, but the c693 breakdown line ("92 distance + 100 treats / 20 chain +
  15 jump + 10 near miss") was baked at its final values, so for the ~1s of
  counting the lines contradicted each other ("178 points" over a breakdown
  that added to 237) on every full-motion results screen. The breakdown
  parts now tick with the same eased value (travel derived from the shown
  points so the rows always add up); settled state unchanged.
- Verdict: improved (mid-count 69+75+15+11+8 = 178 = shown points, settled
  237 = 237; probe godot/tools/w26_c719_countup_probe.gd, captures
  godot/tools/w26_c719_countup_capture.gd).
  Before: docs/sprint-shots/c719-390x844-before.png docs/sprint-shots/c719-844x390-before.png
  After: docs/sprint-shots/c719-390x844-after.png docs/sprint-shots/c719-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 12:11 SGT.

### Cycle 720 (Dec 16) - IMPROVED: run time ticks with the count-up
- What: c84/c98/c719 tick the results points, distance, treats and breakdown
  up with an ease, but the run time stayed at its final value, so mid-count
  the row read "178 points / 135m / 2 treats / 47s" - three climbing numbers
  next to a finished one on every full-motion results screen. The time now
  ticks with the same eased value through fmt_playtime; settled state
  unchanged.
- Verdict: improved (mid-count "178 points / 135m / 2 treats / 35s" where
  35s matches the eased expectation, settled "47s"; probe
  godot/tools/w26_c720_time_tick_probe.gd, captures
  godot/tools/w26_c720_time_tick_capture.gd).
  Before: docs/sprint-shots/c720-390x844-before.png docs/sprint-shots/c720-844x390-before.png
  After: docs/sprint-shots/c720-390x844-after.png docs/sprint-shots/c720-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 12:11 SGT.

### Cycle 721 (Dec 16) - IMPROVED: no stale action words over the results menu
- What: hazard action cues (JUMP / SLIDE / DODGE) are act-now instructions,
  but when a run ended the last frame's words kept hanging over the results
  menu - a red DODGE floated above RETRY RUN on the death card. The death
  frame re-runs refresh_hazard_cues after finish_run, so hiding them in
  finish_run was not enough; refresh_hazard_cues now hides every cue
  whenever the run is not running. Cues re-show on retry via the run loop's
  per-frame refresh.
- Verdict: improved (probe godot/tools/w26_c721_cue_probe.gd: 2 cues, 0
  visible after death; captures godot/tools/w26_c721_cue_capture.gd).
  Before: docs/sprint-shots/c721-390x844-before.png docs/sprint-shots/c721-844x390-before.png
  After: docs/sprint-shots/c721-390x844-after.png docs/sprint-shots/c721-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 12:11 SGT.

### Cycle 721 rework (Dec 16) - gate cue visibility, not the refresh
- The first c721 fix returned early from refresh_hazard_cues when not
  running; test_cue_scale caught it (the suite drives refresh in synthetic
  not-running states and needs the scale math). The scale math now refreshes
  in every state; only the cue word's visibility is gated on a live run.
  Player-facing result is unchanged: no stale JUMP / SLIDE / DODGE over the
  results menu (probe still 0 visible cues after death).
- Validation: test_cue_scale + 8/8 fast suites re-run green; full 107/107
  at 12:58 SGT.

### Cycle 723 (Dec 16) - IMPROVED: HUD names the live record
- What: the endless HUD pins the stored best ("Best 1234 - 312m") for the
  whole run, so a run that has already passed it keeps reading the stale old
  record to the end - the c2134 pop and the c58 results tag cover one-shot
  moments, but the persistent readout contradicted the live numbers beside
  it. Once the live score passes the stored best, the line now reads
  "NEW BEST: 4129 - 839m" and grows with the run. Display only; below the
  best the line is unchanged, and daily/story/mission HUDs are untouched.
- Verdict: improved (probe godot/tools/w26_c723_live_best_probe.gd: below
  best "Best 1234 - 312m", past best "NEW BEST: 4129 - 839m"; captures
  godot/tools/w26_c723_live_best_capture.gd).
  Before: docs/sprint-shots/c723-390x844-before.png docs/sprint-shots/c723-844x390-before.png
  After: docs/sprint-shots/c723-390x844-after.png docs/sprint-shots/c723-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 13:01 SGT.

### Cycle 724 (Dec 16) - IMPROVED: a settle note closes the results count-up
- What: the c84 count-up sweeps the results numbers up over ~1s and then
  simply stops - the landing moment was silent, unlike every other payoff in
  the mix. The count now closes with a single soft star-family note
  (pitch 1.5, -20 dB, quieter than the pickup cues so it reads as a period,
  not a reward). Reduced motion has no count-up and stays silent; sound off
  stays silent.
- Verdict: improved (probe godot/tools/w26_c724_settle_probe.gd: one star
  note at pitch 1.5 / -20 dB appears exactly at the frame the count lands
  (frame 59 of 60), none mid-count, none in reduced motion). Audio-only
  change, so the probe is the evidence; no rendered pair.
- Validation: 8/8 targeted suites pass; last full 107/107 at 13:01 SGT.
  Note: a feel-test audio pin was tried and pulled - a playing
  AudioStreamPlayer trips the harness leak check at exit; the standalone
  probe carries the pin instead.

### Cycle 725 (Dec 16) - IMPROVED: a held shield reads on Mochi, not only the HUD
- What: a held shield's only in-run marker was the "SHIELD READY" status
  text. A soft unshaded green ring now sits on the ground under Mochi while
  the shield is up (torus, alpha 0.4, gentle 6% pulse feel-gated; static in
  reduced motion and light). It follows the shield state live: gone the
  frame the shield is spent, and it hides with her on the kindness
  encounters (verified with the shield held into the firefly beat).
- Verdict: improved (probe godot/tools/w26_c725_ring_probe.gd: hidden
  without shield, visible at the player while held, pulse 0.993-1.06 in
  full motion, static 1.0 in reduced, hidden once spent; captures
  godot/tools/w26_c725_ring_capture.gd).
  Before: docs/sprint-shots/c725-390x844-before.png docs/sprint-shots/c725-844x390-before.png
  After: docs/sprint-shots/c725-390x844-after.png docs/sprint-shots/c725-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 13:01 SGT.

### Cycle 726 (Dec 16) - IMPROVED: shield + magnet names both
- What: with a shield held, the status line pinned "SHIELD READY" and the
  time-critical magnet countdown never showed in text (only the draining
  cyan bar). The line now reads "SHIELD + MAGNET 2.4s" while both are up;
  shield-only and magnet-only lines are unchanged.
- Two reverted candidates this cycle, per the never-commit-a-non-improvement
  rule: (1) hiding the magnet aura when the run ends - the ring freezes but
  the player is out of frame on the results card, so nothing player-visible
  changed (rendered pair confirmed no difference); (2) a "NEW BEST" line for
  daily replays past the day's mark - unreachable: the daily run ends at the
  300m ritual goal and the record updates at that moment.
- Verdict: improved (probe godot/tools/w26_c726_status_probe.gd: BOTH
  "SHIELD + MAGNET 2.4s", SHIELD-ONLY "SHIELD READY", MAGNET-ONLY
  "MAGNET 2.4s"; captures godot/tools/w26_c726_status_capture.gd).
  Before: docs/sprint-shots/c726-390x844-before.png docs/sprint-shots/c726-844x390-before.png
  After: docs/sprint-shots/c726-390x844-after.png docs/sprint-shots/c726-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 13:01 SGT.

### Cycle 727 (Dec 16) - IMPROVED: shield + chain names both
- What: same masking class as c726 - with a shield held, "SHIELD READY"
  also hid the time-critical chain window. The line now reads
  "SHIELD + CHAIN 2 / 3 - 2.4s" while both are up; chain-only and
  shield-only lines unchanged (magnet and chain never co-occur, c52).
- Verdict: improved (probe godot/tools/w26_c727_status_probe.gd: BOTH
  "SHIELD + CHAIN 2 / 3 - 3.1s", CHAIN-ONLY "CHAIN 2 / 3 - 3.1s"; captures
  godot/tools/w26_c727_status_capture.gd).
  Before: docs/sprint-shots/c727-390x844-before.png docs/sprint-shots/c727-844x390-before.png
  After: docs/sprint-shots/c727-390x844-after.png docs/sprint-shots/c727-844x390-after.png
- Validation: 8/8 targeted suites pass; last full 107/107 at 13:01 SGT.

### Cycle 728 (Dec 16) - validation wake, no [improve] commit
- Full native regression run fresh on HEAD a4e866a: 107/107 at 13:51 SGT
  (covers c723-c727). Next full due ~14:51 SGT.
- Scout note: the Meadow rendered bright at 13:05 and dark at 13:51 on the
  same script/seed - traced to persisted user:// options drift between
  sandbox runs (light quality), not a game change. No action.

### Cycle 729 (Dec 16) - IMPROVED: big scores earn a longer count-up
- What: the results count-up always ran 1.0s, so a 9000-point run spun
  0-to-final too fast to read while a 200-point run counted gently. The
  count now stays 1.0s up to 500 points and stretches to 2.0s at 5000+.
  Ordinary runs are unchanged; reduced motion still settles instantly.
- Verdict: improved (probe godot/tools/w26_c729_countdur_probe.gd: 237
  points -> 60 frames / dur 1.0 / settles "237 points"; 9000 -> 121 frames
  / dur 2.0 / settles "9000 points"). Feel/logic change; the probe is the
  evidence, no rendered pair.
- Validation: 8/8 targeted suites pass; last full 107/107 at 13:51 SGT.

### Cycle 730 (Dec 16) - make the first results frame consistent (f405378)
- What: before the first count-up tick, the results card showed zero points alongside the final distance, treats, time and breakdown. Those numbers jumped backward when the animation started. The first frame now starts them at zero together. The count-up duration and final totals are unchanged. Reduced motion still skips the count-up.
- Verdict: improved. With a 237-point result staged, the opening frame went from "0 points / 180m / 2 treats / 47s" with a 237-point breakdown to "0 points / 0m / 0 treats / 0s" with a zero breakdown. Inspected both sizes; replay: `godot/tools/w26_c730_results_open_capture.gd`.
- Evidence: [portrait before](sprint-shots/c730-390x844-before.png), [portrait after](sprint-shots/c730-390x844-after.png), [landscape before](sprint-shots/c730-844x390-before.png), [landscape after](sprint-shots/c730-844x390-after.png).
- Validation: 8/8 targeted native suites, including first-frame and settled assertions. Last full 107/107 at 13:51 SGT.

### Cycle 731 (Dec 16) - distinguish a score record from a distance record (60780b2)
- What: the live best line called both numbers new bests even when a high-scoring run was shorter than the distance record. In that case the HUD now labels the live score (displayed above) as a score record and keeps the stored distance target. No change to how records are set or saved.
- Verdict: improved. A staged 1,010-point run at 350m with prior marks of 1,000 points and 400m now reads "Score record / Best 400m" instead of "NEW BEST: 1010 - 350m". Inspected the final label at three sizes; it stays clear of Pause. Replay: `godot/tools/w26_c731_score_record_capture.gd`.
- Evidence: [portrait before](sprint-shots/c731-390x844-before.png), [portrait after](sprint-shots/c731-390x844-after.png), [landscape before](sprint-shots/c731-844x390-before.png), [landscape after](sprint-shots/c731-844x390-after.png), [320px check](sprint-shots/c731-320x568-after.png).
- Validation: 8/8 targeted native suites, including score-only and both-record HUD cases. Last full 107/107 at 13:51 SGT.

### Cycle 732 (Dec 16) - show distance-only records on the HUD (edbf0af)
- What: beating the distance record without beating the score record left the old distance pinned on the HUD. The line now shows a distance PB and retains the prior best score as the next target. Ties are unchanged; no changes to records, rules or cues.
- Verdict: improved. With a 400m previous best and a 1,000-point score target, a 950-point run at 425m now reads "Distance PB / Best 1000 pts" instead of "Best 1000 - 400m". Inspected portrait and landscape pairs and checked spacing on a 320px screen. Replay: `godot/tools/w26_c732_distance_record_capture.gd`.
- Evidence: [portrait before](sprint-shots/c732-390x844-before.png), [portrait after](sprint-shots/c732-390x844-after.png), [landscape before](sprint-shots/c732-844x390-before.png), [landscape after](sprint-shots/c732-844x390-after.png), [320px check](sprint-shots/c732-320x568-after.png).
- Validation: 8/8 targeted native suites, including distance-record and tie assertions. Last full 107/107 at 13:51 SGT.

### Cycle 733 (Dec 16) - fit results as the bonus row appears (7f1a933)
- What: the initial zeroed results frame has no bonus row, so the backing and button stack were sized for fewer lines. As the count revealed the bonuses, landscape Retry covered the last text line and the portrait backing stopped above it. Reflow when the number of rendered lines changes, not on every tick.
- Verdict: improved. Inspected the settled before/after pairs. The bonus row now fits inside the backing in both sizes, Retry no longer covers the row in landscape, and all six buttons remain visible. No changes to points, timing or menu actions. Replay: `godot/tools/w26_c733_result_layout_capture.gd`.
- Evidence: [portrait before](sprint-shots/c733-390x844-before.png), [portrait after](sprint-shots/c733-390x844-after.png), [landscape before](sprint-shots/c733-844x390-before.png), [landscape after](sprint-shots/c733-844x390-after.png).
- Validation: 8/8 targeted native suites, including a check that the backing grows to fit the settled bonus row. Last full 107/107 at 13:51 SGT.

### Cycle 734 (Dec 16) - hourly validation
- Fresh full native run on `29e103b` (through c733): 107/107 passed at 14:51 SGT. The first batch reached its wall-clock cap and resumed on the same unchanged head. No [improve] commit for the validation wake.

### Cycle 735 (Dec 16) - name a distance personal best at the finish (34bfeaa)
- What: the results card dropped the live distance record and could mention only a near miss on points. The standard endless results title now names a distance personal best when the run beats a prior distance. Score comparisons and other results details remain unchanged.
- Verdict: improved. A staged 950-point, 425m finish against prior marks of 1,000 points and 400m changed from "RUN COMPLETE" to "DISTANCE PERSONAL BEST" while keeping "only 50 pts short!". Using the title rather than appending text keeps the compact result within its existing line count, including the gold-goal case. Inspected both sizes and the combined gold case in landscape. Replay: `godot/tools/w26_c735_distance_result_capture.gd`.
- Evidence: [portrait before](sprint-shots/c735-390x844-before.png), [portrait after](sprint-shots/c735-390x844-after.png), [landscape before](sprint-shots/c735-844x390-before.png), [landscape after](sprint-shots/c735-844x390-after.png).
- Validation: 8/8 targeted suites; last full 107/107 at 14:51 SGT.

### Cycle 736 (Dec 16) - track the landing shadow during the crossing (db1a615)
- What: the scripted crossing bypassed the run loop that updated the shadow, leaving a full-size ground shadow at the top of the launch-pad hop. The crossing now uses the same landing-shadow update as ordinary jumps, independently of the shield ring. Jump timing and controls are unchanged.
- Verdict: improved. Captures at the same 4.29 height show the ground shadow scale changing from 1.00 to 0.50 and fading with height. Inspected both formats; replay: `godot/tools/w26_c736_crossing_shadow_capture.gd`.
- Evidence: [portrait before](sprint-shots/c736-390x844-before.png), [portrait after](sprint-shots/c736-390x844-after.png), [landscape before](sprint-shots/c736-844x390-before.png), [landscape after](sprint-shots/c736-844x390-after.png).
- Validation: 8/8 targeted suites, including crossing ascent and touchdown shadow checks. Last full 107/107 at 14:51 SGT.

### Cycle 737 (Dec 16) - restore locomotion after the crossing card (d254636)
- What: if a story card cut off a surviving hit, the scripted crossing inherited a reaction timer that never ticked down and the animation could stay in Idle. The crossing now drops the superseded reaction when it starts. No change to crossing movement, hit effects during runs, or the playable Sea exit.
- Verdict: improved. The probe reached the actual Lantern card 0.12 seconds after a surviving hit and accepted it. At 1.00 seconds into the crossing, before was `Idle` with 0.43 seconds left on the reaction timer; after was `Run` with zero. Replay: `godot/tools/w26_c737_crossing_pose_probe.gd`.
- Validation: targeted before/after animation-state probe and 8/8 targeted native suites. Last full 107/107 at 14:51 SGT.

### Cycle 738 (Dec 16) - hide inactive crossing buttons (30323e5)
- What: scripted bridge crossings rejected movement input but kept the Left, Jump, Slide and Right buttons visible. Hide that row only when the crossing does not accept movement. Pause stays available and the playable Sea exit keeps its controls.
- Verdict: improved. Inspected both sizes at 39% into the Meadow crossing: the four inert buttons are gone, Pause and progress remain visible, and the bottom of the bridge is clear. Replay: `godot/tools/w26_c738_crossing_controls_capture.gd`.
- Evidence: [portrait before](sprint-shots/c738-390x844-before.png), [portrait after](sprint-shots/c738-390x844-after.png), [landscape before](sprint-shots/c738-844x390-before.png), [landscape after](sprint-shots/c738-844x390-after.png).
- Validation: 10/10 targeted native suites, including ordinary movement, scripted crossing before and after Pause, and the playable Sea exit. Last full 107/107 at 14:51 SGT.

### Cycle 739 (Dec 16) - hourly validation
- Fresh full native regression on `811f0f1` (through c738): 107/107 passed at 15:52 SGT in four batches (20, 26, 31, 30). No [improve] commit for the validation wake.

### Cycle 740 (Dec 16) - describe the automatic Meadow hop (8062d79)
- What: the Meadow crossing told players to "Hop toward the Silver Moon" during the automatic hop, when Jump was unavailable. The hint now says the Moon Dew launch pad sends Mochi to the Silver Moon. No change to timing, controls, or other crossings.
- Verdict: improved. The same crossing frame reads as narration instead of an instruction. Inspected the matched compact landscape and portrait renders and checked the text fits at 320px. Replay: `godot/tools/w26_c738_crossing_controls_capture.gd`.
- Evidence: [portrait before](sprint-shots/c738-390x844-after.png), [portrait after](sprint-shots/c740-390x844-after.png), [landscape before](sprint-shots/c738-844x390-after.png), [landscape after](sprint-shots/c740-844x390-after.png), [320px check](sprint-shots/c740-320x568-after.png).
- Validation: 9/9 targeted native suites including the bridge payoff hint; last full 107/107 at 15:52 SGT.

### Cycle 741 (Dec 16) - restore the pickup score tint (575d10e)
- What: the collect-spark loop reset the HUD to white on the same frame that the score pulse painted it gold. Let the score pulse own its tint and reset it when the pulse ends or motion effects are disabled. Points, pulse duration and low-heart coloring are unchanged.
- Verdict: improved. Five frames after the same +50 pickup, HUD text went from white to gold (blue channel 1.00 to 0.71, same scale 1.087) in both inspected layouts. Reduced motion stayed neutral white and at scale 1.0. Replay: `godot/tools/w26_c741_hud_tint_capture.gd`.
- Evidence: [portrait before](sprint-shots/c741-390x844-before.png), [portrait after](sprint-shots/c741-390x844-after.png), [landscape before](sprint-shots/c741-844x390-before.png), [landscape after](sprint-shots/c741-844x390-after.png), [reduced motion](sprint-shots/c741-390x844-reduced.png).
- Validation: 8/8 targeted native suites including an active-spark and reduced-motion reset check. Last full 107/107 at 15:52 SGT.

### Cycle 742 (Dec 16) - show Meadow crossing progress in its meter (ef2c969)
- What: Meadow kept showing the full six-dew bar while the percentage described the crossing. Check for a crossing before selecting the area's normal progress measure. Dew collection and other levels are unchanged.
- Verdict: improved. At roughly two seconds into the same five-second crossing, with all six dew collected, the bar was full before and 72/180 units after, alongside the unchanged 39% label (truncated display). Inspected both layouts. Replay: `godot/tools/w26_c742_meadow_meter_capture.gd`.
- Evidence: [portrait before](sprint-shots/c742-390x844-before.png), [portrait after](sprint-shots/c742-390x844-after.png), [landscape before](sprint-shots/c742-844x390-before.png), [landscape after](sprint-shots/c742-844x390-after.png).
- Validation: 9/9 targeted native suites, including half-full checks at three dew and 50% crossing. Last full 107/107 at 15:52 SGT.

### Cycle 743 (Dec 16) - anchor the story meter below its objective (9274668)
- What: the fixed story-meter position split wrapped dialogue in portrait and floated well left of the objective in landscape. Place the meter beneath the story objective for the five bridge-piece chapters, with room for the existing dew text pulse. Other meter types keep their positions.
- Verdict: improved. The same 72-unit fill now sits in the objective backing below "BRIDGE CROSSING 39%" rather than through the quote or beside the HUD. Inspected portrait, landscape and 320px. Replay: `godot/tools/w26_c742_meadow_meter_capture.gd`.
- Evidence: [portrait before](sprint-shots/c742-390x844-after.png), [portrait after](sprint-shots/c743-390x844-after.png), [landscape before](sprint-shots/c742-844x390-after.png), [landscape after](sprint-shots/c743-844x390-after.png), [320px check](sprint-shots/c743-320x568-after.png).
- Validation: 10/10 targeted native suites, including wrapped story text, backed meter placement and pause. Last full 107/107 at 15:52 SGT.

### Cycle 744 (Dec 16) - put pickup meters beneath their countdowns (84f3e6f)
- What: the chain and magnet meter stayed at a fixed x position on wider screens, detached from the centered countdown. Anchor the full track to the status strip and allow enough space between the backed meter and the objective. Timers, warning colors and other meter types are unchanged.
- Verdict: improved. Rendered at the same 3.9s chain window in both orientations and the same 2.9s magnet window in landscape; the landscape track starts beneath the relevant countdown instead of at the far left. Replay: `godot/tools/w26_c744_pickup_meter_capture.gd` (optional `magnet` argument).
- Evidence: [portrait chain before](sprint-shots/c741-390x844-after.png), [portrait chain after](sprint-shots/c744-390x844-chain-after.png), [landscape chain before](sprint-shots/c741-844x390-after.png), [landscape chain after](sprint-shots/c744-844x390-chain-after.png), [landscape magnet before](sprint-shots/c744-844x390-magnet-before.png), [landscape magnet after](sprint-shots/c744-844x390-magnet-after.png).
- Validation: 9/9 targeted suites, including chain spacing, magnet backing and pause. Last full 107/107 at 15:52 SGT.

### Cycle 745 (Dec 16) - hourly validation
- Fresh full native regression on `0014f91` (through c744): 107/107 passed at 16:52 SGT in four batches (20, 26, 31, 30). No [improve] commit for the validation wake.

### Cycle 746 (Dec 16) - align distance meters with their goals (3e98b2b)
- What: the Daily and gold meters floated beside the HUD in landscape or above the run hint in portrait. While they are active, put them beneath their own goal captions and keep them inside the backing. Pickup timers, Chase's post-goal gap meter and scoring are unchanged.
- Verdict: improved. Daily (161/300m, 97/180 units filled) and Classic (136/250m, 5/10 treats, 90/180 units filled) retain their fill while moving immediately below their captions. Inspected both Classic orientations and Daily landscape. Replay: `godot/tools/w26_c746_distance_meter_capture.gd`.
- Evidence: [Daily landscape before](sprint-shots/c746-844x390-daily-before.png), [after](sprint-shots/c746-844x390-daily-after.png); [Classic portrait before](sprint-shots/c746-390x844-normal-before.png), [after](sprint-shots/c746-390x844-normal-after.png); [Classic landscape before](sprint-shots/c746-844x390-normal-before.png), [after](sprint-shots/c746-844x390-normal-after.png).
- Validation: 9/9 targeted suites, including half-fill and backing assertions in Daily and Classic. Last full 107/107 at 16:52 SGT.

### Cycle 747 (Dec 16) - show crossing quotes in full (5e2a105)
- What: crossing quotes inherited the intro's six-second typewriter clock even though the crossing starts with five seconds left. The quote appeared mid-sentence and the HUD shifted when the rest wrapped. Show the full quote as soon as the crossing's story strip is available; the intro still types in and higher-priority feedback is unchanged.
- Verdict: improved. A quarter-second into the same staged Meadow crossing, the strip now shows all 52 characters instead of 37. Inspected both sizes: the whole quote and progress fit without overlap. Replay: `godot/tools/w26_c747_crossing_outro_capture.gd`.
- Evidence: [portrait before](sprint-shots/c747-390x844-before.png), [portrait after](sprint-shots/c747-390x844-after.png), [landscape before](sprint-shots/c747-844x390-before.png), [landscape after](sprint-shots/c747-844x390-after.png).
- Validation: 9/9 targeted suites, including separate intro typewriter and immediate crossing-quote assertions. Last full 107/107 at 16:52 SGT.

### Cycle 748 (Dec 16) - pair Mission meters with their captions (a42d21d)
- What: move the purple gathering and survival meters from the fixed left-hand slot to just below their current objective text and extend the backing to fit. Keep the guardian HP meter in its existing slot.
- Verdict: improved. In portrait the meter no longer sits above the Mission intro, and on landscape it no longer floats to the left of the countdown. The bar widths are unchanged at 120 px for 4 of 6 mochi and 90 px with 9 seconds left (viewport logical units). Replay: `godot/tools/w26_c748_mission_meter_capture.gd`.
- Evidence: [gathering before](sprint-shots/c748-390x844-p0-before.png), [gathering after](sprint-shots/c748-390x844-p0-after.png), [survival before](sprint-shots/c748-844x390-p1-before.png), [survival after](sprint-shots/c748-844x390-p1-after.png). Inspected all four.
- Validation: 9/9 targeted suites, including meter placement, fills, and the unchanged guardian slot. Last full 107/107 at 16:52 SGT.

### Cycle 749 (Dec 16) - hourly full native regression
- At 17:53 SGT, 107/107 native suites passed on `99f20da` through cycle 748. Four foreground batches: 20/20, 26/26, 31/31 and 30/30. Checked the suite log filenames against the current root suite inventory.
- Regression only; no [improve] counted. Dec 16 remains at 87 validated changes.

### Cycle 750 (Dec 16) - retire stale gathering text at the Mission handoff (4620385)
- What: when the sixth mochi ends gathering, remove the introductory banner if it is still on screen. Keep the existing phase-shift notice, countdown, meter and timings.
- Verdict: improved. The phase-two HUD no longer asks for six mochi after they have been collected. Both rendered layouts show the same countdown and meter without the two stale lines or their backing. Replay: `godot/tools/w26_c748_mission_meter_capture.gd` with argument `1`.
- Evidence: [portrait before](sprint-shots/c750-390x844-before.png), [portrait after](sprint-shots/c750-390x844-after.png), [landscape before](sprint-shots/c750-844x390-before.png), [landscape after](sprint-shots/c750-844x390-after.png). Inspected all four.
- Validation: 9/9 targeted suites. The systems test checks the intro at launch, removal on the transition frame, and the retained phase-shift notice. Last full 107/107 at 17:53 SGT, before this text-only change.

### Cycle 751 (Dec 16) - separate health from the Chase danger cue (5671850)
- What: show Chase hearts alongside the score, leaving the last row for shadow distance and its warning. No changes to hearts, gap, warning threshold or modes outside Chase.
- Verdict: improved. At the same 5.9m gap and three hearts, the chip is 203 instead of 286 logical pixels wide. The alert is the final phrase on its own row, while all four rows retain their height and the same information. Replay: `godot/tools/w26_c751_chase_hud_capture.gd`.
- Evidence: [320x568 before](sprint-shots/c751-320x568-before.png), [320x568 after](sprint-shots/c751-320x568-after.png), [844x390 before](sprint-shots/c751-844x390-before.png), [844x390 after](sprint-shots/c751-844x390-after.png). Inspected all four.
- Validation: 11/11 targeted suites. Shadow creep test confirms the distinct rows, singular/plural hearts, and the warning on the near side of 6m only. Last full 107/107 at 17:53 SGT.

### Cycle 752 (Dec 16) - label the post-gold shadow meter (770b637)
- What: after gold, the same meter switches from progress toward gold to shadow distance. Put it below a caption that names the switch rather than leaving it unlabeled in the old fixed slot. Chain and magnet still take priority.
- Verdict: improved. At the same 14.0m gap, the 90-logical-pixel fill stays the same but is now clearly attached to SHADOW GAP in both layouts. The gold completion cue remains. Replay: `godot/tools/w26_c752_shadow_meter_capture.gd`.
- Evidence: [320x568 before](sprint-shots/c752-320x568-before.png), [320x568 after](sprint-shots/c752-320x568-after.png), [844x390 before](sprint-shots/c752-844x390-before.png), [844x390 after](sprint-shots/c752-844x390-after.png). Inspected all four.
- Validation: 12/12 targeted suites. Tested the shadow fill, position, and temporary magnet override; normal goal completion remains unchanged. Last full 107/107 at 17:53 SGT.

### Cycle 753 (Dec 16) - keep chosen accents on repeat gold clears (ba6f16b)
- What: enable gold accents on the first unlock as before. Once unlocked, repeat goal clears leave the player's accents setting alone and announce GOLD EARNED rather than announcing another unlock. The qualification and celebration are unchanged.
- Verdict: improved. The same 251m / 10-treat repeat completion used to enable gold and display another unlock. Now the goal still completes, the banner says GOLD EARNED, and the staged off setting stays off, preserving Mochi's chosen accent. Replay: `godot/tools/w26_c753_repeat_gold_capture.gd`.
- Evidence: [portrait before](sprint-shots/c753-390x844-before.png), [portrait after](sprint-shots/c753-390x844-after.png), [landscape before](sprint-shots/c753-844x390-before.png), [landscape after](sprint-shots/c753-844x390-after.png). Inspected all four.
- Validation: 13/13 targeted suites, then reran the two goal/material tests on the final banner wording (2/2). The goal test checks first unlock, repeat goal, and the persisted off setting. Last full 107/107 at 17:53 SGT.

### Cycle 754 (Dec 16) - let the result card own the finishing frame (8b19cc1)
- What: the final live update could run after the result opened, restore the pickup strip, and move the results down under Retry. Skip that live HUD refresh once the run ends. No gameplay or result copy changed.
- Verdict: improved. A reduced-motion Daily replay finishes on the same frame as a score record. Before, stray NEW BEST text returned above the result and the landscape buttons covered the result body. Now all result lines fit above Replay in landscape, and in portrait the fitted backing stays behind the result. Replay: `godot/tools/w26_c754_daily_replay_capture.gd`.
- Evidence: [portrait before](sprint-shots/c754-390x844-before.png), [portrait after](sprint-shots/c754-390x844-after.png), [landscape before](sprint-shots/c754-844x390-before.png), [landscape after](sprint-shots/c754-844x390-after.png). Inspected all four.
- Validation: 14/14 targeted suites. The Daily test carries a live cue across the real finish line and checks it cannot reappear on the result. Last full 107/107 at 17:53 SGT.

### Cycle 755 (Dec 16) - explain a successful same-day replay (d7d9b90)
- What: a successful replay now says DAILY REPLAY COMPLETE and explains that today's clear already counted. The first clear keeps its existing title and next-day note. No changes to scoring, streak credit, or stored outcomes.
- Verdict: improved. The same 300m replay with a five-day streak now distinguishes the success from a fresh Daily clear. The streak remains five, all score lines remain visible, and both layouts leave the Replay button clear. Replay: `godot/tools/w26_c754_daily_replay_capture.gd`.
- Evidence: [portrait before](sprint-shots/c755-390x844-before.png), [portrait after](sprint-shots/c755-390x844-after.png), [landscape before](sprint-shots/c755-844x390-before.png), [landscape after](sprint-shots/c755-844x390-after.png). Inspected all four.
- Validation: 14/14 targeted suites. Daily tests verify the first clear earns a day and a same-day replay does not; the Daily cue probe confirms unchanged first-clear, continued-streak and replay audio. Last full 107/107 at 17:53 SGT.

### Cycle 756 (Dec 16) - hourly full native regression
- At 18:52 SGT, 107/107 native suites passed on `e7b7cab` through cycle 755. Four foreground batches: 20/20, 26/26, 31/31 and 30/30. Logs in /tmp/c756-full; suite log filenames checked against the current root suite inventory.
- Regression only; no [improve] counted. Dec 16 remains at 93 validated changes.

### Cycle 757 (Dec 16) - fit portrait result buttons inside the screen (58678e0)
- What: constrain the portrait button column even when a mode record label needs more space. The closed picker shortens overflow with an ellipsis and keeps its arrow. The full saved label, result text and landscape sizing are unchanged.
- Verdict: improved. At 390x844 every button border and the picker arrow are visible where the right edges were cut off. At 844x390 the matching replay retains its full picker label and button layout. Both show the same 1,000 points and five-day streak. Replay: `godot/tools/w26_c754_daily_replay_capture.gd`.
- Evidence: [portrait before](sprint-shots/c756-390x844-before.png), [portrait after](sprint-shots/c756-390x844-after.png), [landscape before](sprint-shots/c756-844x390-before.png), [landscape after](sprint-shots/c756-844x390-after.png). Inspected all four.
- Validation: 8/8 focused suites covering portrait, compact and encounter layout, the Daily, pause, settings, story and systems. Last full 107/107 in cycle 756 before this layout change.

### Cycle 758 (Dec 16) - center the landscape result button column (16f0594)
- What: center the wider landscape result buttons under their score card using the actual minimum width. Keep the portrait width cap, illustrated cards and pause layout unchanged.
- Verdict: improved. In the 844x390 Daily replay the column midpoint moves from about x446 to x422, in line with the center of the score card. Button widths, captions and the result match. The 390x844 view retains the narrow layout. Replay: `godot/tools/w26_c754_daily_replay_capture.gd`.
- Evidence: [landscape before](sprint-shots/c758-844x390-before.png), [landscape after](sprint-shots/c758-844x390-after.png), [portrait before](sprint-shots/c758-390x844-before.png), [portrait after](sprint-shots/c758-390x844-after.png). Inspected all four.
- Validation: 8/8 focused suites. Last full 107/107 at 18:52 SGT.

### Cycle 759 (Dec 16) - name a new best on the Daily clear card (feb24b8)
- What: when a successful Daily clears the existing best score, name the score record in place of the duplicate goal distance. Keep the streak text and replay note. No scoring or record logic changed.
- Verdict: improved. A same-day replay with 1,000 points against a saved 900 now announces the record on the result, with the same five-day streak and no extra line. Both sizes keep Replay clear. Ordinary replays and a first run without a prior record do not announce a record. Replay: `godot/tools/w26_c759_daily_best_capture.gd`.
- Evidence: [landscape before](sprint-shots/c759-844x390-before.png), [landscape after](sprint-shots/c759-844x390-after.png), [portrait before](sprint-shots/c759-390x844-before.png), [portrait after](sprint-shots/c759-390x844-after.png). Inspected all four.
- Validation: 7/7 focused suites, including an ordinary replay and a record replay through the actual finish branch. Last full 107/107 at 18:52 SGT.

### Cycle 760 (Dec 16) - keep all three Daily picker details legible (a740f94)
- What: compact the combined Daily mode label when it includes today's clear, a best score and an active streak. No change to records, date rules, other labels or the result above it.
- Verdict: improved. In portrait the five-day streak no longer ends in an ellipsis beside a 1,000-point best and today's clear. The arrow remains visible and the replay shows the same result at both sizes. Replay: `godot/tools/w26_c759_daily_best_capture.gd`.
- Evidence: [portrait before](sprint-shots/c760-390x844-before.png), [portrait after](sprint-shots/c760-390x844-after.png), [landscape before](sprint-shots/c760-844x390-before.png), [landscape after](sprint-shots/c760-844x390-after.png). Inspected all four.
- Validation: 5/5 focused suites including browser save, Daily, stats labels and portrait layout. Last full 107/107 at 18:52 SGT.

### Cycle 761 (Dec 16) - distinguish a Daily replay ending early (ea0ffe3)
- What: if a replay ends on a hit, label it DAILY REPLAY ENDED. Say the earlier clear still counts, and keep the score record message when earned. The score row already shows the replay distance, so the note does not repeat it.
- Verdict: improved. Both rendered versions take a low-block hit at 283m with 1,000 points and a five-day streak. The new title distinguishes it from a full replay clear, the record note fits on one line instead of two, and the hazard tip and replay button remain visible. Replay: `godot/tools/w26_c761_daily_replay_hit_capture.gd`.
- Evidence: [portrait before](sprint-shots/c761-390x844-before.png), [portrait after](sprint-shots/c761-390x844-after.png), [landscape before](sprint-shots/c761-844x390-before.png), [landscape after](sprint-shots/c761-844x390-after.png). Inspected all four.
- Validation: 5/5 focused suites, covering a replay without a new record, a successful replay, a first clear and a failed first attempt. Last full 107/107 at 18:52 SGT.

### Cycle 762 (Dec 16) - name the outcome of an uncleared Daily (e8966bc)
- What: if the first Daily clear has not happened and the run ends short of goal, put DAILY NOT CLEARED above the existing hazard advice and remaining distance. Leave successful and same-day replay result titles alone.
- Verdict: improved. A low-block hit at 283m no longer announces RUN COMPLETE when nothing was cleared. Both sizes keep the 17m shortfall and Retry Daily visible, with the same score and no clear credited. Replay: `godot/tools/w26_c762_daily_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c762-390x844-before.png), [portrait after](sprint-shots/c762-390x844-after.png), [landscape before](sprint-shots/c762-844x390-before.png), [landscape after](sprint-shots/c762-844x390-after.png). Inspected all four.
- Validation: 5/5 focused suites including Daily date, result and retry checks. Last full 107/107 at 18:52 SGT.

### Cycle 763 (Dec 16) - teach the lane-change response to tall blocks (41a00dc)
- What: on a Daily run ended by a tall block, replace "Dodge tall blocks" with "Tall block: switch lanes, don't jump." No changes to collision, score, other hazards or advice in other modes.
- Verdict: improved. The tip now identifies the action to try and the one that cannot work. Both sizes show the same 283m outcome and 17m shortfall; the specific tip fits on the original line above the result and Retry. Replay: `godot/tools/w26_c763_daily_tall_capture.gd`.
- Evidence: [portrait before](sprint-shots/c763-390x844-before.png), [portrait after](sprint-shots/c763-390x844-after.png), [landscape before](sprint-shots/c763-844x390-before.png), [landscape after](sprint-shots/c763-844x390-after.png). Inspected all four.
- Validation: full native 107/107 at 19:54 SGT (batches 20/20, 26/26, 31/31, 30/30; checked the lists against the current suite inventory). The stats-in-play test drives a tall-block hit and asserts the specific tip. This is the 100th validated improvement on Dec 16.

### Cycle 764 (Dec 16) - extend tall-block advice to Classic (55ae2f4)
- What: on a tall-block hit, Easy, Normal and Hard now explain to switch lanes and not jump, matching Daily. No gameplay logic, scoring or other hazard advice changed.
- Verdict: improved. In both rendered Normal runs, the more useful instruction fits in the same single line and Retry stays in place. The recorded outcome remains 1,000 points at 283m. Reproduce with `godot/tools/w26_c764_classic_tall_capture.gd`.
- Evidence: [portrait before](sprint-shots/c764-390x844-before.png), [portrait after](sprint-shots/c764-390x844-after.png), [landscape before](sprint-shots/c764-844x390-before.png), [landscape after](sprint-shots/c764-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. The stats-in-play suite drives a tall hit in all three Classic difficulties and checks advice and Retry, plus existing Daily coverage. Last full suite: 107/107 at 19:54 SGT.

### Cycle 765 (Dec 16) - name the overhead arch without relying on color (31ce741)
- What: after an overhead-arch hit in Classic or Daily, identify the obstacle by shape and explain to stay low and slide. No gameplay logic, collision, color or other advice changed.
- Verdict: improved. The instruction is usable without distinguishing colors. Both rendered Normal runs retain a single line of advice, the 1,000-point 283m result and the original Retry placement. Replay: `godot/tools/w26_c765_classic_arch_capture.gd`.
- Evidence: [portrait before](sprint-shots/c765-390x844-before.png), [portrait after](sprint-shots/c765-390x844-after.png), [landscape before](sprint-shots/c765-844x390-before.png), [landscape after](sprint-shots/c765-844x390-after.png). Inspected all four.
- Validation: 4/4 focused suites. Stats-in-play exercises an arch hit and checks the new instruction in Normal and Daily. Last full native 107/107 at 19:54 SGT.

### Cycle 766 (Dec 16) - tell players when to jump over a low block (4f40970)
- What: Classic and Daily low-block results now tell players to jump as the block gets close. This clarifies the timing without changing the jump, hit window or collision logic.
- Verdict: improved. Both before/after Daily results show 283m and 1,000 points, 17m short. The note adds when to act while fitting on the same line, with Retry in the same place. Replay: `godot/tools/w26_c766_daily_low_capture.gd`.
- Evidence: [portrait before](sprint-shots/c766-390x844-before.png), [portrait after](sprint-shots/c766-390x844-after.png), [landscape before](sprint-shots/c766-844x390-before.png), [landscape after](sprint-shots/c766-844x390-after.png). Inspected all four.
- Validation: 4/4 focused suites. Stats-in-play now checks the advice from a low-block hit on a same-day replay, keeping today's clear and Replay Daily. Last full native 107/107 at 19:54 SGT.

### Cycle 767 (Dec 16) - show the missing Gold requirement on results (852e47d)
- What: when a Classic or Chase run completes either Gold requirement but not the other, results show the outstanding treats or meters beside the existing record and score breakdown. Both-missed and Gold-earned results keep their prior wording. No changes to eligibility, scoring or unlocks.
- Verdict: improved. In both rendered Normal runs, 1,000 points at 283m with 9 treats now explains "Gold: 1 treat short". The result backing grows to fit the note and the full controls remain visible. Replay: `godot/tools/w26_c767_gold_miss_capture.gd`.
- Evidence: [portrait before](sprint-shots/c767-390x844-before.png), [portrait after](sprint-shots/c767-390x844-after.png), [landscape before](sprint-shots/c767-844x390-before.png), [landscape after](sprint-shots/c767-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. Stats-in-play checks one treat, multiple treats, 1m remaining and neither leg complete, and preserves the score record. Last full native 107/107 at 19:54 SGT.

### Cycle 768 (Dec 16) - credit a Daily score record without implying a clear (7d86c6a)
- What: an attempt short of the first clear now shows the new Daily best score when earned, separate from the goal outcome. No change to scoring, saving, clear credit or streaks.
- Verdict: improved. The staged run beats 900 with 1,000 points while ending at 283m. Both inspected sizes make both outcomes legible: 17m short and a new score record. Retry still fits and reads RETRY DAILY, not Replay. Replay the capture with `godot/tools/w26_c768_daily_miss_pb_capture.gd`.
- Evidence: [portrait before](sprint-shots/c768-390x844-before.png), [portrait after](sprint-shots/c768-390x844-after.png), [landscape before](sprint-shots/c768-844x390-before.png), [landscape after](sprint-shots/c768-844x390-after.png). Inspected all four.
- Validation: full native 107/107 by 20:45 SGT (20/20, 26/26, 31/31, 30/30, lists matched current suite inventory). Stats-in-play asserts the record and shortfall coexist after an actual hit before the first clear and Retry remains available.

### Cycle 769 (Dec 16) - make near-best point margins accurate (387f9cd)
- What: use "1 point short" (or plural "points") on the results card. Limit the near-best note to actual margins within 10%; rounding down the old cutoff could call wider misses close. No scoring, rewards or PB conditions changed.
- Verdict: improved. In both inspected Normal layouts, 1,000 versus 1,001 now reads "1 point short" rather than "only 1 pts short". Retry and the separate 1m Gold shortfall are still visible. Replay with `godot/tools/w26_c769_one_point_capture.gd`.
- Evidence: [portrait before](sprint-shots/c769-390x844-before.png), [portrait after](sprint-shots/c769-390x844-after.png), [landscape before](sprint-shots/c769-844x390-before.png), [landscape after](sprint-shots/c769-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. Stats-in-play checks one point, an exact 10% miss and a miss previously misclassified by rounding. Last full native 107/107 at 20:45 SGT.

### Cycle 770 (Dec 16) - acknowledge a tied score record (d30b4bb)
- What: the shared best-score line says when a run matches a positive prior record. A tie still does not count as a new personal best or trigger its flash. Daily's dedicated notes remain unchanged.
- Verdict: improved. The same Normal run ties 1,000 points at 249m. The new "Best 1000 - matched!" fits on the record line in both sizes, without shifting the Gold shortfall, breakdown or Retry. Replay with `godot/tools/w26_c770_tied_score_capture.gd`.
- Evidence: [portrait before](sprint-shots/c770-390x844-before.png), [portrait after](sprint-shots/c770-390x844-after.png), [landscape before](sprint-shots/c770-844x390-before.png), [landscape after](sprint-shots/c770-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. Stats-in-play verifies a positive tie is acknowledged without a false record and a zero-score first run does not count as a tie. Last full native 107/107 at 20:45 SGT.

### Cycle 771 (Dec 16) - name the selected Classic difficulty in Retry (8893cbb)
- What: the button reads RETRY CHILL, RETRY CLASSIC or RETRY RUSH, matching the selected mode and the existing convention for Chase, Mission and Daily. The action still starts a fresh run of the same mode.
- Verdict: improved. The 1,000-point Rush result now makes its destination clear on the primary button itself. Both sizes retain the same card, control placement and full label. Replay with `godot/tools/w26_c771_rush_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c771-390x844-before.png), [portrait after](sprint-shots/c771-390x844-after.png), [landscape before](sprint-shots/c771-844x390-before.png), [landscape after](sprint-shots/c771-844x390-after.png). Inspected all four.
- Validation: 5/5 focused native suites. The stats-in-play test activates all three buttons and checks the mode resumes correctly. Daily and session proxies still pass. Last full native 107/107 at 20:45 SGT.

### Cycle 772 (Dec 16) - distinguish the finished mode from the next one (9c48e97)
- What: standard Chill, Classic, Rush and Chase results name the mode that actually finished. The result title stays with that run even if the player selects another mode for the next run. Existing distance-record titles and other modes keep their behavior.
- Verdict: improved. Selecting Chill after the same 1,000-point Rush run now shows RUSH RUN COMPLETE above START CHILL, so the past result cannot be mistaken for the pending mode. Both inspected sizes keep the entire card and controls in place. Capture: `godot/tools/w26_c772_result_mode_capture.gd`.
- Evidence: [portrait before](sprint-shots/c772-390x844-before.png), [portrait after](sprint-shots/c772-390x844-after.png), [landscape before](sprint-shots/c772-844x390-before.png), [landscape after](sprint-shots/c772-844x390-after.png). Inspected all four.
- Validation: full native 107/107 by 21:25 SGT (20/20, 26/26, 31/31, 30/30, exact current inventory). A stale string assertion for c769's near-best wording was updated without weakening its check. Stats-in-play checks the Rush-to-Chill selection and ordinary Classic-family titles.

### Cycle 773 (Dec 16) - name the mode on a distance record (c6a7cac)
- What: the distance-record result names the finished mode in Chill, Classic, Rush and Chase. The same prior-distance comparison still decides eligibility and the score record stays separate.
- Verdict: improved. A 249m Rush record still reads RUSH DISTANCE RECORD after selecting Chill for the next game, instead of asking players to infer which mode the prior result belongs to. The title and controls fit in both inspected sizes. Capture: `godot/tools/w26_c773_distance_mode_capture.gd`.
- Evidence: [portrait before](sprint-shots/c773-390x844-before.png), [portrait after](sprint-shots/c773-390x844-after.png), [landscape before](sprint-shots/c773-844x390-before.png), [landscape after](sprint-shots/c773-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites, including game feel's Classic distance record with a separate close miss on score. Last full 107/107 at 21:25 SGT.

### Cycle 774 (Dec 16) - distinguish points from collected treats (31d0f0e)
- What: the score breakdown labels the base sources as distance points and treat points. The separate result row still shows the pickup count, and bonus breakdown and scoring are unchanged.
- Verdict: improved. On the 249m Rush result, "Treats: 500 pts" can no longer be confused with 500 pickups when the main row shows 10 actual treats. Both new labels fit on one line in both sizes, with Retry in the same place. Capture: `godot/tools/w26_c774_score_sources_capture.gd`.
- Evidence: [portrait before](sprint-shots/c774-390x844-before.png), [portrait after](sprint-shots/c774-390x844-after.png), [landscape before](sprint-shots/c774-844x390-before.png), [landscape after](sprint-shots/c774-844x390-after.png). Inspected all four.
- Validation: 4/4 focused suites. The count-up still adds up at first paint, mid-flight and at rest; near-miss and starlight breakdowns retain their exact bonus values. Last full native 107/107 at 21:25 SGT.

### Cycle 775 (Dec 16) - mark the points earned from each bonus (6f21453)
- What: the bonus breakdown uses a positive amount for each source, like the live feedback, with the same separators as the points row above. Zero bonus sources stay hidden. No reward or scoring changes.
- Verdict: improved. Both inspected sizes show +45 chain, +40 jump and +30 near miss as additions without changing the 1,000-point total. The bonus line fits, and Retry stays in place. Both landscape versions already clip the lower edge of the Browser Stats button on this dense result; the bonus line does not change the clip. Capture: `godot/tools/w26_c775_bonus_sources_capture.gd`.
- Evidence: [portrait before](sprint-shots/c775-390x844-before.png), [portrait after](sprint-shots/c775-390x844-after.png), [landscape before](sprint-shots/c775-844x390-before.png), [landscape after](sprint-shots/c775-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. The count-up totals still add up; separate tests pin near-miss, chain, jump and starlight breakdowns. Last full 107/107 at 21:25 SGT.

### Cycle 776 (Dec 16) - keep Browser Stats fully visible below a dense result (07baca4)
- What: on a compact result that is about to overflow, reduce the gaps between buttons before taking space from the card or the buttons. Portrait and other layouts use the normal spacing.
- Verdict: improved. At 844x390 on the staged Rush result, the Browser Stats button bottom moves from 505 to 490 on the 500-unit logical viewport. The gap drops from 4 to 1, and the Stats target stays 44 units tall. The text and Retry are unchanged; the 390x844 version stays at 4-unit gaps. Capture: `godot/tools/w26_c776_dense_controls_capture.gd`.
- Evidence: [portrait before](sprint-shots/c776-390x844-before.png), [portrait after](sprint-shots/c776-390x844-after.png), [landscape before](sprint-shots/c776-844x390-before.png), [landscape after](sprint-shots/c776-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. The dense result test checks the bottom margin, both touch-target sizes, and default gap restoration on portrait resize. Last full native 107/107 at 21:25 SGT.

### Cycle 777 (Dec 16) - keep the animated breakdown equal to the score (4ba82ce)
- What: round the cumulative tally of the displayed treat points and bonuses, then assign the remainder to distance. Independent rounding could briefly put more points in the breakdown than in the headline. This only affects the animated display, not the earned totals, stored values, or duration.
- Verdict: improved. `godot/tools/w26_c777_countup_rounding_probe.gd` stepped three fixtures through 3,123 sampled ticks. Before, two ticks overcounted by one (first visible headline 2 versus source total 3). After, zero ticks disagree and all three settled breakdowns still match their original calculated values. Run with `--baseline` on the previous implementation to print its discrepancies.
- Validation: full native 107/107 by 22:16 SGT (20/20, 26/26, 31/31, 30/30; inventory matched exactly), including the result count-up assertions. The standalone measurement, not a still image, is the decisive proof for the transient numeric mismatch.

### Cycle 778 (Dec 16) - make the Mission finale summary fit (8680ac1)
- What: the Mission result already says MISSION COMPLETE, so its next line now gives the two finale outcomes: Guardian calmed and starlight caught. The stored full Mission outcome, score and completion count are unchanged.
- Verdict: improved. The 1,070-point, seven-starlight example fits on one summary line. In portrait, the starlight bonus no longer runs under Retry. In landscape the Stats button bottom ends at 490 instead of 512 in a 500-unit logical viewport. Capture: `godot/tools/w26_c778_mission_summary_capture.gd`.
- Evidence: [portrait before](sprint-shots/c778-390x844-before.png), [portrait after](sprint-shots/c778-390x844-after.png), [landscape before](sprint-shots/c778-844x390-before.png), [landscape after](sprint-shots/c778-844x390-after.png). Inspected all four.
- Validation: 4/4 focused suites, including the full Mission combat-to-finale flow and unchanged stored outcome in Pearl Key. Last full native 107/107 at 22:16 SGT.

### Cycle 779 (Dec 16) - fit the Mission retry advice on one line (c2511ac)
- What: remove the repeated failure description beneath MISSION FAILED. Keep phase-specific advice for the mochi field, frost crossing and Guardian, and keep the separate eclipse-ring jump cue. Stored outcomes, completion and scoring are unchanged.
- Verdict: improved. The staged 1,000-point eclipse-ring result now puts the timed jump advice on one line instead of two. Portrait gains space above Retry; in landscape the Stats button ends at 483 rather than 490 of 500 logical units, and the standard button gaps fit. Capture: `godot/tools/w26_c779_mission_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c779-390x844-before.png), [portrait after](sprint-shots/c779-390x844-after.png), [landscape before](sprint-shots/c779-844x390-before.png), [landscape after](sprint-shots/c779-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. Stats-in-play drives a fatal hit for each of the three phases and the eclipse ring, and checks Retry and the preserved outcome. Last full native 107/107 at 22:16 SGT.

### Cycle 780 (Dec 16) - fit the Chase last-heart explanation (df73233)
- What: a Chase run that ends on the last heart says "Out of hearts. Hits draw the shadow closer." Being caught by the shadow still has its separate tip. The stored outcome, score and shadow behavior are unchanged.
- Verdict: improved. With 1,000 points and a Gold shortfall, the one-line tip leaves the portrait bonus line unobstructed. In landscape it brings the Stats button bottom from 512 to 490 in a 500-unit logical viewport, keeping all controls visible. Capture: `godot/tools/w26_c780_chase_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c780-390x844-before.png), [portrait after](sprint-shots/c780-390x844-after.png), [landscape before](sprint-shots/c780-844x390-before.png), [landscape after](sprint-shots/c780-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. Stats-in-play exercises a last-heart Chase hit and the distinct caught-by-shadow result. Last full native 107/107 at 22:16 SGT.

### Cycle 781 (Dec 16) - give wrapped portrait results room above Retry (78b46ea)
- What: reserve room for the measured result lines in the regular, noncompact layout, adjusting the button column when the summary would overlap it. Keep the usual spacing and button positions for ordinary cards. No result data or controls changed.
- Verdict: improved. At 390x844, the staged long Chase result wraps to nine lines and previously put the last word "miss" under Retry. Retry now starts at y=386 instead of 365 and the whole bonus line is visible above it. A shorter 1,000-point result stays at y=365. Capture: `godot/tools/w26_c781_portrait_overflow_capture.gd` (add `normal` after the output path for the short fixture).
- Evidence: [dense before](sprint-shots/c781-390x844-dense-before.png), [dense after](sprint-shots/c781-390x844-dense-after.png), [ordinary before](sprint-shots/c781-390x844-normal-before.png), [ordinary after](sprint-shots/c781-390x844-normal-after.png). Inspected all four. The large score is staged layout data, not a human playthrough.
- Validation: 4/4 focused native suites. Stats-in-play asserts the wrapped case stays clear of Retry, the short logical viewport still fits, and the normal portrait layout retains its anchors. Last full native 107/107 at 22:16 SGT.

### Cycle 782 (Dec 16) - use landscape width to keep score details together (41eea2f)
- What: on wide, short result screens, expand the text card only as needed to fit its lines, with a 470-unit maximum. This uses spare horizontal space rather than wrapping bonus names and pushing controls down. Portrait retains its original text width.
- Verdict: improved. The previously rendered 1,070-point Mission result (c778) wraps the word "starlight" onto its own line at 844x390. The new 366-unit card fits all four bonus amounts and labels on one line; Stats finishes at 483 instead of 490 in the 500-unit logical viewport. Capture: `godot/tools/w26_c782_landscape_result_capture.gd`.
- Evidence: [landscape before](sprint-shots/c782-844x390-before.png), [landscape after](sprint-shots/c782-844x390-after.png). Both inspected. Stats-in-play checks the width cap, bottom margin and restoration on portrait resize.
- Validation: full native 107/107 at 23:21 SGT, after resuming two interrupted batches and updating the Eclipse Rings suite's stale c779 advice-text assertion. Inventory matched exactly. This completed five minutes after the 23:16 hourly checkpoint; no new change pushed until all suites passed.

### Cycle 783 (Dec 16) - keep results duration together at a wrap (7bbcbd1)
- What: the duration in the results row is one unbroken value, including during the count-up. Time units, saved seconds and other screens are unchanged.
- Verdict: improved. In a staged long Chase result, portrait used to show "4h" at the end of one line with "11m" stranded on the next. Now "4h 11m" wraps together, with no extra line or moved button. The landscape value stays on the same line as the other stats. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd`.
- Evidence: [portrait before](sprint-shots/c783-390x844-before.png), [portrait after](sprint-shots/c783-390x844-after.png), [landscape before](sprint-shots/c783-844x390-before.png), [landscape after](sprint-shots/c783-844x390-after.png). Inspected all four.
- Validation: 3/3 focused suites covering the long portrait fixture, the animated time counter and portrait framing. Last full native 107/107 at 23:21 SGT.

### Cycle 784 (Dec 16) - keep each bonus amount and its label together (7853f59)
- What: each score bonus is one unbroken group on the results card. The breakdown can still wrap between groups; the score and underlying bonus values are unchanged.
- Verdict: improved. Portrait previously left the word "miss" on a separate line of the staged long Chase result. Now "+15735 near miss" wraps together, without moving Retry. Landscape still fits all three groups on one line. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd` (reused unchanged).
- Evidence: [portrait before](sprint-shots/c784-390x844-before.png), [portrait after](sprint-shots/c784-390x844-after.png), [landscape before](sprint-shots/c784-844x390-before.png), [landscape after](sprint-shots/c784-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites, plus the count-up probe still found zero mismatches across 3,123 sampled ticks after accounting for nonbreaking spaces. Last full native 107/107 at 23:21 SGT.

### Cycle 785 (Dec 16) - group large numbers on the results headline (ae1be29)
- What: add thousands separators to headline points, meters and treats on results, including count-up frames. The underlying numbers and saved records are unchanged; values under 1,000 and the separate breakdown retain their prior format.
- Verdict: improved. The staged Chase headline now reads 254,123 points / 54,321m / 1,432 treats in both orientations. It gains no lines and moves no controls compared with the same rendering without separators. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd` (reused).
- Evidence: [portrait before](sprint-shots/c785-390x844-before.png), [portrait after](sprint-shots/c785-390x844-after.png), [landscape before](sprint-shots/c785-844x390-before.png), [landscape after](sprint-shots/c785-844x390-after.png). Inspected all four.
- Validation: 3/3 focused native suites, including the large headline, multiple separator groups and count-up settling on 9,000 points. Last full 107/107 at 23:21 SGT.

### Cycle 786 (Dec 16) - make large score comparisons easy to read (72abfe2)
- What: the results card now formats the personal best and near-best point margin with the same digit grouping as the headline. Scoring, stored results and the close-miss cutoff are unchanged.
- Verdict: improved. Both Chase renders match the headline's 254,123 with "Best 254,123" beneath it instead of switching formats. No wrapping or control placement changes. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd` (reused).
- Evidence: [portrait before](sprint-shots/c786-390x844-before.png), [portrait after](sprint-shots/c786-390x844-after.png), [landscape before](sprint-shots/c786-844x390-before.png), [landscape after](sprint-shots/c786-844x390-after.png). Inspected all four.
- Validation: 3/3 focused native suites. Stats-in-play also checks a 25,000-point target with a 1,100-point shortfall, a tie and the singular one-point case. Last full native 107/107 at 23:21 SGT.

### Cycle 787 (Dec 17) - group high values throughout the score breakdown (bfea582)
- What: apply the results headline's digit grouping to the distance and treat points and each bonus. Actual values, their count-up and stored records are unchanged.
- Verdict: improved. The same staged Chase result now reads 115,743 distance points, 71,600 treat points and grouped bonus amounts. Both portrait and landscape keep their existing line counts and control placement. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd` (reused).
- Evidence: [portrait before](sprint-shots/c787-390x844-before.png), [portrait after](sprint-shots/c787-390x844-after.png), [landscape before](sprint-shots/c787-844x390-before.png), [landscape after](sprint-shots/c787-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites covering grouped values, numeric count-up totals, near misses and starlight. Last full native 107/107 at 23:21 SGT on Dec 16.

### Cycle 788 (Dec 17) - format mode-picker records like the results card (ca3712c)
- What: where the picker shows a best score, group its digits the same way as on the results card. Existing streak, Gold, Mission and Story status labels retain their meaning; saved values are unchanged.
- Verdict: improved. In the staged Chase result, the picker now says "CHASE - best 254,123", matching the card above. Both inspected layouts fit the whole label, without shifting the buttons. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd` (reused).
- Evidence: [portrait before](sprint-shots/c788-390x844-before.png), [portrait after](sprint-shots/c788-390x844-after.png), [landscape before](sprint-shots/c788-844x390-before.png), [landscape after](sprint-shots/c788-844x390-after.png). Inspected all four.
- Validation: full native 107/107 at 00:19 SGT (20/20, 26/26, 31/31, 30/30; exact inventory). Stats-in-play asserts the grouped Chase label and the Daily and browser-save suites cover restored picker status.

### Cycle 789 (Dec 17) - group the totals on Classic and Chase pause cards (9694683)
- What: group the digits in the pause summary's score, meters and treats for Classic difficulties and Chase. The live HUD, Gold progress, other modes and actual totals are unchanged.
- Verdict: improved. In both staged Chase renders, the pause card shows 254,123 points, 54,321m and 1,432 treats on the same line, with shadow gap, hearts and Resume still in place. Capture: `godot/tools/w26_c789_pause_metrics_capture.gd`.
- Evidence: [portrait before](sprint-shots/c789-390x844-before.png), [portrait after](sprint-shots/c789-390x844-after.png), [landscape before](sprint-shots/c789-844x390-before.png), [landscape after](sprint-shots/c789-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. Stats-in-play opens the Chase pause card, checks all three values, then resumes and checks the unchanged result data. Last full 107/107 at 00:19 SGT.

### Cycle 790 (Dec 17) - group large values on the live HUD (ca66ce9)
- What: the Classic, Daily and Chase live counters group digits for score, distance, treat count and applicable record values. Timer units, record comparisons and gameplay data are unchanged.
- Verdict: improved. Both inspected Chase HUDs show 254,123 points and 54,321m, matching the results and pause display. With 1,432 treats and one heart the chip stays above the progress strip and clear of Pause. Capture: `godot/tools/w26_c790_live_metrics_capture.gd` (staged high counters, not a playthrough).
- Evidence: [portrait before](sprint-shots/c790-390x844-before.png), [portrait after](sprint-shots/c790-390x844-after.png), [landscape before](sprint-shots/c790-844x390-before.png), [landscape after](sprint-shots/c790-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. HUD telemetry checks grouping and clearance across four window sizes and both compact settings. Game Feel checks score-only, distance-only, joint and tied record cases. Last full 107/107 at 00:19 SGT.

### Cycle 791 (Dec 17) - make long live timers read in hours (bb996a9)
- What: live timers display hours once a run reaches 60 minutes, keeping minutes and seconds visible. Shorter runs retain their exact format. Actual elapsed time, stored values and the result timer are unchanged.
- Verdict: improved. Both staged Chase HUDs now show 4h 11m 40s instead of 251m 40s, on the same line with all nearby controls clear. Capture: `godot/tools/w26_c790_live_metrics_capture.gd` (reused).
- Evidence: [portrait before](sprint-shots/c791-390x844-before.png), [portrait after](sprint-shots/c791-390x844-after.png), [landscape before](sprint-shots/c791-844x390-before.png), [landscape after](sprint-shots/c791-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites. HUD telemetry checks the exact 59s/60s and 3599s/3600s transitions and keeps checking seconds after an hour. Last full native 107/107 at 00:19 SGT.

### Cycle 792 (Dec 17) - carry exact seconds onto long-run results (f48b203)
- What: use the precise live timer format during the results count-up and on the final card. A long run keeps its seconds instead of truncating them at the hour threshold. Short runs and saved values are unchanged.
- Verdict: improved. Both staged Chase results now show 4h 11m 40s instead of 4h 11m. The duration still stays together and the controls remain in place. Capture: `godot/tools/w26_c783_duration_wrap_capture.gd` (reused).
- Evidence: [portrait before](sprint-shots/c792-390x844-before.png), [portrait after](sprint-shots/c792-390x844-after.png), [landscape before](sprint-shots/c792-844x390-before.png), [landscape after](sprint-shots/c792-844x390-after.png). Inspected all four.
- Validation: 3/3 focused native suites covering the hour-long result, the timed count-up and the exact timer boundaries. Last full native 107/107 at 00:19 SGT.

### Cycle 793 (Dec 17) - teach the two opening Chase actions (cdcd81b)
- What: the Chase opening explicitly tells players to grab treats to push the shadow back and to slide under overhead arches. It no longer asks them to infer the treat mechanic from "collect light" or identify arches by color. The mechanics are unchanged.
- Verdict: improved. Each instruction fits on one line at 390x844 and 844x390, with Gold progress and the touch controls in their original places. Capture: `godot/tools/w26_c793_chase_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c793-390x844-before.png), [portrait after](sprint-shots/c793-390x844-after.png), [landscape before](sprint-shots/c793-844x390-before.png), [landscape after](sprint-shots/c793-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites, including the new Chase intro check and shadow HUD behavior. Last full native 107/107 at 00:19 SGT.

### Cycle 794 (Dec 17) - teach lane changes and quick magnet pickups at Classic start (6980982)
- What: the three Classic modes now tell players to switch lanes for tall blocks and to grab three treats quickly to trigger a magnet. The mechanics are unchanged.
- Verdict: improved. Both instructions fit at 390x844 and 844x390, with Gold progress and the touch controls in their original places. Capture: `godot/tools/w26_c794_classic_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c794-390x844-before.png), [portrait after](sprint-shots/c794-390x844-after.png), [landscape before](sprint-shots/c794-844x390-before.png), [landscape after](sprint-shots/c794-844x390-after.png). Inspected all four.
- Validation: full native 107/107 at 01:17 SGT (20 + 26 + 31 + 30). Includes a new launch-hint check across all three Classic modes.

### Cycle 795 (Dec 17) - explain how to reach the next Mission phases (c03876c)
- What: the Mission opening now explains that collecting six mochi gets the player to the Frost Moon and staying alive brings out the guardian. The mechanics are unchanged.
- Verdict: improved. Each instruction has its own complete line in both orientations, replacing the mid-sentence wrap. The gathering counter, backing and controls remain in the same places. Capture: `godot/tools/w26_c795_mission_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c795-390x844-before.png), [portrait after](sprint-shots/c795-390x844-after.png), [landscape before](sprint-shots/c795-844x390-before.png), [landscape after](sprint-shots/c795-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites, including Mission launch and the gathering-to-survival transition. Last full native 107/107 at 01:17 SGT.

### Cycle 796 (Dec 17) - explain how to keep the shadow back in Shadow Comet (908fa25)
- What: the Shadow Comet chapter opens by explicitly linking light pickups to pushing the shadow back and hits to bringing it closer. No gameplay changes.
- Verdict: improved. Two short lines make the two effects distinct. The story quote, Eclipse Key progress and controls remain readable in both orientations. Capture: `godot/tools/w26_c796_story_chase_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c796-390x844-before.png), [portrait after](sprint-shots/c796-390x844-after.png), [landscape before](sprint-shots/c796-844x390-before.png), [landscape after](sprint-shots/c796-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites including a new Shadow Comet opening assertion and the full campaign simulation. Last full native 107/107 at 01:17 SGT.

### Cycle 797 (Dec 17) - teach lane alignment and shield timing at the Palace (d91f490)
- What: the Palace opening keeps the Eclipse Key explanation and now tells the player to match the Guardian's lane and fire only when its shield opens. No gameplay changes.
- Verdict: improved. The two complete lines replace a wrapped explanation without growing the banner in either orientation. The story quote, shield status and FIRE button remain visible. Capture: `godot/tools/w26_c797_palace_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c797-390x844-before.png), [portrait after](sprint-shots/c797-390x844-after.png), [landscape before](sprint-shots/c797-844x390-before.png), [landscape after](sprint-shots/c797-844x390-after.png). Inspected all four.
- Validation: 5/5 focused native suites, including the new Palace hint assertion, the simulated campaign, and unchanged Story and Mission Guardian HP. Last full native 107/107 at 01:17 SGT.

### Cycle 798 (Dec 17) - teach lane changes for bees in the first Story chapter (d4be91b)
- What: the first Story chapter hint now says to jump the bales and switch lanes to dodge the bees, instead of the vague "dodge". No gameplay changes.
- Verdict: improved. Two complete lines replace an awkward mid-phrase wrap in both orientations, with the dew counter and controls unchanged. Capture: `godot/tools/w26_c798_story_dew_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c798-390x844-before.png), [portrait after](sprint-shots/c798-390x844-after.png), [landscape before](sprint-shots/c798-844x390-before.png), [landscape after](sprint-shots/c798-844x390-after.png). Inspected all four.
- Validation: full native 107/107 at 02:17 SGT (20 + 26 + 31 + 30), including a new first-chapter hint assertion.

### Cycle 799 (Dec 17) - teach lane changes for tall blocks in Silver Dunes (c1cc93a)
- What: the Silver Dunes hint now also says to switch lanes around tall blocks, which this chapter spawns but never explained. No gameplay changes.
- Verdict: improved. A second complete line fits in both orientations with the path meter and controls unchanged. Capture: `godot/tools/w26_c799_story_silver_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c799-390x844-before.png), [portrait after](sprint-shots/c799-390x844-after.png), [landscape before](sprint-shots/c799-844x390-before.png), [landscape after](sprint-shots/c799-844x390-after.png). Inspected all four.
- Validation: 3/3 focused native suites with a new Silver Dunes hint assertion. Last full native 107/107 at 02:17 SGT.

### Cycle 800 (Dec 17) - teach low-block jumps in Cinnamon Grove (b3864fb)
- What: the Cinnamon Grove hint now also says to jump low blocks, alongside sliding under branches. No gameplay changes.
- Verdict: improved after one rework. The first wording wrapped to three lines and pushed the path meter past its backing, so it was dropped. The final text keeps the same height in both orientations, with the backing, path meter and controls in place. Capture: `godot/tools/w26_c800_story_cinnamon_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c800-390x844-before.png), [portrait after](sprint-shots/c800-390x844-after.png), [landscape before](sprint-shots/c800-844x390-before.png), [landscape after](sprint-shots/c800-844x390-after.png). Inspected all four, plus the rejected first wording.
- Validation: 3/3 focused native suites with a new Cinnamon Grove hint assertion. Last full native 107/107 at 02:17 SGT.

### Cycle 801 (Dec 17) - teach dodge controls in the fresh Daily opening (b8c42bc)
- What: the first Daily opening of the day names the 300m goal and tells players to jump low blocks and switch lanes for tall ones, matching Classic. Text only, no gameplay changes.
- Verdict: improved. Two complete lines replace a wrapped sentence at the same banner height in both orientations, with the Daily progress line and controls unchanged. Capture: `godot/tools/w26_c801_daily_opening_capture.gd`.
- Evidence: [portrait before](sprint-shots/c801-390x844-before.png), [portrait after](sprint-shots/c801-390x844-after.png), [landscape before](sprint-shots/c801-844x390-before.png), [landscape after](sprint-shots/c801-844x390-after.png). Inspected all four.
- Validation: 3/3 focused native suites (Daily ritual, stats in play with a new opening assertion, HUD telemetry). Last full native 107/107 at 02:17 SGT.

### Cycle 802 (Dec 17) - name the hazards at the Mission Frost Moon (8e1dbf8)
- What: when Mission moves from gathering to the Frost Moon, a four-second banner says to slide under arches and jump low blocks. Before, the text area was simply emptied while new hazards arrived. Text and banner timer only; spawn and hazard logic are untouched.
- Verdict: improved. Both lines fit under THE SKY SHIFTS in both orientations, the countdown meter stays visible and the banner clears itself. Capture: `godot/tools/w26_c802_frost_opening_capture.gd` (the capture holds the opening desert palette because it freezes the frame loop right after the transition).
- Evidence: [portrait before](sprint-shots/c802-390x844-before.png), [portrait after](sprint-shots/c802-390x844-after.png), [landscape before](sprint-shots/c802-844x390-before.png), [landscape after](sprint-shots/c802-844x390-after.png). Inspected all four.
- Validation: 10 focused native suites passed (Mission transition in test_systems with new assertions for text, timer and clearing, campaign, stats in play, HUD telemetry, Guardian feedback and HUD, Eclipse Key, how to play, session proxies). One earlier test_systems run timed out when the new assertion advanced 4.1s in a single frame; the step was changed to a small banner-timer step and it passes. Full native run due next cycle (last 107/107 at 02:17 SGT).

### Cycle 803 (Dec 17) - teach lane matching and shield timing when the Mission guardian wakes (2f58605)
- What: when the Mission guardian wakes, a five-second banner says to match its lane and fire when the shield opens, the same lesson the Story Palace gives. Text and banner timer only.
- Verdict: improved. The line fits under THE GUARDIAN WAKES in both orientations with the shield cue, Guardian HP and FIRE button in place. Capture: `godot/tools/w26_c803_guardian_wake_capture.gd`. The capture jumps straight to the wake, so its "before" frame still carries the opening Mission hint; in play that area was empty.
- Evidence: [portrait before](sprint-shots/c803-390x844-before.png), [portrait after](sprint-shots/c803-390x844-after.png), [landscape before](sprint-shots/c803-844x390-before.png), [landscape after](sprint-shots/c803-844x390-after.png). Inspected all four.
- Validation: full native 107/107 at 03:10 SGT, with a new Mission wake assertion in test_systems.
- Correction to cycle 800: the full run caught test_moon_names failing because cycle 800 and 799-era hint edits dropped the "Cinnamon Moon" name the suite requires in the hint. The name was restored in a separate [sprint] commit ("Cinnamon Moon: slide under branches. / Jump low blocks. Help the firefly."), rendered at 390x844 in [portrait](sprint-shots/c800fix-390x844-after.png) and [landscape](sprint-shots/c800fix-844x390-after.png). Cycle 800 still counts as improved on its final wording; the focused suites run that cycle did not include test_moon_names, so hint edits now get that suite too.

### Cycle 804 (Dec 17) - name the real hazards on the Shadow Comet retry card (dac9a73)
- What: after losing all hearts in Shadow Comet, the retry card said to "dodge the comet strikes", a hazard that does not exist. It now lists the real ones: jump low blocks, switch lanes for tall ones, slide under arches, and treats push the shadow back. Text only.
- Verdict: improved. The card grows by one line in portrait and stays two lines in landscape. The Retry button and menu stay in place and nothing overlaps. Capture: `godot/tools/w26_c804_comet_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c804-390x844-before.png), [portrait after](sprint-shots/c804-390x844-after.png), [landscape before](sprint-shots/c804-844x390-before.png), [landscape after](sprint-shots/c804-844x390-after.png). Inspected all four.
- Validation: 4/4 focused native suites (stats in play with a new retry assertion, campaign, story voice, moon names). Last full native 107/107 at 03:09 SGT.

### Cycle 805 (Dec 17) - give Storm Sea its own retry advice (9b63369)
- What: losing all hearts in Storm Sea told players to "jump the collapsing bridge", but that level spawns waves and lightning arches. The card now says "Jump the waves. Slide under lightning arches." A bridge hit still gets the bridge advice on any level. Text only.
- Verdict: improved. The advice matches the chapter's hint and hazards; the card wraps to two lines in both orientations with Retry and the menu unmoved. Capture: `godot/tools/w26_c805_storm_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c805-390x844-before.png), [portrait after](sprint-shots/c805-390x844-after.png), [landscape before](sprint-shots/c805-844x390-before.png), [landscape after](sprint-shots/c805-844x390-after.png). Inspected all four.
- Validation: 6 focused native suites passed (stats in play with new Storm Sea and bridge assertions, systems, Eclipse Key, campaign, story voice, moon names). One first run of the new Storm Sea assertion failed because it banned the word "bridge", which the card legitimately contains in "bridge pieces safe"; the assertion now bans "collapsing". Last full native 107/107 at 03:09 SGT.

### Cycle 806 (Dec 17) - match retry advice to the first three Story chapters (44fe885)
- What: chapters 1 to 3 shared a generic retry line ("jump low hazards, dodge tall ones, slide under arches") that named hazards the chapter never spawns, for example tall blocks and arches in the Cinnamon Grove. Each now names its own: bales and bees, low and tall blocks, branches and low blocks. Text only.
- Verdict: improved. The Cinnamon Grove card is shorter and matches its hint, with Retry and the menu unmoved in both orientations. Capture: `godot/tools/w26_c806_grove_retry_capture.gd` (the Grove is the rendered example; chapters 1 and 2 are asserted in the test).
- Evidence: [portrait before](sprint-shots/c806-390x844-before.png), [portrait after](sprint-shots/c806-390x844-after.png), [landscape before](sprint-shots/c806-844x390-before.png), [landscape after](sprint-shots/c806-844x390-after.png). Inspected all four.
- Validation: 2/2 focused native suites (stats in play with new assertions for chapters 1 to 3, campaign). Last full native 107/107 at 03:09 SGT.

### Cycle 807 (Dec 17) - name the fix for the hazard that ended a Chase run (5a01a0d)
- What: the Chase result only said hits draw the shadow closer. Classic and Daily already name the fix for the hazard that ended the run. Chase now adds the same line for arches, low blocks, tall blocks and the collapsing bridge. Result text only; saved history outcome text is unchanged.
- Verdict: improved. The card gains one line and the backing, Retry button and menu move down with it in both orientations, with no overlap. Capture: `godot/tools/w26_c807_chase_result_capture.gd`.
- Evidence: [portrait before](sprint-shots/c807-390x844-before.png), [portrait after](sprint-shots/c807-390x844-after.png), [landscape before](sprint-shots/c807-844x390-before.png), [landscape after](sprint-shots/c807-844x390-after.png). Inspected all four.
- Validation: 2/2 focused native suites (stats in play with a Chase hazard assertion and the unchanged history outcome check, campaign). Last full native 107/107 at 03:09 SGT; the next is due by 04:09.

### Cycle 808 (Dec 17) - name low blocks in the Mission Frost Moon failure advice (466dbf1)
- What: the Frost Moon spawns arches and low blocks, but the failure card and its summary named only arches. Both now include jumping low blocks. Text only; the opening banner from cycle 802 already said both.
- Verdict: improved. The card matches the hazards and the banner. In portrait the last word wraps to its own line, which is a cosmetic orphan, but the card, Retry and menu stay aligned; landscape stays on one line. Capture: `godot/tools/w26_c808_frost_fail_capture.gd`.
- Evidence: [portrait before](sprint-shots/c808-390x844-before.png), [portrait after](sprint-shots/c808-390x844-after.png), [landscape before](sprint-shots/c808-844x390-before.png), [landscape after](sprint-shots/c808-844x390-after.png). Inspected all four.
- Validation: full native 107/107 at 04:09 SGT (20 + 26 + 31 + 30), including the updated Mission failure assertion in stats in play.

### Cycle 809 (Dec 17) - remind players to fire on the Palace retry card (66c40f8)
- What: the Palace retry card covered dodging bolts and rings but never said how to hurt the Guardian. It now ends with "Fire when the shield opens." Text only.
- Verdict: improved. The card gains one line in portrait and wraps to the same two text lines in landscape, with Retry and the menu unmoved and the backing covering the text. Capture: `godot/tools/w26_c809_palace_retry_capture.gd`.
- Evidence: [portrait before](sprint-shots/c809-390x844-before.png), [portrait after](sprint-shots/c809-390x844-after.png), [landscape before](sprint-shots/c809-844x390-before.png), [landscape after](sprint-shots/c809-844x390-after.png). Inspected all four.
- Validation: 3/3 focused native suites (stats in play with a new Palace assertion, Eclipse Key, campaign). Last full native 107/107 at 04:08 SGT.

### Cycle 810 (Dec 17) - keep the dodge reminder on the Daily replay opening (dd5c758)
- What: the Daily replay opening ("Already cleared today. Replay the same 300m route.") wrapped mid-sentence and dropped the dodge reminder the fresh Daily opening got in cycle 801. It now reads "Cleared today. Replay the same 300m route." plus the jump and lane-switch reminder. Text only.
- Verdict: improved. Two complete lines replace a wrapped sentence at the same banner height in both orientations, with the Daily progress line and controls unchanged. Capture: `godot/tools/w26_c810_daily_replay_capture.gd`. The visual check was delayed about nine minutes because the image reader was briefly unavailable; nothing was committed until all four renders were inspected.
- Evidence: [portrait before](sprint-shots/c810-390x844-before.png), [portrait after](sprint-shots/c810-390x844-after.png), [landscape before](sprint-shots/c810-844x390-before.png), [landscape after](sprint-shots/c810-844x390-after.png). Inspected the composite of all four.
- Validation: 2/2 focused native suites (stats in play with a new replay assertion, Daily ritual). Last full native 107/107 at 04:08 SGT.

### Cycle 811 (Dec 17) - name the hazard on every surviving hit notice (2f281d9)
- What: a hit that costs a heart but not the run named only rings and bolts ("RING HIT: -1 HEART (2 LEFT)"). Every other hazard just said "-1 HEART - 2 LEFT". The notice now names tall blocks, low blocks, arches and the bridge too, so players learn what hit them before the next one. Text only.
- Verdict: improved. "TALL BLOCK HIT: -1 HEART (2 LEFT)" fits the status strip in both orientations and replaces the unnamed text. Capture: `godot/tools/w26_c811_hit_name_capture.gd`.
- Evidence: [portrait before](sprint-shots/c811-390x844-before.png), [portrait after](sprint-shots/c811-390x844-after.png), [landscape before](sprint-shots/c811-844x390-before.png), [landscape after](sprint-shots/c811-844x390-after.png). Inspected the composite of all four.
- Validation: 4/4 focused native suites (stats in play with new tall, low and arch assertions, Eclipse rings, Guardian in-flight HUD with its unchanged ring and bolt text, HUD telemetry). Last full native 107/107 at 04:08 SGT; next due by 05:08.

### Hourly regression (Dec 17, 05:09 SGT)
- Full native 107/107 at 05:09 SGT (20 + 26 + 31 + 30) on `300d798`, covering cycles 809 to 811. No improvement this wake: the shield-save and shield-ready notices were considered for hazard names, but several suites and probes assert their exact text, so the change was dropped rather than forced. Dec 17 count stays at 25, ahead of the 21 expected by 05:09.

### Cycle 812 (Dec 17) - explain the hit notices in How to Play (8239d52)
- What: cycle 811 made surviving-hit notices name the hazard ("TALL BLOCK HIT: -1 HEART (2 LEFT)"). READ THE TRACK now says so: "A hit notice names what hit you." Help text only.
- Verdict: improved. The sentence sits in its own line in the track section at 390x844 and 844x390, the popup still scrolls to its Close button and nothing is clipped. Capture: `godot/tools/w26_c812_help_track_capture.gd` (scrolled to the end of the popup).
- Evidence: [portrait before](sprint-shots/c812-390x844-before.png), [portrait after](sprint-shots/c812-390x844-after.png), [landscape before](sprint-shots/c812-844x390-before.png), [landscape after](sprint-shots/c812-844x390-after.png). Inspected the composite of all four. The first capture run did not scroll the popup, so it was re-run and the first renders were discarded.
- Validation: native How to Play suite (all section, key, fit and focus checks) passes. Last full native 107/107 at 05:08 SGT.

### Cycle 813 (Dec 17) - announce the last mochi in Mission (0242046)
- What: collecting the fifth of six mochi now shows "ONE MORE MOCHI!" in the status strip for 1.6 seconds, the same kind of nudge Classic gives for the third treat of a chain. It is text only, so it also reaches reduced-motion players. It does not replace the treat-shower notice. No counts or phase timing change.
- Verdict: improved. The strip reads "ONE MORE MOCHI!" in place of a stale "GO!" in both orientations, with the counter, meter and backing unchanged. Capture: `godot/tools/w26_c813_last_mochi_capture.gd`.
- Evidence: [portrait before](sprint-shots/c813-390x844-before.png), [portrait after](sprint-shots/c813-390x844-after.png), [landscape before](sprint-shots/c813-844x390-before.png), [landscape after](sprint-shots/c813-844x390-after.png). Inspected the composite of all four.
- Validation: 3/3 focused native suites (systems with a new fifth-mochi assertion, HUD telemetry, game feel). Last full native 107/107 at 05:08 SGT.

### Cycle 814 (Dec 17) - announce the last dew drop in the first Story chapter (d7a5ea3)
- What: collecting the fifth of six dew drops shows "ONE MORE DEW!" in the status strip for 1.6 seconds, matching the Mission mochi notice from cycle 813. Text only, so reduced-motion players get it. No counts or story timing change.
- Verdict: improved. The strip reads "ONE MORE DEW!" in place of a stale "GO!" in both orientations, with the dew counter, meter and backing unchanged. Capture: `godot/tools/w26_c814_last_dew_capture.gd`.
- Evidence: [portrait before](sprint-shots/c814-390x844-before.png), [portrait after](sprint-shots/c814-390x844-after.png), [landscape before](sprint-shots/c814-844x390-before.png), [landscape after](sprint-shots/c814-844x390-after.png). Inspected the composite of all four.
- Validation: 4/4 focused native suites (systems with a new fifth-dew assertion, story voice, campaign, HUD telemetry). Last full native 107/107 at 05:08 SGT; next due by 06:08.

### Cycle 815 (Dec 17) - announce the halfway point of timed Story chapters (ef09153)
- What: chapters 2 to 5 end when a timer reaches the piece, with only a percentage on screen. Each now shows "HALFWAY TO THE <PIECE>" once, 1.8 seconds, at half the existing chapter time. It is text only, fires once per attempt and uses no random numbers or timing changes.
- Verdict: improved. The status strip reads "HALFWAY TO THE CINNAMON BLOSSOM" in place of a stale "GO!" in both orientations, with the path meter and backing unchanged. Capture: `godot/tools/w26_c815_path_half_capture.gd`.
- Evidence: [portrait before](sprint-shots/c815-390x844-before.png), [portrait after](sprint-shots/c815-390x844-after.png), [landscape before](sprint-shots/c815-844x390-before.png), [landscape after](sprint-shots/c815-844x390-after.png). Inspected the composite of all four.
- Validation: full native 107/107 at 05:51 SGT (20 + 26 + 31 + 30), run because the change sits in the main loop. Story voice has new assertions for before, at and after the midpoint.

### Cycle 816 (Dec 17) - announce the halfway point of the Daily ritual (ee57aa9)
- What: the Daily run now shows "HALFWAY TO 300m" once, for 1.8 seconds, at 150m, the same notice Story chapters got in cycle 815. Text only, no timing or spawn changes.
- Verdict: improved. The strip reads "HALFWAY TO 300m" in place of a stale "GO!" in both orientations, with the progress line and meter in place. The capture freezes the opening banner on screen, which in real play has cleared by 150m, so the landscape frame looks tighter than play will. Capture: `godot/tools/w26_c816_daily_half_capture.gd`.
- Evidence: [portrait before](sprint-shots/c816-390x844-before.png), [portrait after](sprint-shots/c816-390x844-after.png), [landscape before](sprint-shots/c816-844x390-before.png), [landscape after](sprint-shots/c816-844x390-after.png). Inspected the composite of all four.
- Validation: 6 focused native suites passed (stats in play with new before, at and once-only assertions, Daily ritual, HUD telemetry, game feel, systems, session proxies). Last full native 107/107 at 05:51 SGT.

### Cycle 817 (Dec 17) - name the Mission hazards in How to Play (ec0e72a)
- What: the Mission line in How to Play named only the three phases. It now says what each phase asks for: jump low blocks while gathering, slide under arches and jump low blocks on the frost moon, matching the in-run banners and retry cards. Help text only.
- Verdict: improved. The longer line wraps inside the popup at 390x844 and 844x390 with nothing clipped, and the popup still scrolls to its Close button. Capture: `godot/tools/w26_c817_help_modes_capture.gd` (scrolled to the modes section).
- Evidence: [portrait before](sprint-shots/c817-390x844-before.png), [portrait after](sprint-shots/c817-390x844-after.png), [landscape before](sprint-shots/c817-844x390-before.png), [landscape after](sprint-shots/c817-844x390-after.png). Inspected the composite of all four.
- Validation: native How to Play suite passes (sections, keys, fit and focus checks). Last full native 107/107 at 05:51 SGT.

### Cycle 818 (Dec 17) - mention the halfway callout in the Story help (4dc14d1)
- What: the Story help line about path progress now also says the chapters call out the halfway point, matching cycle 815. Help text only.
- Verdict: improved. The added clause wraps inside the popup at 390x844 and 844x390 with nothing clipped and the popup still scrolls to Close. Capture: `godot/tools/w26_c818_help_story_capture.gd` (scrolled to the story section).
- Evidence: [portrait before](sprint-shots/c818-390x844-before.png), [portrait after](sprint-shots/c818-390x844-after.png), [landscape before](sprint-shots/c818-844x390-before.png), [landscape after](sprint-shots/c818-844x390-after.png). Inspected the composite of all four.
- Validation: native How to Play suite passes. Last full native 107/107 at 05:51 SGT; next due by 06:51.

### Cycle 819 (Dec 17) - announce the halfway point of the Mission frost crossing (9463282)
- What: the Mission frost crossing is an 18-second timer with only a countdown number. It now shows "HALFWAY TO THE GUARDIAN" once, for 1.8 seconds, at 9 seconds, matching the Story and Daily halfway notices. Text only, no timing change.
- Verdict: improved. The strip reads "HALFWAY TO THE GUARDIAN" in place of a stale "GO!" in both orientations, with the countdown and meter unchanged. The capture freezes the opening banner on screen, which in real play has already cleared (the frost banner lasts 4 seconds). Capture: `godot/tools/w26_c819_frost_half_capture.gd` (first run did not reach the frost phase and was discarded).
- Evidence: [portrait before](sprint-shots/c819-390x844-before.png), [portrait after](sprint-shots/c819-390x844-after.png), [landscape before](sprint-shots/c819-844x390-before.png), [landscape after](sprint-shots/c819-844x390-after.png). Inspected the composite of all four.
- Validation: full native 107/107 at 06:30 SGT (20 + 26 + 31 + 30), run because the change sits in the Mission loop. Systems has new assertions for before, at and once-only.

### Cycle 820 (Dec 17) - fit the pause backing to a short pause summary in portrait (78014e5)
- What: in portrait, a two-line pause summary (Mission before the guardian, for example) sat on a backing sized for four lines, leaving a dark empty block under the text. The backing now shrinks to the actual text height when it is shorter. It never grows, so longer summaries keep their existing backing. Layout only.
- Verdict: improved. The Mission pause backing hugs its two lines at 390x844. At 844x390 it is unchanged. The four-line Chase pause still fills its backing with nothing clipped. Capture: `godot/tools/w26_c820_pause_capture.gd` (Mission) and `godot/tools/w26_c820b_pause_chase_capture.gd` (four-line check).
- Evidence: [portrait before](sprint-shots/c820-390x844-before.png), [portrait after](sprint-shots/c820-390x844-after.png), [landscape before](sprint-shots/c820-844x390-before.png), [landscape after](sprint-shots/c820-844x390-after.png), [Chase pause portrait](sprint-shots/c820-chase-390x844-after.png). Inspected the composites.
- Validation: full native 107/107 at 06:40 SGT (20 + 26 + 31 + 30), run because the change is in the layout pass. Nine layout, HUD and pause suites also passed individually first.

### Cycle 821 (Dec 17) - fill the opening card frame with its illustration (5f3340b)
- What: the opening illustration kept its 3:2 aspect inside a frame of a different shape, so a dark band showed inside the gold border (about 14 px on the right in portrait and landscape). It now covers the frame, trimming a few percent off the top and bottom instead. The art file, frame, ribbon and layout positions are unchanged. This is a presentation-only change to a menu card; the art direction itself is not touched.
- Verdict: improved. The illustration meets the gold border on all four sides at 390x844 and 844x390. The bridge, moon, hut and Mochi stay fully in view and the MOON FESTIVAL ribbon sits on the same spot. Capture: `godot/tools/w26_c821_menu_capture.gd`.
- Evidence: [portrait before](sprint-shots/c821-390x844-before.png), [portrait after](sprint-shots/c821-390x844-after.png), [landscape before](sprint-shots/c821-844x390-before.png), [landscape after](sprint-shots/c821-844x390-after.png). Inspected the composite of all four.
- Validation: 5/5 focused native suites (opening card, festival dressing, port, portrait framing, compact moon layout). Last full native 107/107 at 06:40 SGT; next due by 07:40.

### Cycle 822 (Dec 17) - mention the halfway notice in Daily help (a448355)
- What: the Daily ritual fires a "HALFWAY TO THE OFFERING" notice at 150m, but the How to Play Daily line only said "Reach 300m to clear the ritual and grow a day streak." It now adds "A notice marks the halfway point." so first-time Daily players know the encouragement is coming. Text-only, one line.
- Verdict: improved. The line renders inside the help panel in portrait and landscape with no wrap or overflow problems (panel scroll grew 971 to 985 px and still fits the scroll view). Capture: `godot/tools/w26_c817_help_modes_capture.gd` (existing help-modes capture, reused).
- Evidence: [portrait before](sprint-shots/c822-390x844-before.png), [portrait after](sprint-shots/c822-390x844-after.png), [landscape before](sprint-shots/c822-844x390-before.png), [landscape after](sprint-shots/c822-844x390-after.png). Inspected the composite of all four.
- Validation: 4/4 focused native suites (how-to-play, moon names, stats in play, systems). Last full native 107/107 at 06:40 SGT; next due by 07:40.

### Cycle 823 (Dec 17) - announce the third dew drop as the Meadow halfway point (99a8b7c)
- What: the timed Story chapters call out "HALFWAY TO THE <piece>" (c815), Daily calls its halfway (c816) and the Mission frost crossing calls its own (c819), but the Meadow's count-based dew gathering only spoke at five of six drops ("ONE MORE DEW!"). The third of six dew drops now sets the status strip to "HALFWAY TO THE MOON DEW VIAL" for 1.8s, matching the timed chapters' wording. Display-only pickup feedback; no balance, spawn or timing changes, and the TREAT SHOWER guard (treats_this_frame < 3) is preserved.
- Verdict: improved. Probe: dew=2 plus one orb pickup sets dew=3; before, the strip stayed "GO!"; after, it reads "HALFWAY TO THE MOON DEW VIAL" (capture prints `HALF dew=3 status=...`). The rendered strip fits the longer text at 390x844 and 844x390 with no overflow. Capture: `godot/tools/w26_c823_dew_half_capture.gd` (derived from c814's last-dew capture).
- Evidence: [portrait before](sprint-shots/c823-390x844-before.png), [portrait after](sprint-shots/c823-390x844-after.png), [landscape before](sprint-shots/c823-844x390-before.png), [landscape after](sprint-shots/c823-844x390-after.png). Inspected the composite of all four.
- Validation: 9/9 focused native suites (daily ritual, game feel, near miss, ring exposure, shadow creep, star storm, stats in play, story voice, systems), then full native 107/107 at 07:18 SGT (four batches, 20+26+31+30).

### Cycle 824 (Dec 17) - announce the third mochi as the Mission halfway point (45d54a6)
- What: the Mission frost crossing calls its midpoint ("HALFWAY TO THE GUARDIAN", c819) and phase two ends on "ONE MORE MOCHI!" at five of six, but the mochi gathering phase said nothing at three of six. The third mochi now sets the status strip to "HALFWAY TO THE FROST MOON" for 1.8s, named after the destination the gathering unlocks. Display-only pickup feedback; no balance or timing changes, TREAT SHOWER guard preserved.
- Verdict: improved. Probe: mission_cores=2 plus one orb pickup sets cores=3; before, the strip stayed "GO!"; after, it reads "HALFWAY TO THE FROST MOON" (capture prints `HALF cores=3 status=...`). The rendered strip fits at 390x844 and 844x390. Capture: `godot/tools/w26_c824_mochi_half_capture.gd` (derived from c813's last-mochi capture).
- Evidence: [portrait before](sprint-shots/c824-390x844-before.png), [portrait after](sprint-shots/c824-390x844-after.png), [landscape before](sprint-shots/c824-844x390-before.png), [landscape after](sprint-shots/c824-844x390-after.png). Inspected the composite of all four.
- Validation: 9/9 focused native suites (daily ritual, game feel, near miss, ring exposure, shadow creep, star storm, stats in play, story voice, systems). Last full native 107/107 at 07:18 SGT; next due by 08:18.

### Cycle 825 (Dec 17) - mention the Mission halfway notices in How to Play (5b5cb75)
- What: Mission gained two halfway notices (frost crossing c819, mochi gathering c824) but the How to Play Mission line only listed the phases. It now ends "Notices mark both halfway points.", mirroring the Daily help line (c822). Text-only, one line.
- Verdict: improved. The line renders inside the help panel in portrait and landscape with no wrap or overflow problems (panel scroll grew 985 to 999 px and still fits the scroll view). Capture: `godot/tools/w26_c817_help_modes_capture.gd` (existing help-modes capture, reused).
- Evidence: [portrait before](sprint-shots/c825-390x844-before.png), [portrait after](sprint-shots/c825-390x844-after.png), [landscape before](sprint-shots/c825-844x390-before.png), [landscape after](sprint-shots/c825-844x390-after.png). Inspected the composite of all four.
- Validation: 5/5 focused native suites (how-to-play, moon names, stats in play, systems, story voice). Last full native 107/107 at 07:18 SGT; next due by 08:18.

### Cycle 826 (Dec 17) - frame the firefly and turtle vignettes above the beat panel in landscape (3576fd1)
- What: at a story beat, the 3D vignette and its caption ("TRAPPED FIREFLY" on Cinnamon Grove, "SLEEPY MOON-TURTLE" on Storm Sea) were projected to screen center, where the beat panel sits on any wide (landscape) screen - the caption was fully hidden behind the buttons. The Shadow Comet already raised its landscape framing (the y*0.37 arrangement); the firefly and turtle encounters now project higher too (0.37 / 0.30 of height, chosen so each caption clears the beat text box) whenever the aspect is wider than 1.4. Portrait framing is untouched.
- Verdict: improved. Landscape after frames show both captions in the clear band above the panel, with each vignette peeking above the choice button; portrait renders are pixel-identical to before (0.29 and 24 differing pixels, noise level). Captures: `godot/tools/w26_c826_firefly_capture.gd`, `godot/tools/w26_c826_turtle_capture.gd`.
- Evidence: [firefly portrait before](sprint-shots/c826-390x844-before.png), [firefly portrait after](sprint-shots/c826-390x844-after.png), [firefly landscape before](sprint-shots/c826-844x390-before.png), [firefly landscape after](sprint-shots/c826-844x390-after.png), [turtle portrait before](sprint-shots/c826-turtle-390x844-before.png), [turtle portrait after](sprint-shots/c826-turtle-390x844-after.png), [turtle landscape before](sprint-shots/c826-turtle-844x390-before.png), [turtle landscape after](sprint-shots/c826-turtle-844x390-after.png). Inspected composites of all eight plus close-up crops of both landscape captions.
- Validation: 10/10 focused native suites (encounter layout, grove witness, kindness art, opening card, sea turtle, shadow offer, compact moon layout, w24 portrait framing, story voice, systems). Last full native 107/107 at 07:18 SGT; next due by 08:18.

### Cycle 827 (Dec 17) - frame the Shadow Comet vignette above the beat panel in phone landscape (955a32d)
- What: c826 raised the firefly/turtle encounters above the beat panel on wide screens, but the Shadow Comet's own landscape arrangement only ran on tall desktop windows (size.y >= 600). On a phone held sideways (e.g. 844x390) the "A SHADOW, ALONE" caption stayed hidden behind the panel. The raise now also covers level 4 at phone-landscape heights (project at 0.40 of height), while the desktop path keeps its existing arrangement. Portrait untouched.
- Verdict: improved. The landscape after frame shows the caption in the clear band under the beat text with the shadow's silhouette peeking above the choice button; portrait is pixel-identical to before (21 differing pixels, noise level). Capture: `godot/tools/w26_c827_shadow_capture.gd`.
- Evidence: [portrait before](sprint-shots/c827-390x844-before.png), [portrait after](sprint-shots/c827-390x844-after.png), [landscape before](sprint-shots/c827-844x390-before.png), [landscape after](sprint-shots/c827-844x390-after.png). Inspected the landscape composite and the portrait pair.
- Validation: 9/9 focused native suites (encounter layout, shadow offer, grove witness, kindness art, sea turtle, compact moon layout, w24 portrait framing, story voice, systems). Last full native 107/107 at 07:18 SGT; next due by 08:18.

### Cycle 828 (Dec 17) - lift the desktop encounter captions clear of the beat text box (6c3f4d0)
- What: c826/c827 raised the firefly, turtle and shadow vignettes above the beat panel on phone-landscape heights, which works there, but on desktop landscape (e.g. 1280x720) the raised 3D captions landed dimmed inside the beat text box. Now the vignette raise applies only below 600px height; on desktop the vignette stays centered and only the caption lifts to the clear band between the text box and the choice button (0.43 of height, mirroring the Comet's existing desktop caption move). Phone portrait and landscape renders verified unchanged against the c826/827 states (pixel diffs at noise level, <=0.07%).
- Verdict: improved. Desktop after frames show "TRAPPED FIREFLY" and "SLEEPY MOON-TURTLE" crisp and undimmed above the choice button, with each vignette visible just behind; phone frames unchanged. Captures: `godot/tools/w26_c826_firefly_capture.gd`, `godot/tools/w26_c826_turtle_capture.gd` at 1280x720.
- Evidence: [firefly desktop before](sprint-shots/c828-firefly-1280x720-before.png), [firefly desktop after](sprint-shots/c828-firefly-1280x720-after.png), [turtle desktop before](sprint-shots/c828-turtle-1280x720-before.png), [turtle desktop after](sprint-shots/c828-turtle-1280x720-after.png). Inspected full frames and crops of the caption bands.
- Validation: 9/9 focused native suites (encounter layout, shadow offer, grove witness, kindness art, sea turtle, compact moon layout, w24 portrait framing, story voice, systems). Last full native 107/107 at 07:18 SGT; next due by 08:18.

### Cycle 829 (Dec 17) - say every Story chapter calls out its halfway point in How to Play (3df6a96)
- What: the Story help read "Dunes through Comet show path progress and call out the halfway point", which went stale when the Meadow gained its own halfway callout (c823). It now reads "Every chapter shows its progress and calls out the halfway point." Text-only, one sentence.
- Verdict: improved. The sentence wraps cleanly in the STORY AND SAVES section at 390x844 and 844x390; panel scroll unchanged at 999px. Capture: `godot/tools/w26_c829_help_story_capture.gd` (help panel scrolled to the Story section).
- Evidence: [portrait before](sprint-shots/c829-390x844-before.png), [portrait after](sprint-shots/c829-390x844-after.png), [landscape before](sprint-shots/c829-844x390-before.png), [landscape after](sprint-shots/c829-844x390-after.png). Inspected the composite of all four.
- Validation: 5/5 focused native suites (how-to-play, moon names, stats in play, systems, story voice). Full native 107/107 at 08:09 SGT (four batches, 20+26+31+30); next due by 09:09.

### Cycle 830 (Dec 17) - open the Palace chapter with its corrected lights line (307aa7f)
- What: the Story chapter 5 opening banner overwrote LEVEL_HINTS[5] with the Eclipse Key tutorial, so the palace line ("Five lights open the palace. FIRE when the shield falls.") was dead text, and its count predated the guardian's 3 HP. The banner now leads with the corrected "Three lights open the palace." ahead of the unchanged tutorial lines, matching the live Guardian 3 / 3 HUD.
- Verdict: improved. The three-line banner wraps cleanly at 390x844 and 844x390 in the capture; the shield cue stays legible under it. Capture: `godot/tools/w26_c830_hint_capture.gd` (story level 5 opening).
- Evidence: [portrait before](sprint-shots/c830-390x844-before.png), [portrait after](sprint-shots/c830-390x844-after.png), [landscape before](sprint-shots/c830-844x390-before.png), [landscape after](sprint-shots/c830-844x390-after.png). Inspected portrait and landscape composites.
- Validation: 9/9 focused native suites (pearl key, moon names, story voice, guardian aim/feedback/inflight-hud/pickups, opening card, campaign). Full native 107/107 at 08:38 SGT (four batches, 20+26+31+30); next due by 09:38.

### Cycle 831 (Dec 17) - give the Meadow chapter-clear beat its moon-dew vial vignette (6af3499)
- What: the Meadow's chapter-clear beat was the only early chapter beat with no vignette (show_story_encounter returned early for levels 0 and 1); chapters 3-5 show authored scenes with captions. Added the filled vial the beat words celebrate: transparent glass body, glowing dew sphere inside, cork on top, FULL MOON DEW VIAL caption. layout_encounter now gives level 0 the same phone-landscape raise (0.37) and desktop caption lift (0.43) as the firefly/turtle.
- Verdict: improved. On desktop (1280x720) the vial reads clearly between the beat text and the TAKE MOON DEW VIAL button (cork, glass, glowing dew). On phone portrait/landscape the caption shows in the same position as the accepted TRAPPED FIREFLY pattern; the vial sits behind the panel there exactly like the firefly vignette does. First render had an opaque glass that hid the dew; reworked to transparent glass before committing.
- Evidence: [portrait before](sprint-shots/c831-390x844-before.png), [portrait after](sprint-shots/c831-390x844-after.png), [landscape before](sprint-shots/c831-844x390-before.png), [landscape after](sprint-shots/c831-844x390-after.png), [desktop after](sprint-shots/c831-1280x720-after.png). Inspected all plus a 200% zoom of the desktop vial. Capture: `godot/tools/w26_c831_dew_capture.gd`.
- Validation: 9/9 focused native suites (opening card, kindness art, grove witness, encounter layout, reunion scene, sea turtle, shadow offer, campaign, festival dressing). Full native 107/107 at 08:56 SGT (four batches, 20+26+31+30); next due by 09:56.
- Note: the Silver Dunes beat (level 1, lantern) still has no vignette - candidate for a future cycle.

### Cycle 832 (Dec 17) - give the Dunes chapter-clear beat its silver lantern vignette (4744428)
- What: after the Meadow vial (c831), the Dunes beat was the last early chapter with text only. Added Chang'e's silver lantern: a warm glowing globe in a silvery frame (caps and handle ring), SILVER LANTERN caption, and the same phone-landscape raise (0.37) and desktop caption lift (0.43) as the other vignettes.
- Verdict: improved. On desktop (1280x720) the lantern reads clearly between the beat text and the LIFT SILVER LANTERN button (cap, glowing globe, base). Phone portrait/landscape match the accepted TRAPPED FIREFLY pattern (caption above the panel, vignette body behind it).
- Evidence: [portrait before](sprint-shots/c832-390x844-before.png), [portrait after](sprint-shots/c832-390x844-after.png), [landscape before](sprint-shots/c832-844x390-before.png), [landscape after](sprint-shots/c832-844x390-after.png), [desktop after](sprint-shots/c832-1280x720-after.png). Inspected all plus a 200% zoom of the desktop lantern. Capture: `godot/tools/w26_c832_lantern_capture.gd`.
- Validation: 9/9 focused native suites (opening card, kindness art, grove witness, encounter layout, reunion scene, sea turtle, shadow offer, campaign, festival dressing). Full native 107/107 at 09:07 SGT (four batches, 20+26+31+30); next due by 10:07.

### Cycle 833 (Dec 17) - give the 100m distance marks text parity in reduced motion and light mode (3cf0bb0)
- What: the 100m distance marks were a feel-gated pop with no chime and no text, so reduced-motion and light-mode players got no word on a milestone until 500m. c604 gave the big 500m marks text parity ("a feel-gated pop and a chime leave reduced-motion players no word on the milestone"); the same gap sat on the small marks. They now set the same pickup feedback line ("100m", "200m", ...) as the big marks' "500m!".
- Verdict: improved (measured). Probe `godot/tools/w26_c833_mark_probe.gd`: reduced motion 100m -> "100m" with feedback time set; reduced motion 500m -> "500m!" (unchanged); light mode 320m -> "300m"; full motion 400m -> "400m". 5/5 PASS.
- Also surveyed clean this cycle (no defect, no commit): Chase mid-run HUD and gold strip at 390x844 + 844x390; Cinnamon Grove mid-run; Storm Sea mid-run; mode dropdown popup with long best labels at both sizes; gold-goal strip states; retry advice map; magnet threshold text.
- Validation: 7/7 focused native suites (game feel, near miss, stats in play, systems, daily ritual, campaign, moon names). Full native 107/107 at 09:07 SGT; next due by 10:07.

### Cycle 834 (Dec 17) - give shield pickups text parity in reduced motion and light mode (7c52745)
- What: the shield pickup popped "SHIELD UP" (or "SHIELD HELD" for a spare, c102) only through a feel-gated score pop, so reduced-motion and light-mode players got no word that a shield was picked up. The pickup now also sets the pickup feedback line, the same parity c604/c833 gave the distance marks.
- Verdict: improved (measured). Probe `godot/tools/w26_c834_shield_probe.gd`: reduced motion first shield -> "SHIELD UP" with feedback time and shield held; reduced motion spare -> "SHIELD HELD"; light mode -> "SHIELD UP"; full motion -> "SHIELD UP" alongside the pop. 6/6 PASS.
- Note: viewport screenshot capture broke in this environment around 09:23 SGT (workspace box restarted; viewport texture reads back null under xvfb and plain headless since, on scripts that captured fine at 09:20-09:23). This cycle used a logic probe per the playbook's feel/logic path; no visual change. Surveys before the outage found no defect on the mission guardian-wake moment at 390x844 + 844x390.
- Validation: full native 107/107 at 09:38 SGT (four batches, 20+26+31+30); next due by 10:38.

### Cycle 835 (Dec 17) - name the chain bonus without hiding the magnet timer (cea39fc)
- What: the HUD now adds +25 CHAIN to the power-up status for a short beat in reduced motion and light mode, where the animated bonus pop is off. Existing shield and magnet status and higher-priority notices keep their place. Full-motion feedback and scoring are unchanged.
- Verdict: improved. 6/6 targeted checks: reward with timer, unchanged +25, notice priority, expired cue, light mode with shield, and unchanged full-motion status. [Portrait before](sprint-shots/c835-390x844-before.png) / [after](sprint-shots/c835-390x844-after.png) and [landscape before](sprint-shots/c835-844x390-before.png) / [after](sprint-shots/c835-844x390-after.png) were inspected. Both retain the timer, meter and gold objective; the new text fits on the same line. Baseline sets only the new reward timer to zero in the same scene.
- Regression: full native 107/107 (20+26+31+30). Capture restored using Xvfb without Godot headless flags and with LP_NUM_THREADS=2; the suspected restart cause in cycle 834 was not established.

### Cycle 836 (Dec 17) - explain the four-second magnet chain window (9742f58)
- What: How to Play previously said three treats built a magnet chain, with no timing rule. It now explains that three catches trigger the magnet and the gap between consecutive catches must be under four seconds. Checked the existing refresh and expiry logic; no gameplay changes.
- Verdict: improved. Inspected [portrait before](sprint-shots/c836-390x844-before.png) / [after](sprint-shots/c836-390x844-after.png) and [landscape before](sprint-shots/c836-844x390-before.png) / [after](sprint-shots/c836-844x390-after.png). The complete instruction stays readable and the rest of Help remains scrollable.
- Regression: 6/6 focused suites (How to Play, game feel, systems, in-play stats, story voice, moon names). Last full native 107/107 at 09:52 SGT, due again by 10:52.

### Cycle 837 (Dec 17) - match Art Credits to Settings and Help (cb567b4)
- What: Art Credits opened as a default blue panel with stock buttons on top of the themed Settings panel. Apply the existing popup treatment so the nested credits screen uses the same green panel, gold edge and button and focus styling as Help. The notice, links and controls are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c837-390x844-before.png) / [after](sprint-shots/c837-390x844-after.png) and [landscape before](sprint-shots/c837-844x390-before.png) / [after](sprint-shots/c837-844x390-after.png). Credits retain legibility and scroll access at both sizes, and the Close button retains focus on open.
- Regression: 4/4 focused suites (Art Credits, Meadow Bee credit, How to Play and web export compatibility). Last full native 107/107 at 09:52 SGT.

### Cycle 838 (Dec 17) - group large Story and Mission HUD scores (ab2303d)
- What: Story and Mission still rendered long points as bare digits while endless runs and results already used thousands separators. Both live readouts now use the existing formatter, without changing the underlying score or the Dew and Mochi displays.
- Verdict: improved. In both modes the same staged score reads 10,325 rather than 10325. Inspected [portrait](sprint-shots/c838-review-390x844.png) and [landscape](sprint-shots/c838-review-844x390.png) before/after HUD crops, Story top and Mission below. The other counters still fit. Full frames from the same capture are in sprint-shots/c838-*.
- Regression: 6/6 focused suites (in-play stats, campaign, systems, game feel, story voice, portrait framing). Last full native 107/107 at 09:52 SGT.

### Cycle 839 (Dec 17) - describe Guardian shield timing without relying on color (9867563)
- What: live Guardian cues, pause status, shot feedback and Help now say to wait for the shield opening rather than wait for green. The visual color and the actual shield window stay unchanged. The hit counter and bolt dodge directions are preserved.
- Verdict: improved. Reused the real two-hit capture from c678: at 1.610s the runner has 3 hearts and the Guardian has 1 hit remaining. Inspected [portrait before](sprint-shots/c839-390x844-before.png) / [after](sprint-shots/c839-390x844-after.png) and [landscape before](sprint-shots/c839-844x390-before.png) / [after](sprint-shots/c839-844x390-after.png). WAIT FOR OPENING - 1 HIT LEFT fits on one line at both sizes.
- Regression: 6/6 focused suites (Guardian feedback and incoming-bolt HUD, How to Play, systems, campaign, story voice). Last full native 107/107 at 09:52 SGT.

### Cycle 840 (Dec 17) - tell Daily players when the route changes (2d8cadb)
- What: the fresh Daily opener now names local midnight, matching the device-local date used for the seed. It retains the 300m goal and both hazard tips. Replay copy, seeding and scoring are unchanged.
- Verdict: improved. The first attempt wrapped over the progress line, so it was shortened and recaptured. Inspected the final [portrait before](sprint-shots/c840-390x844-before.png) / [after](sprint-shots/c840-390x844-after.png) and [landscape before](sprint-shots/c840-844x390-before.png) / [after](sprint-shots/c840-844x390-after.png). The two-line banner no longer competes with the daily progress line. Reused c801's capture helper.
- Regression: 4/4 focused native suites (Daily ritual, in-play stats, game feel and portrait framing), including the new rollover copy assertion. Last full native 107/107 at 09:52 SGT; next due by 10:52.

### Cycle 841 (Dec 17) - accept center-screen taps in compact play (af921cd)
- What: on a 500px logical play area the fixed 250px top cutoff rejected a tap at the center of the track. The compact tap region now starts proportionally higher, while keeping the bottom control reserve and excluding visible captions. Portrait bounds, jump strength, tap preference and gesture rules are unchanged.
- Verdict: improved. Targeted probe godot/tools/w26_c841_compact_tap_probe.gd dispatched real input event objects through the game input handler. At the compact center the baseline left jump velocity at 0; the revised code sets 9. Revised probe 14/14, including unchanged portrait taps, ignored HUD and bottom-area touches, caption exclusion, canceled taps, and tap setting off. Automated native check, not a physical phone playtest.
- Regression: full native 107/107 (20+26+31+30) at 10:43 SGT.

### Cycle 842 (Dec 17) - name the lane swipe setting precisely (24e5f5e)
- What: the Swipe setting sounded like it governed every direction, but it only changes the horizontal detection threshold for lane changes. All three choices now say Lane swipe. Input thresholds and saved preferences are unchanged.
- Verdict: improved. Inspected the open selector in [portrait before](sprint-shots/c842-390x844-before.png) / [after](sprint-shots/c842-390x844-after.png) and [landscape before](sprint-shots/c842-844x390-before.png) / [after](sprint-shots/c842-844x390-after.png). Each choice and the selected value fit, and the popup stays in view.
- Regression: 4/4 focused native suites (control and comfort options, touch cancellation, How to Play). Last full native 107/107 at 10:43 SGT.

### Cycle 843 (Dec 17) - explain which runs unlock gold accents (dd1383f)
- What: the locked Settings switch listed the two goals in dim text without saying where or whether they had to happen together. The switch now explicitly says locked, and a readable note names CHILL, CLASSIC, RUSH and CHASE and says both goals are needed in one run. The note is only shown while locked; unlock and selection behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c843-390x844-before.png) / [after](sprint-shots/c843-390x844-after.png) and [landscape before](sprint-shots/c843-844x390-before.png) / [after](sprint-shots/c843-844x390-after.png). The full note and the close control are readable at the bottom of Settings in both sizes.
- Regression: 5/5 focused suites (gold unlock, control and comfort options, runner materials and How to Play). Last full native 107/107 at 10:43 SGT.

### Cycle 844 (Dec 17) - make the visual effects toggle self-explanatory (f05c18f)
- What: replace 'Light quality', which can sound like a lighting option, with 'Fewer visual effects' so players can tell what switching it on does. Setting, stored value and applied effects are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c844-390x844-before.png) / [after](sprint-shots/c844-390x844-after.png) and [landscape before](sprint-shots/c844-844x390-before.png) / [after](sprint-shots/c844-844x390-after.png). The label stays on one line with room before the switch, and the other controls stay in place in both layouts.
- Regression: 5/5 focused native suites (comfort, controls, Settings footer, scene art and How to Play). Last full native 107/107 at 10:43 SGT.

### Cycle 845 (Dec 17) - explain the Guardian FIRE exception at the movement switch (6dee2e9)
- What: moved the note about FIRE from the end of the toggle section to directly below Movement buttons, with wording that explicitly covers the off state. Control behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c845-390x844-before.png) / [after](sprint-shots/c845-390x844-after.png) and [landscape before](sprint-shots/c845-844x390-before.png) / [after](sprint-shots/c845-844x390-after.png). The switch and full two-line note now read together at both sizes; before, the note was far below it in portrait and offscreen at the same scroll position in landscape.
- Regression: 4/4 focused native suites (comfort, controls, Settings footer and How to Play). Last full native 107/107 at 10:43 SGT.

### Cycle 846 (Dec 17) - say the color-vision setting changes the palette (299ff78)
- What: change 'Colorblind-safe hazards' to 'Colorblind-friendly palette'. The new label tells players the option changes colors, not hazard behavior, and does not imply the palette works equally well for every type of color vision. Actual colors, cue words and gameplay are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c846-390x844-before.png) / [after](sprint-shots/c846-390x844-after.png) and [landscape before](sprint-shots/c846-844x390-before.png) / [after](sprint-shots/c846-844x390-after.png). The updated label fits on one line clear of the switch in both layouts.
- Regression: 5/5 focused native suites (comfort, Settings footer, eclipse rings, Guardian aim and feedback). Last full native 107/107 at 10:43 SGT.

### Cycle 847 (Dec 17) - name every gold-eligible mode in How to Play (1b607c0)
- What: the gold goal used to be in the sentence group about the three endless modes, with CHASE introduced separately afterward. The goal now has its own line after CHASE and explicitly names all four eligible modes, matching Settings and the existing unlock logic.
- Verdict: improved. Inspected [portrait before](sprint-shots/c847-390x844-before.png) / [after](sprint-shots/c847-390x844-after.png) and [landscape before](sprint-shots/c847-844x390-before.png) / [after](sprint-shots/c847-844x390-after.png). The goal is easy to spot and both parts of it and all four modes fit in two lines in each layout. Mission and Daily start at the same positions.
- Regression: full native 107/107 at 11:44 SGT, including Help, unlock behavior, Story copy and in-play stats.

### Cycle 848 (Dec 17) - explain Daily rollover and streak credit in Help (aa57434)
- What: the old copy said the layout stayed the same all day but did not say when it changed or whether replay clears counted. Help now says local midnight, confirms a replay uses the same route, and explains only the first clear each day counts toward the streak. The 300m goal, halfway notice and gameplay are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c848-390x844-before.png) / [after](sprint-shots/c848-390x844-after.png) and [landscape before](sprint-shots/c848-844x390-before.png) / [after](sprint-shots/c848-844x390-after.png). At both sizes the new rules fit with one extra line and are readable without cutting off any part of Daily's paragraph.
- Regression: 5/5 focused native suites (Help, Daily, in-play stats, moon names and Story voice). Last full 107/107 at 11:44 SGT.

### Cycle 849 (Dec 17) - document which action Escape takes in a popup (13d9549)
- What: keyboard Help now distinguishes Escape closing the open popup from Escape pausing or resuming a run. Players can use the shortcut from a popup without worrying about restarting a paused run. Input behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c849-390x844-before.png) / [after](sprint-shots/c849-390x844-after.png) and [landscape before](sprint-shots/c849-844x390-before.png) / [after](sprint-shots/c849-844x390-after.png). The full hint fits in two lines after the existing shortcuts at both sizes.
- Regression: 4/4 focused native suites (Help, popup focus, pause guard and controls). The Help test already checks that Escape closes each nested popup while the game state stays unchanged. Last full 107/107 at 11:44 SGT.

### Cycle 850 (Dec 17) - explain that shields do not stack (26f6150)
- What: the Help panel explained one hit per shield but left open whether picking up a second shield would protect the next hit too. Help now says the player can carry only one at a time. Pickup and hit behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c850-390x844-before.png) / [after](sprint-shots/c850-390x844-after.png) and [landscape before](sprint-shots/c850-844x390-before.png) / [after](sprint-shots/c850-844x390-after.png). The rule adds one line and the full sentence is visible in both orientations.
- Regression: 4/4 focused native suites (Help, systems, Guardian pickups and game feel). Last full 107/107 at 11:44 SGT.

### Cycle 851 (Dec 17) - explain the Chase meter and catch rule in Help (ce46de8)
- What: Chase guidance now connects the Shadow meter to the distance behind the player and explains that getting caught ends a run even when hearts remain. It keeps the effects of treats and hits. Rules and balance are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c851-390x844-before.png) / [after](sprint-shots/c851-390x844-after.png) and [landscape before](sprint-shots/c851-844x390-before.png) / [after](sprint-shots/c851-844x390-after.png). The entire Chase note is readable at both sizes without horizontal scrolling.
- Regression: 4/4 focused native suites (Help, shadow creep, in-play stats and systems). Last full 107/107 at 11:44 SGT.

### Cycle 852 (Dec 17) - explain when to jump the collapsing star bridge in Help (98261f9)
- What: Read the Track now distinguishes the crack warning from the moment to jump and says the gap covers all three lanes, so lane changes are not an alternative. Chase and Shadow Comet gameplay are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c852-390x844-before.png) / [after](sprint-shots/c852-390x844-after.png) and [landscape before](sprint-shots/c852-844x390-before.png) / [after](sprint-shots/c852-844x390-after.png). The instruction fits in the original three lines in both layouts, without moving the Guardian hint.
- Regression: 4/4 focused native suites (Help, Comet bridge, Comet fairness, Story voice). The bridge suites check a post-drop jump can clear the gap and lane-only avoidance fails in every lane. Last full 107/107 at 11:44 SGT.

### Cycle 853 (Dec 17) - explain that swipes still work with movement buttons off (50c717d)
- What: Touch Help names the Movement buttons setting and makes clear it hides the buttons without disabling swipes. It retains the Guardian FIRE exception and the PAUSE instruction. Controls and saved settings are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c853-390x844-before.png) / [after](sprint-shots/c853-390x844-after.png) and [landscape before](sprint-shots/c853-844x390-before.png) / [after](sprint-shots/c853-844x390-after.png). The full Touch section, including the new line, is visible in both orientations.
- Regression: full native 107/107 at 12:42 SGT, including Help, control and comfort options, touch cancellation, and Guardian gesture handling.

### Cycle 854 (Dec 17) - name the opening hint switch for every mode (329e55a)
- What: Settings now calls the switch Run-start hints. The former label, Story guidance, implied it was Story-only, but it controls how long the opening hint stays visible in all modes. Story narration, hint timing, and saved setting values are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c854-390x844-before.png) / [after](sprint-shots/c854-390x844-after.png) and [landscape before](sprint-shots/c854-844x390-before.png) / [after](sprint-shots/c854-844x390-after.png). The replacement fits on one line beside the switch at both sizes, without shifting other controls.
- Regression: 5/5 focused native suites (Settings footer, comfort options, legacy migration, systems and Help). Last full 107/107 at 12:42 SGT.

### Cycle 855 (Dec 17) - identify the sky stars on their visibility switch (4bc88fb)
- What: Settings now says Show moons and sky stars, rather than Show moons. The setting already controls the decorative starfield where available as well as the moons, and does not affect collectible stars. Sky behavior and saved setting values are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c855-390x844-before.png) / [after](sprint-shots/c855-390x844-after.png) and [landscape before](sprint-shots/c855-844x390-before.png) / [after](sprint-shots/c855-844x390-after.png). The whole label fits on one line, with the switch and surrounding rows in place in both orientations.
- Regression: 5/5 focused native suites (Settings footer, comfort options, legacy migration, scene art and moon names). Last full 107/107 at 12:42 SGT.

### Cycle 856 (Dec 17) - name the touch button placement choices in Settings (75c70fd)
- What: The centered, left and right choices now say Touch buttons instead of Controls. Players can tell the selector places the on-screen button row rather than changing key bindings or swipe directions. Button placement behavior and saved values are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c856-390x844-before.png) / [after](sprint-shots/c856-390x844-after.png) and [landscape before](sprint-shots/c856-844x390-before.png) / [after](sprint-shots/c856-844x390-after.png). The selected value and all three options fit fully in both layouts.
- Regression: 5/5 focused native suites (Settings footer, comfort options, control options, Guardian gesture handling and Help). Last full 107/107 at 12:42 SGT.

### Cycle 857 (Dec 17) - make the larger touch buttons setting easy to recognize (5f7f37c)
- What: Larger touch buttons replaces Large controls in Settings. It describes what the switch enlarges rather than suggesting it changes all controls or the HUD. Button sizing and saved values are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c857-390x844-before.png) / [after](sprint-shots/c857-390x844-after.png) and [landscape before](sprint-shots/c857-844x390-before.png) / [after](sprint-shots/c857-844x390-after.png). The label stays on one line, clear of the switch, in both sizes.
- Regression: 5/5 focused native suites (Settings footer, comfort and control options, HUD telemetry and UI layout). Last full 107/107 at 12:42 SGT.

### Cycle 858 (Dec 17) - name the smaller run stats text setting directly (79a5c93)
- What: Replaces Compact HUD with Smaller run stats text. The switch changes the main in-run stats text size rather than hiding stats or shrinking the controls. Font sizing rules and saved values are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c858-390x844-before.png) / [after](sprint-shots/c858-390x844-after.png) and [landscape before](sprint-shots/c858-844x390-before.png) / [after](sprint-shots/c858-844x390-after.png). The whole label is readable on one line beside its switch in both layouts.
- Regression: 5/5 focused native suites (Settings footer, comfort options, HUD telemetry, in-play stats and legacy migration). Last full 107/107 at 12:42 SGT.

### Cycle 859 (Dec 17) - describe the run stats text color switch (716951c)
- What: Replaces High contrast HUD with Yellow run stats text. The switch changes the main stats text from white to pale yellow, not the contrast of the entire HUD. Colors and saved values are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c859-390x844-before.png) / [after](sprint-shots/c859-390x844-after.png) and [landscape before](sprint-shots/c859-844x390-before.png) / [after](sprint-shots/c859-844x390-after.png). The new label fits beside its switch without moving the adjacent controls in either layout.
- Regression: full native 107/107 by 13:42 SGT, including Settings, comfort options, UI layout and HUD telemetry.

### Cycle 860 (Dec 17) - name the lane dividers in Settings (c84fe1e)
- What: Show lane dividers replaces Lane guides, naming the two lines between the road's three lanes. The switch still shows or hides only those lines; the road edges and saved setting are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c860-390x844-before.png) / [after](sprint-shots/c860-390x844-after.png) and [landscape before](sprint-shots/c860-844x390-before.png) / [after](sprint-shots/c860-844x390-after.png). The clear action fits on one line beside the switch, with adjacent rows unchanged in both layouts.
- Regression: 6/6 targeted native suites, including the on/off divider test. Last full native 107/107 at 13:42 SGT.

### Cycle 861 (Dec 17) - group large best scores in the mode records (59d2164)
- What: apply the results screen's thousand separators to each Best score line in the stats records. No change to ranking, stored scores, history, or export.
- Verdict: improved. Inspected [portrait before](sprint-shots/c861-390x844-before.png) / [after](sprint-shots/c861-390x844-after.png) and [landscape before](sprint-shots/c861-844x390-before.png) / [after](sprint-shots/c861-844x390-after.png). The staged 12345 score reads 12,345 in both layouts, still on one line. Zero scores and the other record lines are unchanged.
- Regression: 6/6 targeted native stats, records, save, CSV and run history suites. Last full native 107/107 at 13:42 SGT.

### Cycle 862 (Dec 17) - group large totals in the stats overview (88f4faf)
- What: add thousand separators to saved attempt, distance and treat totals shown at the top of This Browser Stats. No changes to tracked numbers, playtime, records or export.
- Verdict: improved. Inspected [portrait before](sprint-shots/c862-390x844-before.png) / [after](sprint-shots/c862-390x844-after.png) and [landscape before](sprint-shots/c862-844x390-before.png) / [after](sprint-shots/c862-844x390-after.png). 1,234 attempts, 98,765m and 12,345 treats scan as separate values. Both tested layouts now wrap before the treat count rather than leaving its unit alone, without adding a line.
- Regression: 6/6 targeted native stats, records, CSV, persistence and history suites. Last full native 107/107 at 13:42 SGT.

### Cycle 863 (Dec 17) - give empty stats a first-run message (2801ef5)
- What: replace the all-zero totals paragraph with a short explanation that the first finished run will populate it. Once an attempt exists the totals display normally and a single attempt reads in the singular. No change to recording, migrated totals or exports.
- Verdict: improved. Inspected [portrait before](sprint-shots/c863-390x844-before.png) / [after](sprint-shots/c863-390x844-after.png) and [landscape before](sprint-shots/c863-844x390-before.png) / [after](sprint-shots/c863-844x390-after.png). The first-run message wraps within the panel in two lines instead of showing three lines of totals and tracking labels. Records stay accessible below it.
- Regression: 6/6 targeted native suites, including checks for first launch, one attempt, large totals without mutation, persistence and legacy migration. Last full native 107/107 at 13:42 SGT.

### Cycle 864 (Dec 17) - make the save warning actionable (c20e969)
- What: say that some data could not be saved, explain what may reset on exit, and name This Browser Stats as the place to export a copy of records. The notice still says that export does not save journey progress. Save attempts and when the warning appears are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c864-390x844-before.png) / [after](sprint-shots/c864-390x844-after.png) and [landscape before](sprint-shots/c864-844x390-before.png) / [after](sprint-shots/c864-844x390-after.png). Both final renders show the failure and its consequence on separate lines, with the export direction fitting below without adding height to the text block.
- Regression: 6/6 targeted native suites, including write-failure warning, live-run noninterruption, CSV, browser save and legacy migration. Last full native 107/107 at 13:42 SGT.

### Cycle 865 (Dec 17) - show the sound button's next action (697fa8a)
- What: replace SOUND OFF / SOUND ON state labels with TURN SOUND ON / TURN SOUND OFF actions. Default, audio behavior and keyboard shortcut are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c865-390x844-before.png) / [after](sprint-shots/c865-390x844-after.png) and [landscape before](sprint-shots/c865-844x390-before.png) / [after](sprint-shots/c865-844x390-after.png). On a fresh launch the action is clear without moving any buttons. The native button probe (godot/tools/w26_c865_sound_action_probe.gd) confirmed muted -> audible -> muted follows TURN SOUND ON -> TURN SOUND OFF -> TURN SOUND ON.
- Regression: full native 107/107 at 14:44 SGT (20/20, 26/26, 31/31 and 30/30; exact inventory). The runner hit its wall-time limit with simultaneous batches; resumed the remaining suites sequentially from explicit passes. No failing suite and no push before the full result.

### Cycle 866 (Dec 17) - explain the automatic pause in How to Play (0262edd)
- What: help now says that switching away pauses a live run and that the player resumes on return. The game already does this when it loses focus; no input or pause behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c866-390x844-before.png) / [after](sprint-shots/c866-390x844-after.png) and [landscape before](sprint-shots/c866-844x390-before.png) / [after](sprint-shots/c866-844x390-after.png). The new guidance sits below the pause controls and is fully visible above Touch at both sizes.
- Regression: 5/5 targeted suites. The Help test directly exercises the native focus-out and focus-in notifications on an active run and verifies that it does not auto-resume. Last full native 107/107 at 14:44 SGT.

### Cycle 867 (Dec 17) - explain what reduced motion removes (a814daa)
- What: a note under the Motion dropdown names two concrete effects it disables: camera shake and the results score count-up. These both already use the reduced-motion gate; settings and effects are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c867-390x844-before.png) / [after](sprint-shots/c867-390x844-after.png) and [landscape before](sprint-shots/c867-844x390-before.png) / [after](sprint-shots/c867-844x390-after.png). The note fits below the dropdown in two lines with no horizontal overflow; touch settings are still next in the scroll order.
- Regression: 6/6 targeted native motion, comfort, Settings footer, popup focus, stats and Help suites. Last full native 107/107 at 14:44 SGT.

### Cycle 868 (Dec 17) - name lane swipe settings by gesture length (890ad8f)
- What: label the lane change choices as short, standard and long swipes instead of sensitive, standard and deliberate. Only the labels change; the swipe distances and option order stay the same.
- Verdict: improved. Inspected the open dropdown in [portrait before](sprint-shots/c868-390x844-before.png) / [after](sprint-shots/c868-390x844-after.png) and [landscape before](sprint-shots/c868-844x390-before.png) / [after](sprint-shots/c868-844x390-after.png). All choices and the selected marker remain visible. The alternatives now say how the player's gesture differs from standard.
- Regression: 6/6 targeted native touch cancellation, comfort, Settings footer, popup focus, Help and retry input suites. Last full native 107/107 at 14:44 SGT.

### Cycle 869 (Dec 17) - show touch players how to resume a paused run (d968eea)
- What: replace the instruction to stop the run with guidance to use PAUSE and then RESUME, matching the touch button in each state. Pause behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c869-390x844-before.png) / [after](sprint-shots/c869-390x844-after.png) and [landscape before](sprint-shots/c869-844x390-before.png) / [after](sprint-shots/c869-844x390-after.png). Both renders show the two controls together on their own line with no clipping or change to the Touch section's height.
- Regression: 6/6 native Help, comfort, Settings footer, popup focus, stats and touch cancellation suites. Last full native 107/107 at 14:44 SGT.

### Cycle 870 (Dec 17) - group large distance, treat and attempt records (7e534c3)
- What: use the existing score formatter for large distances, treat counts and attempt counts in each mode's stats block. This changes display only, not recording, saves or exports.
- Verdict: improved. Inspected [portrait before](sprint-shots/c870-390x844-before.png) / [after](sprint-shots/c870-390x844-after.png) and [landscape before](sprint-shots/c870-844x390-before.png) / [after](sprint-shots/c870-844x390-after.png). The staged Story records now read 23,456m, 1,234 treats and 5,432 attempts, matching the score format without a change in wrapping. Small numbers are unchanged.
- Regression: full native 107/107 at 15:32 SGT (20/20, 26/26, 31/31, 30/30; exact suite inventory). The added stats test checks all three large values and the existing small and empty records. Fixed a test-only type declaration and reran its suite before push.

### Cycle 871 (Dec 17) - spell out counts of gold runs (39aaed4)
- What: write the mode picker's gold-goal counts as gold runs rather than gold xN. Counts and the mode picker behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c871-390x844-before.png) / [after](sprint-shots/c871-390x844-after.png) and [landscape before](sprint-shots/c871-844x390-before.png) / [after](sprint-shots/c871-844x390-after.png). The staged Classic and Chase records say 1 gold run and 12 gold runs. Both fit alongside the scores, and the full picker stays in view in each layout.
- Regression: 6/6 native stats in play, save, remembered mode, stats labels, difficulty data and run totals suites. Last full native 107/107 at 15:32 SGT.

### Cycle 872 (Dec 17) - keep the Mission best score visible after a clear (8d25ae3)
- What: show the Mission best score and clear count together in the mode picker. Previously the first clear replaced the best score there. Recording, saves and mode selection are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c872-390x844-before.png) / [after](sprint-shots/c872-390x844-after.png) and [landscape before](sprint-shots/c872-844x390-before.png) / [after](sprint-shots/c872-844x390-after.png). The staged 12,345 best and 12 clears fit on one line in the selection and dropdown without moving the controls in either layout.
- Regression: 6/6 native stats in play, save, remembered mode, stats labels, difficulty data and run totals suites. Last full native 107/107 at 15:32 SGT.

### Cycle 873 (Dec 17) - name the hazard colors in the accessibility toggle (bb81551)
- What: replace the generic palette label with one that names hazard colors. The color choices, action cues and toggle behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c873-390x844-before.png) / [after](sprint-shots/c873-390x844-after.png) and [landscape before](sprint-shots/c873-844x390-before.png) / [after](sprint-shots/c873-844x390-after.png). Both show the complete new label on one line with space before the switch and no change in row height.
- Regression: 6/6 native comfort, Settings footer, popup focus, hazard cues, Guardian feedback and Help suites. Last full native 107/107 at 15:32 SGT.

### Cycle 874 (Dec 17) - distinguish run time from imported browser stats (bc45483)
- What: the stats popup now labels the time as run time since the engine update. Old saves can carry forward attempt, distance and treat counts, but the legacy import does not include run time. No save, import, export or tally behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c874-390x844-before.png) / [after](sprint-shots/c874-390x844-after.png) and [landscape before](sprint-shots/c874-844x390-before.png) / [after](sprint-shots/c874-844x390-after.png). With staged legacy totals, both put the scope and unchanged 1h 30m on the same line without changing the layout.
- Regression: 6/6 native discard, popup focus, run totals, Stats CSV, stats in play and stats labels suites. Last full native 107/107 at 15:32 SGT.

### Cycle 875 (Dec 17) - keep browser stats values with their units (02b0091)
- What: give recorded attempts their own line and bind the total treat count to its unit, so the stats popup no longer wraps the unit alone. Totals and exports are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c875-390x844-before.png) / [after](sprint-shots/c875-390x844-after.png) and [landscape before](sprint-shots/c875-844x390-before.png) / [after](sprint-shots/c875-844x390-after.png). The staged distance and 1,234 treats now fit together on the second line, taking up the same two lines as before in both layouts.
- Regression: full native 107/107 at 16:23 SGT (20/20, 26/26, 31/31, 30/30; exact inventory). Updated stats labels test for grouped values and the one-attempt case.

### Cycle 876 (Dec 17) - label the tint selector for every runner shape (c853761)
- What: name the color selection Runner tint instead of Rabbit accents. It already sets the tint on the Sphere and Diamond as well as accents on the Moon Rabbit. Materials, settings and gold behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c876-390x844-before.png) / [after](sprint-shots/c876-390x844-after.png) and [landscape before](sprint-shots/c876-844x390-before.png) / [after](sprint-shots/c876-844x390-after.png). With Sphere chosen, the selector now reads Runner tint: mint without changing the layout or implying the setting is rabbit-only.
- Regression: 6/6 native comfort, controls, runner material, popup focus, Settings footer and Help suites. Last full native 107/107 at 16:23 SGT.

### Cycle 877 (Dec 17) - explain what gold accents change on each runner (b0f6117)
- What: after gold unlocks, Settings explains how the switch tints the Moon Rabbit eyes or the whole Sphere or Diamond. The locked hint, tint behavior and unlock goal are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c877-390x844-before.png) / [after](sprint-shots/c877-390x844-after.png) and [landscape before](sprint-shots/c877-844x390-before.png) / [after](sprint-shots/c877-844x390-after.png). Both show the full two-line explanation next to the gold switch with the Done button visible at the bottom of the scroll.
- Regression: 6/6 native comfort, controls, runner material, popup focus, Settings footer and Help suites. Last full native 107/107 at 16:23 SGT.

### Cycle 878 (Dec 17) - explain how fewer visual effects interacts with motion (9b4a7d8)
- What: Settings now explains that the Fewer visual effects switch independently turns off shake and score count-up. Players using Full motion can still suppress those effects. No motion, visual or save behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c878-390x844-before.png) / [after](sprint-shots/c878-390x844-after.png) and [landscape before](sprint-shots/c878-844x390-before.png) / [after](sprint-shots/c878-844x390-after.png). With Full motion and fewer effects selected, the complete guidance fits in three lines below Motion in each layout.
- Regression: 6/6 native comfort, controls, Settings footer, popup focus, Help and stats in play suites. Last full native 107/107 at 16:23 SGT.

### Cycle 879 (Dec 17) - keep a swipe with the finger that started it (0ed5898)
- What: a secondary touch no longer steals the active gesture, moves the runner, cancels the first finger's swipe or fires a tap-to-jump by lifting. Releasing the owner while paused clears the touch without jumping. Swipe distances and game balance are unchanged.
- Verdict: improved. Probe godot/tools/w26_c879_touch_ownership_probe.gd drove the same synthetic input sequence before and after. Secondary drag left lane 1 unchanged (was lane 0); the owner's rightward swipe reached lane 2 (was lost at lane 0); a secondary release no longer injected jump velocity (0 vs 9). The owner's ordinary tap still launched at velocity 9. This is a native input probe, not a device playtest.
- Regression: full native 107/107 at 17:03 SGT (20/20, 26/26, 31/31, 30/30; exact inventory). Touch cancellation test now checks secondary drag, cancel, release and owner release while paused.

### Cycle 880 (Dec 17) - keep result scores and treat counts with their units (e68c322)
- What: use nonbreaking spaces between scores and points and between treat counts and treats in the post-run summary. The counters, score breakdown, saves and points are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c880-390x844-before.png) / [after](sprint-shots/c880-390x844-after.png) and [landscape before](sprint-shots/c880-844x390-before.png) / [after](sprint-shots/c880-844x390-after.png). In the deliberately large staged Chase result, 14,320 treats wraps together instead of splitting over two lines in portrait; the same two portrait lines and the single landscape line fit without moving the controls.
- Regression: 6/6 native game feel, stats in play, pause guard, retry inputs, run totals and stats labels suites. Last full native 107/107 at 17:03 SGT.

### Cycle 881 (Dec 17) - explain where to tap and when swipe still works (9038b19)
- What: put a note beside Tap to jump in Settings. Tap the open play area to jump; swiping up still works if this switch is off. No input, settings or balance behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c881-390x844-before.png) / [after](sprint-shots/c881-390x844-after.png) and [landscape before](sprint-shots/c881-844x390-before.png) / [after](sprint-shots/c881-844x390-after.png). The two-line note fits directly below the enabled switch with Movement buttons off and without covering either adjacent switch. The later rows remain scrollable.
- Regression: 6/6 native comfort, control options, Help, popup focus, Settings footer and touch cancellation suites. Last full native 107/107 at 17:03 SGT.

### Cycle 882 (Dec 17) - distinguish active and past Daily streaks in stats (0be7de9)
- What: give the Daily stats streak its own line. Name it Current streak if the last clear was today or yesterday, and Streak at last clear if it was earlier. No changes to streak rules, storage, gameplay or mode picker.
- Verdict: improved. Inspected [portrait before](sprint-shots/c882-390x844-before.png) / [after](sprint-shots/c882-390x844-after.png) and [landscape before](sprint-shots/c882-844x390-before.png) / [after](sprint-shots/c882-844x390-after.png). With the last clear three days ago, both show the four-day streak as historical in its own line, with the clear date and exports still readable.
- Regression: 6/6 native stats labels, Daily ritual, browser save, popup focus, stats in play and Stats CSV suites. Added label assertions for today, yesterday, a lapsed streak and a single clear. Last full native 107/107 at 17:03 SGT.

### Cycle 883 (Dec 17) - explain what the side swipe length setting changes (bc004bb)
- What: Settings explains that Short needs less sideways movement and that jump and slide swipes are unchanged. The selector still saves the same values. No input behavior or balance changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c883-390x844-before.png) / [after](sprint-shots/c883-390x844-after.png) and [landscape before](sprint-shots/c883-844x390-before.png) / [after](sprint-shots/c883-844x390-after.png). The explanation fits on two lines between the lane swipe and runner tint selectors in both layouts; at the portrait scroll end Done remains fully visible.
- Regression: 6/6 native comfort, control options, Help, popup focus, Settings footer and touch cancellation suites. Last full native 107/107 at 17:03 SGT.

### Cycle 884 (Dec 17) - explain what each stats export contains (be8825b)
- What: place a format guide above the export buttons: JSON contains recent runs, records and totals, while CSV is a spreadsheet of recent runs. The exports themselves are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c884-390x844-before.png) / [after](sprint-shots/c884-390x844-after.png) and [landscape before](sprint-shots/c884-844x390-before.png) / [after](sprint-shots/c884-844x390-after.png). In both layouts the two options are fully readable above their buttons, in matching order, with no overlap or smaller targets.
- Regression: full native 107/107 at 17:54 SGT (20/20, 26/26, 31/31, 30/30; exact suite inventory), including Stats CSV and web export compatibility suites. No deployed browser or device test.

### Cycle 885 (Dec 17) - explain that restarting Daily keeps the same course (9d7f119)
- What: the paused Daily restart confirmation now names Daily and says the course stays the same all day, while keeping the warning about ending the attempt. Seeds, restart behavior and attempt accounting are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c885-390x844-before.png) / [after](sprint-shots/c885-390x844-after.png) and [landscape before](sprint-shots/c885-844x390-before.png) / [after](sprint-shots/c885-844x390-after.png). The full three-line confirmation fits in both layouts without moving Keep Run or Discard & Restart.
- Regression: 6/6 native pause guard, endless discard, Daily ritual, popup focus, retry inputs and run totals suites. Added a Daily pause check that Keep Run preserves elapsed time. Last full native 107/107 at 17:54 SGT.

### Cycle 886 (Dec 17) - show that exiting Story keeps the checkpoint (2217d3c)
- What: the Story-only exit confirmation now distinguishes the current attempt, which ends, from the Story checkpoint, which stays. Saving and exiting behave as before.
- Verdict: improved. Inspected [portrait before](sprint-shots/c886-390x844-before.png) / [after](sprint-shots/c886-390x844-after.png) and [landscape before](sprint-shots/c886-844x390-before.png) / [after](sprint-shots/c886-844x390-after.png). The checkpoint note fits inside the dark backing in both layouts. Keep Run and Discard & Exit to Menu remain fully visible in the same positions.
- Regression: 6/6 native pause guard, endless discard, popup focus, retry inputs, browser save and Stats in Play suites. Pause guard checks both the Story-specific copy and that leaving the run keeps the level and bridge pieces. Last full native 107/107 at 17:54 SGT.
- Pace: Dec 17 reached 100 validated improvements at 18:10 SGT. Evidence-only commits are excluded. Cadence continues.

### Cycle 887 (Dec 17) - explain that swipes still work with movement buttons off (ab5e473)
- What: the Settings note under Movement buttons now tells players that swipes still work with buttons off, while keeping the detail that FIRE stays in guardian fights. The controls and switch behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c887-390x844-before.png) / [after](sprint-shots/c887-390x844-after.png) and [landscape before](sprint-shots/c887-844x390-before.png) / [after](sprint-shots/c887-844x390-after.png). With movement buttons off, the complete note stays on two lines in both layouts, and nearby controls do not move or clip.
- Regression: 6/6 native comfort options, control options, Help, popup focus, Settings footer and touch cancellation suites. Last full native 107/107 at 17:54 SGT.

### Cycle 888 (Dec 17) - clarify which notices the run-start hints switch affects (49408d4)
- What: add a note beside Run-start hints to distinguish the opening tip from mid-run notices that still appear. Banner timing and settings behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c888-390x844-before.png) / [after](sprint-shots/c888-390x844-after.png) and [landscape before](sprint-shots/c888-844x390-before.png) / [after](sprint-shots/c888-844x390-after.png). In both layouts the whole two-line note fits directly under the switch; it does not overlap the palette switch, and the remaining rows stay scrollable.
- Regression: 6/6 native comfort options, control options, Help, popup focus, Settings footer and Daily ritual suites. Last full native 107/107 at 17:54 SGT.

### Cycle 889 (Dec 17) - point players to hazard action words in either palette (ff7f7b7)
- What: the Settings note beneath the colorblind-friendly hazard palette tells players to look for JUMP, SLIDE and DODGE on hazards in either palette. Actual colors, cue words and gameplay are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c889-390x844-before.png) / [after](sprint-shots/c889-390x844-after.png) and [landscape before](sprint-shots/c889-844x390-before.png) / [after](sprint-shots/c889-844x390-after.png). The new instruction is fully visible just below its switch in both layouts. The following Motion selector stays readable and the list scrolls as before.
- Regression: full native 107/107 at 18:44 SGT (20/20, 26/26, 31/31, 30/30; exact suite inventory), including comfort options and hazard cues.

### Cycle 890 (Dec 17) - make the three track cues easy to scan in Help (b15b28a)
- What: Read the Track gives JUMP, SLIDE and DODGE one line each, with the corresponding action. Before, the first two cue words shared a paragraph and the third was an ordinary verb. Help copy only; hazards and inputs are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c890-390x844-before.png) / [after](sprint-shots/c890-390x844-after.png) and [landscape before](sprint-shots/c890-844x390-before.png) / [after](sprint-shots/c890-844x390-after.png). At the bottom of Help, all three action lines are readable and Done still fits in both layouts. The landscape section heading is just above the scroll edge; no action line or close button is clipped.
- Regression: 6/6 native Help, hazard cues, comfort options, popup focus, Story voice and Settings footer. Help test checks that DODGE is explicitly defined as changing lanes. Last full native 107/107 at 18:44 SGT.

### Cycle 891 (Dec 17) - point touch players to left and right button placement (99c0350)
- What: the Touch section of Help now names the Touch buttons selector and its left and right options so players can find the reach setting without searching. Control position and interaction are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c891-390x844-before.png) / [after](sprint-shots/c891-390x844-after.png) and [landscape before](sprint-shots/c891-844x390-before.png) / [after](sprint-shots/c891-844x390-after.png). The new guidance fits on two lines and the complete Touch section remains visible above Story and Saves when scrolled to its heading in either layout.
- Regression: 6/6 native Help, control options, comfort options, popup focus, gesture fire and Settings footer. Help test checks the selector name and both options. Last full native 107/107 at 18:44 SGT.

### Cycle 892 (Dec 17) - distinguish stats exports from Story save backups (ec99a9f)
- What: the text above JSON and CSV now warns that neither option restores a Story save. This puts the distinction from Help at the point where players choose an export. Export contents and checkpoint saving are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c892-390x844-before.png) / [after](sprint-shots/c892-390x844-after.png) and [landscape before](sprint-shots/c892-844x390-before.png) / [after](sprint-shots/c892-844x390-after.png). The warning fits on one line above both export buttons in both layouts. Both buttons and nearby history filters remain fully visible and the same size.
- Regression: 6/6 native stats labels, Stats CSV, web export compatibility, Stats in Play, browser save and popup focus. Last full native 107/107 at 18:44 SGT.

### Cycle 893 (Dec 17) - show the first active Daily streak day in browser stats (3211adb)
- What: show Current streak: 1 day if a one-day streak can still be extended. An old single clear is still shown only as the last clear, and multi-day labels, save data and streak rules are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c893-390x844-before.png) / [after](sprint-shots/c893-390x844-after.png) and [landscape before](sprint-shots/c893-844x390-before.png) / [after](sprint-shots/c893-844x390-after.png). The first active streak is readable just beneath the clear date in both sizes, with export buttons still visible and unchanged in size.
- Regression: 6/6 native stats labels, Stats in Play, Daily ritual, Stats CSV, browser save and popup focus. Stats labels checks one-day clears today and yesterday, omission after a lapse, and unchanged multi-day labels. Last full native 107/107 at 18:44 SGT.

### Cycle 894 (Dec 17) - make played modes easier to find in browser stats (59f9481)
- What: sections without records now use one line instead of five zero metrics and a heading. Positive records and Daily clear details still show, including older saves missing attempts.
- Verdict: improved. Inspected [portrait before](sprint-shots/c894-390x844-before.png) / [after](sprint-shots/c894-390x844-after.png) and [landscape before](sprint-shots/c894-844x390-before.png) / [after](sprint-shots/c894-844x390-after.png). With two empty modes first, all five Classic metrics are now visible in the same viewport in both orientations, where portrait previously showed only the score and landscape showed only the heading.
- Regression: exact full native inventory 107/107 at 19:35 SGT. Stats labels covers empty, explicitly zero, one zero-score attempt, and a legacy best without an attempt count.

### Cycle 895 (Dec 17) - open browser stats directly from the save warning (d7b62bd)
- What: the standalone Save Warning now offers Open This Browser Stats below its export advice. Players can reach Stats from the notice without going back to the menu. Stats closes back to the notice. No automatic export, save or change to the paused run.
- Verdict: improved. Inspected [portrait before](sprint-shots/c895-390x844-before.png) / [after](sprint-shots/c895-390x844-after.png) and [landscape before](sprint-shots/c895-844x390-before.png) / [after](sprint-shots/c895-844x390-after.png). In both layouts the new button fits at full width below the warning, with the original Close and the limits of exports still visible. Capture reuses godot/tools/w26_c864_save_warning_capture.gd.
- Regression: 6/6 native storage warning, popup focus, verified save, browser save, Stats CSV and web export compatibility. The warning test exercises opening Stats while paused, then closing it to return focus and confirms run state is unchanged. Last full native 107/107 at 19:35 SGT.

### Cycle 896 (Dec 17) - give both stats export buttons more tap area (b4b164a)
- What: JSON and CSV now share the full row evenly rather than leaving an unused strip to the right. File names, contents, order and button height are unchanged.
- Verdict: improved. Inspected [320px portrait before](sprint-shots/c896-320x568-before.png) / [after](sprint-shots/c896-320x568-after.png) and [landscape before](sprint-shots/c896-844x390-before.png) / [after](sprint-shots/c896-844x390-after.png). In both, the buttons gain 40 logical pixels of width together and the right edge aligns with the content. Both labels, the format guide and the following controls remain visible. Neither layout adds horizontal scroll.
- Regression: 6/6 native Stats CSV, storage warning, popup focus, browser save, Stats in Play and web export compatibility. The CSV test checks equal button widths, 44 logical pixels of minimum height and full row fit at two viewport sizes. Last full native 107/107 at 19:35 SGT.

### Cycle 897 (Dec 17) - identify the failed stats export format and outcome (9bc0760)
- What: a native export open failure now names CSV or JSON and says no file was saved instead of assuming all storage is unavailable. The notice uses the HUD accent but conveys the failure in words alone. A subsequent successful export clears the warning color. Saving and download behavior are unchanged.
- Verdict: improved. Inspected [320px portrait before](sprint-shots/c897-320x568-before.png) / [after](sprint-shots/c897-320x568-after.png) and [landscape before](sprint-shots/c897-844x390-before.png) / [after](sprint-shots/c897-844x390-after.png). A directory at the CSV target forced the same actual native open failure in both versions. The new status names CSV and fits below the unchanged buttons in both layouts.
- Regression: 6/6 native Stats CSV, storage warning, popup focus, browser save, Stats in Play and web export compatibility. The CSV suite forces a CSV open failure and then saves JSON successfully, verifying the warning clears. Last full native 107/107 at 19:35 SGT. No claim about whether a browser completed a download.

### Cycle 898 (Dec 17) - give Guardian fights a quick-reference section in Help (2278173)
- What: move Guardian advice out of the Read the Track paragraph into its own heading and four labeled entries for the shield, aimed bolt, eclipse ring and the starlight pickup. It retains the two-hit limit per opening and both ways to evade the aimed bolt. Help only; no encounter changes.
- Verdict: improved. Inspected [portrait before](sprint-shots/c898-390x844-before.png) / [after](sprint-shots/c898-390x844-after.png) and [landscape before](sprint-shots/c898-844x390-before.png) / [after](sprint-shots/c898-844x390-after.png). The heading, all four entries and the unchanged Done button are in view at the end of Help in both orientations. Capture reuses godot/tools/w26_c812_help_track_capture.gd.
- Regression: 6/6 native Help, popup focus, Story voice, Settings footer, hazard cues and gesture fire. The Help test checks four separately labeled entries, the two-hit limit and both attack scopes. Last full native 107/107 at 19:35 SGT.

### Cycle 899 (Dec 17) - make Story checkpoint and backup guidance easier to find (d4c42a3)
- What: move save advice out of the lore paragraph and give it a Story Saves heading, with separate checkpoints, retry and backup entries. It now explicitly tells players to return in the same browser profile. The limits on data clearing and stats exports remain. No save or retry behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c899-390x844-before.png) / [after](sprint-shots/c899-390x844-after.png) and [landscape before](sprint-shots/c899-844x390-before.png) / [after](sprint-shots/c899-844x390-after.png). With Modes and Goals anchored at the same position, the new heading and all three entries are fully readable in both layouts, immediately above it.
- Regression: exact full native inventory 107/107 at 20:25 SGT (20/20, 26/26, 31/31, 30/30), including Help, browser saving and retry. Help checks the separate heading, same-profile advice and labeled retry and backup entries.

### Cycle 900 (Dec 17) - celebrate the start of a Daily streak on the clear screen (b7c7ab3)
- What: after the first clear of a streak, the result now calls out the streak, then says a new route arrives tomorrow. Continuing streaks and same-day replay keep their previous copy. Clear distance, streak rules, saves and replays are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c900-390x844-before.png) / [after](sprint-shots/c900-390x844-after.png) and [landscape before](sprint-shots/c900-844x390-before.png) / [after](sprint-shots/c900-844x390-after.png). The new payoff replaces the prior seeded-run line without adding height or pushing the score, clear distance, breakdown or Replay Daily button. Both runs recorded streak 1 and the same score and distance.
- Regression: 6/6 native Daily ritual, Stats in Play, pause guard, compact moon layout, stats labels and portrait framing. Daily ritual checks that the notice appears on a first clear and is not repeated on same-day replay. Last full native 107/107 at 20:25 SGT.

### Cycle 901 (Dec 17) - keep remaining hearts visible on Daily pause (0058930)
- Recheck in c918: Daily ends on the first unshielded hit without using this hearts counter. Exclude c901 from the validated improvement count; c918 shows real shield state instead.
- What: add remaining hearts to the Daily progress line while paused, for the first attempt and for replays. Players can see how much room for error remains before choosing Resume or Restart. No gameplay or pause-state behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c901-390x844-before.png) / [after](sprint-shots/c901-390x844-after.png) and [landscape before](sprint-shots/c901-844x390-before.png) / [after](sprint-shots/c901-844x390-after.png). The staged 173/300m run now shows Hearts 1 clearly on the same line, leaving the score, treat count and all buttons in place in both layouts.
- Regression: 6/6 native Daily ritual, Stats in Play, pause guard, compact moon layout, retry inputs and portrait framing. Pause guard checks the count on a fresh Daily and a replay and confirms it survives Keep Run. Last full native 107/107 at 20:25 SGT.

### Cycle 902 (Dec 17) - show phase and score when pausing the Mission crossing (48cdea3)
- What: name the second phase and keep the score visible in the crossing pause card. In compact landscape the live HUD is hidden during pause, so players used to see only the time until the Guardian wakes and how many hearts they have. No gameplay or timer changes.
- Verdict: improved. Inspected [portrait before](sprint-shots/c902-390x844-before.png) / [after](sprint-shots/c902-390x844-after.png) and [landscape before](sprint-shots/c902-844x390-before.png) / [after](sprint-shots/c902-844x390-after.png). Both display the staged Phase 2 / 3 and 1,284 pts below the unchanged countdown and hearts, without covering any controls.
- Regression: 6/6 native pause guard, systems, Guardian feedback, compact moon layout, retry inputs and portrait framing. Pause guard verifies the card and score/countdown retained on resume. Last full native 107/107 at 20:25 SGT.

### Cycle 903 (Dec 17) - explain the win and tally stars on the paused finale (cd4f62f)
- What: the pause card now confirms the Guardian is calmed and the star storm is a celebration. It labels the number as stars already caught instead of an ambiguous target, including singular and plural. Story and Mission only; no storm timing, scoring or rewards changed.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c903-390x844-before.png) / [after](sprint-shots/c903-390x844-after.png) and [Mission landscape before](sprint-shots/c903-844x390-before.png) / [after](sprint-shots/c903-844x390-after.png). The staged counts read 3 stars and 1 star respectively, with room between the new caption and pause controls.
- Regression: 6/6 native star storm, Guardian feedback, pause guard, systems, compact moon layout and portrait framing. Star storm checks the live tally, singular and zero cases, and the unchanged pause freeze. The initial assertion expected exactly one catch after an interval that can catch more; it now checks the actual tally and tests singular immediately after the first catch. Last full native 107/107 at 20:25 SGT.

### Cycle 904 (Dec 17) - show only what is left for gold on the endless pause card (5bd8ae7)
- What: in Chill, Classic, Rush and Chase, the pause summary keeps the run totals and lists only the distance or treats still needed for gold, rather than repeating the progress fractions. No change to the 250m and 10-treat unlock or how it is awarded.
- Verdict: improved. Inspected [Classic portrait before](sprint-shots/c904-390x844-before.png) / [after](sprint-shots/c904-390x844-after.png) and [Chase landscape before](sprint-shots/c904-844x390-before.png) / [after](sprint-shots/c904-844x390-after.png). The staged runs show 77m and 3 treats to go, and 1 treat to go, respectively; Chase retains the shadow gap and heart count. The existing modal geometry and controls are unchanged.
- Regression: 6/6 targeted native. Pause guard covers both requirements remaining, just one treat, the final fractional meter, and completed gold, plus unchanged run totals on resume. Full native 107/107 at 21:15 SGT (checked against the exact suite inventory).

### Cycle 905 (Dec 17) - fit the portrait pause backdrop to the full message (9451404)
- What: portrait pause summaries and discard prompts now size the contrast backing to their own text, rather than inheriting the backing used for the last live cue. No change to pause, discard or checkpoint behavior; compact layout uses its existing fit rule.
- Verdict: improved. Inspected [Classic 390x844 before](sprint-shots/c905-390x844-before.png) / [after](sprint-shots/c905-390x844-after.png) and [Story confirmation 360x780 before](sprint-shots/c905-360x780-before.png) / [after](sprint-shots/c905-360x780-after.png). With the run intro already faded, the old plate covered only the last line; the new plate covers each message end to end without moving the buttons.
- Regression: 6/6 native pause guard, endless discard, compact moon layout, retry inputs, Stats in Play and portrait framing. The new backing geometry check reproduced failures on the old code and passes on the fix, including after the live intro expires. Last full native 107/107 at 21:15 SGT.

### Cycle 906 (Dec 17) - name the Story restart checkpoint and what carries over (ed3e131)
- What: the Story restart confirmation now names the level and explains that earlier bridge pieces are kept when the player already has some. It still warns that the active attempt will end. Restart, checkpoint and discard behavior stayed the same.
- Verdict: improved. Inspected [Cinnamon Grove portrait before](sprint-shots/c906-390x844-before.png) / [after](sprint-shots/c906-390x844-after.png) and [Guanghan Palace landscape before](sprint-shots/c906-844x390-before.png) / [after](sprint-shots/c906-844x390-after.png). Both show the precise restart destination and retained progress. This fills a gap in landscape, where the live HUD is hidden during pause. The three lines and both choices fit in each orientation.
- Regression: 6/6 native pause guard, endless discard, retry inputs, Stats in Play, Story voice and portrait framing. Pause guard verifies the text, backing fit, and restart retaining the level and pieces. Last full native 107/107 at 21:15 SGT.

### Cycle 907 (Dec 17) - show the last requirement for gold in the live HUD (74ee41d)
- What: the live gold objective keeps both goals until one is complete, then names only the number of meters or treats still needed. The goal thresholds, progress bar and unlock behavior are unchanged.
- Verdict: improved. Inspected [Classic portrait before](sprint-shots/c907-390x844-before.png) / [after](sprint-shots/c907-390x844-after.png) and [Chase landscape before](sprint-shots/c907-844x390-before.png) / [after](sprint-shots/c907-844x390-after.png). The staged captions shorten to 9M TO GO and 1 TREAT TO GO; both retain the original bar (173.52 and 162 logical px, respectively).
- Regression: 6/6 native near miss, shadow creep, systems, pause guard, Stats in Play and portrait framing. Near miss covers both goals open, one and two treats left, the last fractional meter and the unchanged cosmetic unlock. Last full native 107/107 at 21:15 SGT.

### Cycle 908 (Dec 17) - confirm that ending a Daily replay keeps the clear and streak (51d706a)
- What: restarting a Daily replay or returning to the main menu now says that the prior clear and streak are kept. The restart prompt calls the attempt a replay. The first-attempt prompt, restart and exit behavior are unchanged.
- Verdict: improved. Inspected [restart portrait before](sprint-shots/c908-390x844-before.png) / [after](sprint-shots/c908-390x844-after.png) and [exit landscape before](sprint-shots/c908-844x390-before.png) / [after](sprint-shots/c908-844x390-after.png). The new line fits on the backing above the unchanged buttons in both views.
- Regression: 6/6 native pause guard, Daily ritual, endless discard, compact moon layout, retry inputs and portrait framing. Pause guard confirms the first-attempt wording, then actually completes replay restart and exit and checks that the clear and streak survive both. Last full native 107/107 at 21:15 SGT.

### Cycle 909 (Dec 17) - name the active Story objective on the pause card (4dcb3d8)
- What: the first four Story pause cards name the current objective next to its progress. Neon Meadow states how much dew the launch pad needs; the next three levels name the bridge piece. Shadow Comet and the Guardian pause summaries are unchanged, as are all goals, scoring and timers.
- Verdict: improved. Inspected [Meadow portrait before](sprint-shots/c909-390x844-before.png) / [after](sprint-shots/c909-390x844-after.png) and [Storm Sea landscape before](sprint-shots/c909-844x390-before.png) / [after](sprint-shots/c909-844x390-after.png). The staged runs show Launch pad: 4 / 6 dew and Path to Tide Pearl: 59%; both messages fit on the backing above all existing controls.
- Regression: exact full native inventory 107/107 at 22:09 SGT (20/20, 26/26, 31/31, 30/30). Pause guard checks the Cinnamon Blossom label, Meadow dew requirement, backing fit and unchanged dew on resume. An early assertion had guessed the one-second display percentage incorrectly; the final check verifies the named objective without changing the existing truncation.

### Cycle 910 (Dec 17) - explain how to open the crossing on the Mission pause card (434c19b)
- What: the first Mission pause phase now connects its mochi count to opening the crossing and shows the score next to remaining hearts. The crossing trigger, later phases, and scoring are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c910-390x844-before.png) / [after](sprint-shots/c910-390x844-after.png) and [landscape before](sprint-shots/c910-844x390-before.png) / [after](sprint-shots/c910-844x390-after.png). Both staged counts (3/6 and 5/6) are tied to the crossing, and 1,284 pts fits above the unchanged buttons.
- Regression: 6/6 native pause guard, systems, crossing visual, Guardian feedback, compact moon layout and portrait framing. Pause guard checks the first-phase text and that phase, mochi, hearts and points stay unchanged on resume. Last full native 107/107 at 22:09 SGT.

### Cycle 911 (Dec 17) - keep Eclipse Key progress visible on the Shadow Comet pause card (9dd2285)
- What: the Shadow Comet pause card keeps the active Eclipse Key goal visible alongside the Shadow gap and hearts. Uses the same percentage already shown in play; no timing, danger warning or reward changes.
- Verdict: improved. Inspected [portrait before](sprint-shots/c911-390x844-before.png) / [after](sprint-shots/c911-390x844-after.png) and [landscape before](sprint-shots/c911-844x390-before.png) / [after](sprint-shots/c911-844x390-after.png). Both show 57% to the Eclipse Key without losing the 4.2m warning or 14.8m gap, respectively. All existing controls remain in place.
- Regression: 6/6 native pause guard, Shadow creep, Comet bridge, pearl and key, compact moon layout and portrait framing. Pause guard checks the 50% case alongside the danger warning and verifies that elapsed time, hearts and gap remain frozen on resume. Last full native 107/107 at 22:09 SGT.

### Cycle 912 (Dec 17) - put eclipse ring timing ahead of shield advice on pause (15ee1a1)
- What: paused Guardian fights now show the jump cue for a charging or incoming ring instead of generic shield advice. With no ring, the former shield cues still apply. Finale and attack behavior are unchanged.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c912-390x844-before.png) / [after](sprint-shots/c912-390x844-after.png) and [Mission landscape before](sprint-shots/c912-844x390-before.png) / [after](sprint-shots/c912-844x390-after.png). Captures advance the actual ring sequence. Both cues fit below the unchanged hearts and Guardian HP without moving the controls.
- Regression: 6/6 native eclipse rings, pause guard, Guardian feedback, Guardian in-flight HUD, star storm and compact moon layout. The ring test checks both messages and verifies the telegraph clock and launched ring position still freeze. Last full native 107/107 at 22:09 SGT.

### Cycle 913 (Dec 17) - keep the aimed bolt dodge cue on the Guardian pause card (ec932b4)
- What: Story pause names the targeted lane and dodge action during the aim or flight of a bolt. When a bolt is in the firing lane and the player is already clear, the message says to let it pass. Ring and finale cues still take priority; aim, shield and collision behavior are unchanged.
- Verdict: improved. Inspected [aim portrait before](sprint-shots/c913-390x844-before.png) / [after](sprint-shots/c913-390x844-after.png) and [flight landscape before](sprint-shots/c913-844x390-before.png) / [after](sprint-shots/c913-844x390-after.png). The camera fixture advances the actual bolt sequence; the new cue fits alongside the unchanged HP, hearts and controls.
- Regression: 6/6 native Guardian in-flight HUD, Guardian aim, eclipse rings, pause guard, star storm and compact moon layout. The in-flight suite checks both warnings and the unchanged aim clock while paused. Last full native 107/107 at 22:09 SGT.

### Cycle 914 (Dec 17) - show the active crossing and next moon when Story is paused (1256e0d)
- What: pause during a Story crossing now shows its own progress and destination instead of the already-complete chapter objective. The playable calm-water route keeps remaining hearts visible. Crossing timing, hazards, and the chapter checkpoint are unchanged.
- Verdict: improved. Inspected [Meadow portrait before](sprint-shots/c914-390x844-before.png) / [after](sprint-shots/c914-390x844-after.png) and [Storm Sea landscape before](sprint-shots/c914-844x390-before.png) / [after](sprint-shots/c914-844x390-after.png). Both actual crossings show 41%, name the next moon, and preserve all controls. The sea card still shows all three hearts.
- Regression: 6/6 native pearl and key, pause guard, crossing visual, campaign, compact moon layout and portrait framing. The pearl test checks the active crossing text and unchanged freeze, retry, and checkpoint completion under both graphics and motion settings. Last full native 107/107 at 22:09 SGT.

### Cycle 915 (Dec 17) - keep Frost Moon obstacle advice on the Mission pause card (71d0318)
- What: Phase 2 pause now names the Frost Moon Crossing and keeps the slide and jump advice available after the phase intro has faded. The Guardian countdown, score, and hearts still appear together. Nothing about the crossing or the fight has changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c915-390x844-before.png) / [after](sprint-shots/c915-390x844-after.png) and [landscape before](sprint-shots/c915-844x390-before.png) / [after](sprint-shots/c915-844x390-after.png). Both fixtures enter the actual crossing and pause after the intro. The new fourth line fits on both backings without moving the controls; the 12s and 1s countdown values are unchanged.
- Regression: exact full native inventory 107/107 at 23:06 SGT (20/20, 26/26, 31/31, 30/30). Pause guard checks the advice, backing fit and unchanged timer and score on resume.

### Cycle 916 (Dec 17) - name the Guardian firing lane on the pause card (b08c63d)
- What: during a usable shield opening, the pause card names the lane to move to or confirms that the player is already lined up. Warnings for incoming rings and bolts, the spent-opening cue and all fight timing are unchanged.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c916-390x844-before.png) / [after](sprint-shots/c916-390x844-after.png) and [Mission landscape before](sprint-shots/c916-844x390-before.png) / [after](sprint-shots/c916-844x390-after.png). The fixture advances each real fight to its first opening. The move-left cue and lined-up cue both fit with the same health, hearts and controls above the same scene.
- Regression: 6/6 native Guardian in-flight HUD, Guardian aim, Guardian feedback, eclipse rings, pause guard and star storm. The in-flight test covers off-lane, lined-up, spent opening and bolt priorities. Last full native 107/107 at 23:06 SGT.

### Cycle 917 (Dec 17) - show meters left to clear or finish the Daily run on pause (a1cc037)
- What: the pause card shows the remaining distance rather than asking players to subtract it. First attempts say how far to clear; replays say how far to finish without implying today's clear is lost. The 300m goal, replay route and streak rules are unchanged.
- Verdict: improved. Inspected [first attempt portrait before](sprint-shots/c917-390x844-before.png) / [after](sprint-shots/c917-390x844-after.png) and [replay landscape before](sprint-shots/c917-844x390-before.png) / [after](sprint-shots/c917-844x390-after.png). The staged 283.1m and 299.8m pauses now show 17m to clear and 1m to finish. Hearts, points, treats and all controls stay visible.
- Regression: 6/6 native pause guard, Daily ritual, endless discard, HUD telemetry, portrait framing and Stats in Play. Pause guard covers both counts, backing fit and retained streak after a replay discard. Last full native 107/107 at 23:06 SGT.

### Cycle 918 (Dec 17) - show actual shield protection instead of unused hearts on Daily pause (ce1a300)
- What: the pause card says Shield ready or No shield. Previously it showed three hearts even though Daily ends on the first unshielded hit. The meters remaining, route, collisions, score and streak are unchanged.
- Verdict: improved. Inspected [unshielded portrait before](sprint-shots/c918-390x844-before.png) / [after](sprint-shots/c918-390x844-after.png) and [shielded landscape before](sprint-shots/c918-844x390-before.png) / [after](sprint-shots/c918-844x390-after.png). The old card showed three hearts in both cases; the new card distinguishes actual one-hit protection, preserves the distance left and fits with all controls.
- Regression: 6/6 native Daily ritual, pause guard, endless discard, HUD telemetry, portrait framing and systems. Daily ritual invokes actual hit handling, proving that a shield is consumed while the run continues and the next unshielded hit ends it with the unused hearts counter unchanged. Last full native 107/107 at 23:06 SGT.

### Cycle 919 (Dec 17) - keep the endless mode and shield status visible on pause (27c99b2)
- What: Chill, Classic and Rush pause cards name the selected mode and tell the player whether the one-hit shield is active. They still show score, meters, treats and what remains for gold. Chase and the other modes retain their prior cards.
- Verdict: improved. Inspected [unshielded Classic portrait before](sprint-shots/c919-390x844-before.png) / [after](sprint-shots/c919-390x844-after.png) and [shielded Rush landscape before](sprint-shots/c919-844x390-before.png) / [after](sprint-shots/c919-844x390-after.png). The new line fits on both backings without hiding score, gold progress or controls. In landscape, the live HUD is hidden and the card is now enough to tell Rush from Classic.
- Regression: 6/6 native pause guard, systems, endless discard, near miss, portrait framing and Stats in Play. The pause test covers all three mode labels, shield state, gold progress and unchanged state on resume. Last full native 107/107 at 23:06 SGT.

### Cycle 920 (Dec 17) - explain how to push back the Shadow when pausing in danger (50fb881)
- What: when the existing too-close warning is active in Shadow Comet or Chase, the pause card now tells the player to collect treats to push the Shadow back. Safe-distance cards and all shadow and pickup behavior stay the same.
- Verdict: improved. Inspected [Shadow Comet portrait before](sprint-shots/c920-390x844-before.png) / [after](sprint-shots/c920-390x844-after.png) and [Chase landscape before](sprint-shots/c920-844x390-before.png) / [after](sprint-shots/c920-844x390-after.png). At displayed gaps of 4.2m and 5.9m the new fifth line fits above the buttons and leaves the warning, hearts and objective information intact.
- Regression: 6/6 native pause guard, shadow creep, pearl and key, comet bridge, portrait framing and HUD telemetry. Pause guard verifies the advice at 5.99m, no advice at 6.0m, backing fit and unchanged gap on resume. Last full native 107/107 at 23:06 SGT.

### Cycle 921 (Dec 18) - explain that starlight is optional on the finale pause card (c8ca918)
- What: the Story and Mission finale cards now say that stars are a bonus and missing them is safe. The catch tally, Guardian victory and score rules are unchanged.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c921-390x844-before.png) / [after](sprint-shots/c921-390x844-after.png) and [Mission landscape before](sprint-shots/c921-844x390-before.png) / [after](sprint-shots/c921-844x390-after.png). With three stars and zero stars respectively, the added line clarifies the same victory and fits without moving the controls.
- Regression: exact full native inventory 107/107 at 00:06 SGT (20/20, 26/26, 31/31, 30/30). Star storm validates the pause cue alongside the unchanged catch tally, frozen finale and zero-star finish.

### Cycle 922 (Dec 18) - tell players the Mission restart goes back to gathering mochi (cb18e43)
- What: the Mission restart confirmation names the mode and tells players who reached the crossing or Guardian that restarting returns them to Phase 1. Restart, keep-run, and attempt recording behave as before.
- Verdict: improved. Inspected [crossing portrait before](sprint-shots/c922-390x844-before.png) / [after](sprint-shots/c922-390x844-after.png) and [Guardian landscape before](sprint-shots/c922-844x390-before.png) / [after](sprint-shots/c922-844x390-after.png). Both captures enter the actual phases before pausing. The destination fits in both layouts and Keep Run and Discard & Restart stay in place.
- Regression: 6/6 native endless discard, pause guard, systems, Stats in Play, portrait framing and HUD telemetry. Endless discard checks Phase 2 and all six mochi stay intact at the first prompt, then verifies Phase 1 with zero mochi only after confirmation. Last full native 107/107 at 00:06 SGT.

### Cycle 923 (Dec 18) - show where the Shadow starts when confirming a Chase restart (fa8e5b4)
- What: the restart confirmation names Chase and says the Shadow starts 20m behind. Both the reset and the copy use the same starting gap, with no change to that gap or any restart behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c923-390x844-before.png) / [after](sprint-shots/c923-390x844-after.png) and [landscape before](sprint-shots/c923-844x390-before.png) / [after](sprint-shots/c923-844x390-after.png). The new line fits the backing without moving Keep Run or Discard & Restart.
- Regression: 6/6 native pause guard, endless discard, Shadow creep, Stats in Play, HUD telemetry and portrait framing. Pause guard verifies a 4.2m gap and 14 seconds stay intact through the prompt and Keep Run, and the measured gap returns to 20m at zero elapsed time on confirmed restart. Last full native 107/107 at 00:06 SGT.

### Cycle 924 (Dec 18) - match both Keep Run buttons during discard confirmation (7c55a53)
- What: the top-right button now says Keep Run during both discard prompts, matching the main action so players can see that either button keeps the current run. Normal Pause and Resume wording is unchanged.
- Verdict: improved. Inspected [restart portrait before](sprint-shots/c924-390x844-before.png) / [after](sprint-shots/c924-390x844-after.png) and [exit landscape before](sprint-shots/c924-844x390-before.png) / [after](sprint-shots/c924-844x390-after.png). The corner button fits the new label at the same right margin, clear of the HUD and confirmation. The first width attempt reached the edge and was reworked before these captures.
- Regression: 6/6 native pause guard, endless discard, retry inputs, HUD telemetry, portrait framing and popup focus. Pause guard presses the actual corner button and verifies that the prompt clears and elapsed time stays put. It also checks the right inset and return to normal label and width. Last full native 107/107 at 00:06 SGT.

### Cycle 925 (Dec 18) - show how to line up while the Guardian shield is closed (79f1f89)
- What: when there is no bolt or ring warning, the closed-shield pause card names the lane to line up in, or confirms that the player is already lined up. It still says the shield is closed and does not tell the player to fire. Flight warnings, the opening timing and all combat behavior are unchanged.
- Verdict: improved. Inspected the first closed window in Mission, [portrait before](sprint-shots/c925-390x844-before.png) / [after](sprint-shots/c925-390x844-after.png) and [landscape before](sprint-shots/c925-844x390-before.png) / [after](sprint-shots/c925-844x390-after.png). The cue tells players where to line up instead of only saying wait. It fits the backing without moving the buttons. A separate Story check retained the center bolt warning.
- Regression: 6/6 native Guardian in-flight HUD and aim, Eclipse rings, starlight finale, pause guard and portrait framing. Guardian in-flight HUD checks a real Mission opening: center gets the left-lane cue, left gets the aligned waiting cue, and a fire cue appears only when the shield opens. Last full native 107/107 at 00:06 SGT.

### Cycle 926 (Dec 18) - tell players their earned Gold still counts when leaving a run (448af90)
- What: the restart and exit confirmations say that an earned Gold goal still counts. The note appears only after Gold is earned in Chill, Classic, Rush or Chase. Goal, saving and discard behavior are unchanged.
- Verdict: improved. Inspected [restart portrait before](sprint-shots/c926-390x844-before.png) / [after](sprint-shots/c926-390x844-after.png) and [exit landscape before](sprint-shots/c926-844x390-before.png) / [after](sprint-shots/c926-844x390-after.png). The note fits the backing and makes clear that ending the attempt does not forfeit Gold.
- Regression: 6/6 native endless discard, pause guard, retry inputs, Stats in Play, portrait framing and run totals. Endless discard uses the live Gold award path, verifies no record write at the first prompt, and measures exactly one added Gold on each confirmed exit. Last full native 107/107 at 00:06 SGT.

### Cycle 927 (Dec 18) - show that Mission completion counts when leaving the finale (7f6c37c)
- What: after the Guardian is calmed in Mission, both discard confirmations explain that the completion still counts. Restart still names Phase 1, and the warning that the active run will end remains. No changes to rewards, records or gameplay.
- Verdict: improved. Inspected [restart portrait before](sprint-shots/c927-390x844-before.png) / [after](sprint-shots/c927-390x844-after.png) and [exit landscape before](sprint-shots/c927-844x390-before.png) / [after](sprint-shots/c927-844x390-after.png). Both captures enter the real finale with a successful final shot. The new line fits without moving the controls.
- Regression: 6/6 native endless discard, pause guard, Guardian in-flight HUD, star storm, Stats in Play and portrait framing. Endless discard advances to Phase 3, fires the final shot, and verifies that both paths add one completion only after confirmation. Last full native 107/107 at 00:57:44 SGT (cycle 926).

### Cycle 928 (Dec 18) - keep the active magnet timer visible on endless pause (fba1f68)
- What: Chill, Classic and Rush show an active magnet's remaining time beside the shield state on pause. It stays off the card when inactive. No change to magnet duration, pickups or timing.
- Verdict: improved. Inspected [Classic portrait before](sprint-shots/c928-390x844-before.png) / [after](sprint-shots/c928-390x844-after.png) and [Rush landscape before](sprint-shots/c928-844x390-before.png) / [after](sprint-shots/c928-844x390-after.png) after the real three-treat activation. Magnet 3.0s fits beside both shield states with no movement or wrapping of the controls or Gold goal.
- Regression: 6/6 native systems, pause guard, game feel, HUD telemetry, portrait framing and endless discard. Systems verifies that the timer remains frozen while paused, drains only after resuming, and disappears when inactive. Last full native 107/107 at 00:57:44 SGT (cycle 926).

### Cycle 929 (Dec 18) - keep magnet time visible alongside the Shadow warning on Chase pause (c740f80)
- What: active magnet time is visible while paused in Chase alongside the danger, remaining hearts, Gold goal and treat advice. The timer is omitted when inactive. No change to magnet or Shadow behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c929-390x844-before.png) / [after](sprint-shots/c929-390x844-after.png) and [landscape before](sprint-shots/c929-844x390-before.png) / [after](sprint-shots/c929-844x390-after.png) after the actual three-treat activation, with one heart and the Shadow 5.7m behind. The extra line fits; the shorter landscape layout shifts the button stack down slightly to keep all of it visible and clear of the text.
- Regression: 6/6 native systems, pause guard, Shadow creep, HUD telemetry, portrait framing and endless discard. Shadow creep verifies a 1.5s timer and a 5.7m gap hold steady while paused and the timer line is absent when inactive. Last full native 107/107 at 00:57:44 SGT (cycle 926).

### Cycle 930 (Dec 18) - keep held shield status visible while pausing Chase (e0ed6d9)
- What: the Chase pause card shows a held shield, sharing the magnet row if both are active. The Shadow distance, heart count and treat advice stay visible. No change to hit protection, magnet or Shadow behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c930-390x844-before.png) / [after](sprint-shots/c930-390x844-after.png) with just the shield and [landscape before](sprint-shots/c930-844x390-before.png) / [after](sprint-shots/c930-844x390-after.png) with both items after live pickups. Both fit inside the backing without moving the controls. The status does not imply a shield stops a Shadow catch.
- Regression: 6/6 native systems, pause guard, Shadow creep, HUD telemetry, portrait framing and endless discard. Shadow creep verifies an obstacle hit uses the shield while leaving the heart and gap intact, then shows only the magnet on re-pause. Last full native 107/107 at 00:57:44 SGT (cycle 926).

### Cycle 931 (Dec 18) - keep unfinished treat chains visible on endless pause (eca9eac)
- What: Chill, Classic and Rush show the chain count and frozen time remaining beside the shield state when a chain is active and no magnet is running. The magnet takes priority when active. No change to chain timing, rewards, Gold or collision behavior.
- Verdict: improved. Inspected [Classic portrait before](sprint-shots/c931-390x844-before.png) / [after](sprint-shots/c931-390x844-after.png) and [Rush landscape before](sprint-shots/c931-844x390-before.png) / [after](sprint-shots/c931-844x390-after.png) after two actual treat pickups. The 2/3 count and 4.0s time are legible with either shield state and fit without moving the controls.
- Regression: 6/6 native systems, pause guard, game feel, HUD telemetry, portrait framing and endless discard. Systems verifies the real two-treat chain holds its exact count and timer during paused processing, the third treat gives the existing 25-point bonus and magnet, and the chain cue is absent after completion. Prior full native 107/107 at 00:57:44 SGT (cycle 926).

### Cycle 932 (Dec 18) - show the frozen treat chain when pausing Chase (e6c2246)
- What: active Chase chains show their count and remaining time on pause, sharing the shield line when held. An active magnet still takes priority. Shadow distance, heart count and retreat advice remain visible. No change to chain or Shadow rules.
- Verdict: improved. Inspected [portrait before](sprint-shots/c932-390x844-before.png) / [after](sprint-shots/c932-390x844-after.png) and [landscape before](sprint-shots/c932-844x390-before.png) / [after](sprint-shots/c932-844x390-after.png) after two real treat pickups, with one heart and the Shadow 5.7m away. The new 2/3, 4.0s cue fits alone in portrait and beside the held shield in landscape without moving controls or losing the warning.
- Regression: 6/6 native systems, Shadow creep, pause guard, HUD telemetry, portrait framing and endless discard. Shadow creep verifies that the chain count, 2.25s remaining time and 5.7m distance stay fixed on pause, and the line disappears when the chain clears. Latest full native 107/107 at 01:48:44 SGT on cycle 931, exact test inventory.

### Cycle 933 (Dec 18) - show the saved best score when pausing a Daily replay (33ec335)
- What: once today's route is cleared, pausing a replay shows the saved Daily best below the current score for comparison. A first attempt still puts the clear goal first. Comma grouping matches the live score HUD and the treat count uses singular when appropriate. No changes to records, goals or streak rules.
- Verdict: improved. Inspected [first attempt portrait before](sprint-shots/c933-390x844-before.png) / [after](sprint-shots/c933-390x844-after.png) and [replay landscape before](sprint-shots/c933-844x390-before.png) / [after](sprint-shots/c933-844x390-after.png). The replay follows a recorded 300m clear, showing 1,284 current against 1,842 saved, while the distance-to-finish and shield remain visible and controls do not move.
- Regression: 6/6 native Daily ritual, pause guard, HUD telemetry, portrait framing, Stats in Play and endless discard. Daily ritual checks the saved best after a scored replay and that pausing leaves that best and the streak unchanged. Pause guard checks the comparison is absent before today's clear. Latest full native 107/107 at 01:48:44 SGT (cycle 931).

### Cycle 934 (Dec 18) - explain the Guardian two-hit limit on pause (f5880e6)
- What: once both hits have landed and the Guardian shield still looks open, pause explains the existing two-hit limit instead of only saying to wait. Other shield states, the priority of attack warnings and all combat rules are unchanged.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c934-390x844-before.png) / [after](sprint-shots/c934-390x844-after.png) and [Mission landscape before](sprint-shots/c934-844x390-before.png) / [after](sprint-shots/c934-844x390-after.png) after two actual shots lowered HP by exactly two while the shield remained open. The explanation fits without moving controls and removes the apparent contradiction between an opening and a wait cue.
- Regression: 7/7 native Guardian in-flight HUD, feedback and aim, star storm, Eclipse rings, pause guard and portrait framing. Star storm checks the wording after two live Mission hits and confirms it clears when the next opening resets the hit count. Latest full native 107/107 at 01:48:44 SGT (cycle 931).

### Cycle 935 (Dec 18) - call out the final Guardian hit on pause (e490209)
- What: during a usable opening, the pause card names the final hit when the Guardian has one health left, matching the live HUD while preserving the lane-specific cue. Closed or spent openings, bolt and ring warnings, and combat rules remain unchanged.
- Verdict: improved. Inspected [aligned Story portrait before](sprint-shots/c935-390x844-before.png) / [after](sprint-shots/c935-390x844-after.png) and [off-lane Mission landscape before](sprint-shots/c935-844x390-before.png) / [after](sprint-shots/c935-844x390-after.png) after landed shots reduced HP to one. Both fit without moving the controls, and the Mission cue still names the right lane.
- Regression: 7/7 native Guardian in-flight HUD, feedback and aim, star storm, Eclipse rings, pause guard and portrait framing. Guardian feedback verifies aligned and unaligned final-hit cues after real shots and a fresh opening. Latest full native 107/107 at 01:48:44 SGT (cycle 931).

### Cycle 936 (Dec 18) - keep elapsed run time visible on endless pause (1c69c0b)
- What: Chill, Classic and Rush pause cards show elapsed run time along with the existing Gold goal. The same time format as the live HUD makes it readable even when the landscape pause hides the HUD. No change to timing, goals or records.
- Verdict: improved. Inspected [Classic portrait before](sprint-shots/c936-390x844-before.png) / [after](sprint-shots/c936-390x844-after.png) and [Rush landscape before](sprint-shots/c936-844x390-before.png) / [after](sprint-shots/c936-844x390-after.png). The 16s and 1m 04s labels distinguish elapsed time from the 4.0s chain countdown and fit beside both Gold hints without moving controls.
- Regression: 6/6 native systems, pause guard, Stats in Play, HUD telemetry, portrait framing and endless discard. Pause guard checks both formats, existing Gold and shield cues, and confirms elapsed stays fixed during two seconds of paused processing. Latest full native 107/107 at 02:38:23 SGT (cycle 935, exact inventory).

### Cycle 937 (Dec 18) - keep elapsed run time visible on Chase pause (6e30e5a)
- What: Chase pause shows the run's elapsed time next to the Gold goal, including after the goal is awarded. Time is labeled separately from the Shadow distance and power-up countdown. No change to timing, Gold, Shadow or records.
- Verdict: improved. Inspected [portrait before](sprint-shots/c937-390x844-before.png) / [after](sprint-shots/c937-390x844-after.png) before Gold and [landscape before](sprint-shots/c937-844x390-before.png) / [after](sprint-shots/c937-844x390-after.png) after the real Gold award at 250m and 10 treats. The 16s and 1m 09s labels fit while the 5.7m Shadow warning, one heart, chain and controls remain legible.
- Regression: 6/6 native Shadow creep, pause guard, Stats in Play, HUD telemetry, portrait framing and endless discard. Shadow creep verifies the displayed long time with Gold complete and that elapsed, magnet and Shadow gap all stay fixed during paused processing. Latest full native 107/107 at 02:38:23 SGT (cycle 935).

### Cycle 938 (Dec 18) - keep the Daily run clock visible on pause (c6fc504)
- What: Daily pause now shows elapsed time beside the score and treats. The separate label distinguishes time already run from distance left to clear, and is visible when the landscape pause hides the live HUD. No change to the timer, route, streak or score.
- Verdict: improved. Inspected [first-attempt portrait before](sprint-shots/c938-390x844-before.png) / [after](sprint-shots/c938-390x844-after.png) and [replay landscape before](sprint-shots/c938-844x390-before.png) / [after](sprint-shots/c938-844x390-after.png) after a real Daily clear. The 16s and 1m 08s labels fit without moving controls or losing the shield, remaining distance or replay best.
- Regression: 6/6 native Daily ritual, pause guard, HUD telemetry, portrait framing, Stats in Play and endless discard. Checks cover both formats, keeping 68.9s fixed during paused processing, and preserving the saved best and streak. Latest full native 107/107 at 02:38:23 SGT (cycle 935).

### Cycle 939 (Dec 18) - keep the Story run clock visible on early-level pause (3d1315e)
- What: when paused in the first four Story levels outside a crossing, show elapsed time next to the current path or launch-pad goal. This preserves the live clock in landscape where the normal HUD is hidden. Crossing, Shadow and Guardian pause cards and all play rules are unchanged.
- Verdict: improved. Inspected [Meadow portrait before](sprint-shots/c939-390x844-before.png) / [after](sprint-shots/c939-390x844-after.png) and [Cinnamon Grove landscape before](sprint-shots/c939-844x390-before.png) / [after](sprint-shots/c939-844x390-after.png). Time 7s agrees with the live HUD; Time 16s stays visible without the live HUD, alongside 64% progress. Controls did not move, and the goals, hearts, bridge progress and points remain readable.
- Regression: 6/6 native pause guard, Story voice, HUD telemetry, portrait framing, Stats in Play and endless discard. Pause guard checks the clock beside each goal type and confirms two seconds of paused processing leave the Story clock unchanged. Latest full native 107/107 at 02:38:23 SGT (cycle 935).

### Cycle 940 (Dec 18) - keep the Story clock visible during Shadow Comet pause (7546763)
- What: the paused Shadow Comet card shows elapsed time beside progress to the Eclipse Key, including when landscape hides the live clock. Shadow distance, hearts and near-Shadow advice stay on their own rows. No change to danger, timing or progression.
- Verdict: improved. Inspected [portrait before](sprint-shots/c940-390x844-before.png) / [after](sprint-shots/c940-390x844-after.png) with a 12.6m gap and [landscape before](sprint-shots/c940-844x390-before.png) / [after](sprint-shots/c940-844x390-after.png) with a 4.2m gap. Time 14s matches the live clock, and Time 26s fits without moving the controls or hiding the warning or treat advice.
- Regression: full native 107/107 at 03:28:04 SGT, exact inventory in four batches. The pause guard verifies the close-gap version and checks that neither the clock nor the gap advances while paused.

### Cycle 941 (Dec 18) - show elapsed time when pausing the Mission mochi hunt (c4a2c56)
- What: phase 1 Mission pause keeps the run clock visible beside hearts and points. The mochi goal stays on its own line; the crossing, Guardian and all timers are unchanged.
- Verdict: improved. Inspected [early portrait before](sprint-shots/c941-390x844-before.png) / [after](sprint-shots/c941-390x844-after.png) and [near-goal landscape before](sprint-shots/c941-844x390-before.png) / [after](sprint-shots/c941-844x390-after.png). Time 3s matches the HUD in portrait, and Time 1m 07s is now visible even when the HUD is hidden. No movement of controls or loss of the goal, hearts or points.
- Regression: 6/6 native pause guard, systems, HUD telemetry, portrait framing, Stats in Play and endless discard. Pause guard checks the minute-and-second format and the clock remains fixed at 67.9s during paused processing. Latest full native 107/107 at 03:28:04 SGT (cycle 940).

### Cycle 942 (Dec 18) - separate elapsed Mission time from the crossing countdown on pause (d9e05be)
- What: the Frost Moon Crossing pause card gives the Guardian countdown its own line and adds the elapsed run clock beside hearts and points. The slide and jump instructions still appear below both clocks. No change to timers or play rules.
- Verdict: improved. Inspected [portrait before](sprint-shots/c942-390x844-before.png) / [after](sprint-shots/c942-390x844-after.png) and [landscape before](sprint-shots/c942-844x390-before.png) / [after](sprint-shots/c942-844x390-after.png). At 16s elapsed with 15s until the Guardian, and 1m 24s elapsed with 2s to go, the two clocks read distinctly and the card fits without moving the controls.
- Regression: 6/6 native pause guard, systems, HUD telemetry, portrait framing, Stats in Play and endless discard. Pause guard confirms the countdown and elapsed timers both stay fixed during paused processing. Latest full native 107/107 at 03:28:04 SGT (cycle 940).

### Cycle 943 (Dec 18) - keep the run clock visible during a paused Guardian fight (4db640d)
- What: the active Guardian pause card keeps elapsed time visible beside Guardian HP and player hearts in Story and Mission. The live combat hint retains its separate row. No change to openings, warnings, timers or the star-storm finale card.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c943-390x844-before.png) / [after](sprint-shots/c943-390x844-after.png) and [Mission landscape before](sprint-shots/c943-844x390-before.png) / [after](sprint-shots/c943-844x390-after.png), after landed shots reached an actual final-hit state and the fixture set representative elapsed times. Time 22s matches the live HUD, and Time 1m 09s is visible in landscape without moving the controls or crowding the lane instruction.
- Regression: 7/7 native Guardian in-flight HUD, feedback, aim, star storm, Eclipse rings, pause guard and portrait framing. Guardian feedback checks that both the run and fight clocks stay fixed while paused and that the original final-hit cues remain. Latest full native 107/107 at 03:28:04 SGT (cycle 940).

### Cycle 944 (Dec 18) - remind paused Storm Sea players how to clear crossing hazards (57dc5e9)
- What: the playable Storm Sea crossing pause card tells the player to jump waves and slide under arches. Scripted bridge crossings stay hands-off; controls, collisions and progression are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c944-390x844-before.png) / [after](sprint-shots/c944-390x844-after.png) at 44% toward the wave and [landscape before](sprint-shots/c944-844x390-before.png) / [after](sprint-shots/c944-844x390-after.png) at 73% toward the arch. The reminder fits without moving the controls or losing crossing progress, destination or hearts.
- Regression: 6/6 native Pearl Key, pause guard, Story voice, HUD telemetry, portrait framing and Stats in Play. Pearl Key confirms the hint is shown only for the playable crossing, and verifies that jumping the wave and sliding under the arch each protect hearts. Latest full native 107/107 at 03:28:04 SGT (cycle 940).

### Cycle 945 (Dec 18) - explain that scripted Story crossings need no moves (e35565f)
- What: the scripted Story bridge pause card tells players that no moves are needed after resuming. The playable Storm Sea crossing keeps its separate hazard advice. No change to movement, timings or unlocks.
- Verdict: improved. Inspected [Meadow portrait before](sprint-shots/c945-390x844-before.png) / [after](sprint-shots/c945-390x844-after.png) at mid-hop and [Cinnamon Grove landscape before](sprint-shots/c945-844x390-before.png) / [after](sprint-shots/c945-844x390-after.png) on the bridge. The extra line fits without moving controls and keeps progress and the destination visible.
- Regression: 6/6 native Pearl Key, pause guard, Story voice, HUD telemetry, portrait framing and Stats in Play. Pearl Key resumes a scripted crossing and checks it advances without input, while the playable crossing retains its hazard instructions. Latest full native 107/107 at 03:28:04 SGT (cycle 940).

### Cycle 946 (Dec 18) - show earned starlight bonus points on finale pause (f030cdd)
- What: pausing the star storm shows the points already earned beside the star tally after the first catch. The zero-star card stays uncluttered and the existing reminder that missing is safe stays visible. No change to scoring or catches.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c946-390x844-before.png) / [after](sprint-shots/c946-390x844-after.png) after one catch and [Mission landscape before](sprint-shots/c946-844x390-before.png) / [after](sprint-shots/c946-844x390-after.png) after three catches. Live star collisions produce +10 and +30 bonus points; both labels fit without moving controls.
- Regression: 6/6 native star storm, Pearl Key, Guardian feedback, pause guard, portrait framing and Stats in Play on the change. Star storm checks the zero and single-star rows, and Pearl Key checks the existing results breakdown that shares the same bonus calculation. Full native 107/107 at 04:27:51 SGT on cycle 945 (17d151a), exact inventory.

### Cycle 947 (Dec 18) - identify the live starlight bonus and keep its points visible (1140e14)
- What: the running finale calls out that catching starlight is a bonus before the first catch, then shows the catch count and the total bonus in the progress line. The pickup cue still shows points for the individual catch. No change to scoring, spawning, timing or controls.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c947-390x844-before.png) / [after](sprint-shots/c947-390x844-after.png) before any catches and [Mission landscape before](sprint-shots/c947-844x390-before.png) / [after](sprint-shots/c947-844x390-after.png) after three live pickup collisions. The zero tally is replaced by a bonus invitation; after three catches the live header shows +30 total alongside the separate +10 pickup cue. Both fit the existing backing without moving the controls. The capture enters the finale directly; the star storm regression checks the handoff from combat.
- Regression: 6/6 native star storm, Pearl Key, Guardian feedback, pause guard, portrait framing and Stats in Play. Star storm checks the exact zero and one-catch live labels. Latest full native 107/107 at 04:27:51 SGT (cycle 945).

### Cycle 948 (Dec 18) - make Mission results clear that starlight was optional (b51aded)
- What: after a successful Mission with no catches, the result confirms the Guardian was calmed and that starlight was optional. If stars were caught, the message names the bonus count with the right singular or plural. The stored outcome and scoring are unchanged.
- Verdict: improved. Inspected [zero-catch portrait before](sprint-shots/c948-390x844-before.png) / [after](sprint-shots/c948-390x844-after.png) and [one-catch landscape before](sprint-shots/c948-844x390-before.png) / [after](sprint-shots/c948-844x390-after.png). The 140-point clear reads as complete without a zero tally. The 150-point clear credits one bonus star and still shows +10 starlight in the breakdown. The copy fits without moving results controls. The fixture enters the finale directly and takes both runs through the live timer and results path.
- Regression: 6/6 native star storm, Pearl Key, Guardian feedback, pause guard, portrait framing and Stats in Play. Star storm verifies that the zero-catch result from the actual Mission combat handoff is still a clear. Pearl Key checks that the tally matches the catches and the stored outcome stays intact. Latest full native 107/107 at 04:27:51 SGT (cycle 945).

### Cycle 949 (Dec 18) - carry the starlight reward onto the Story reunion card (087fb3b)
- What: the Story reunion card now acknowledges any stars caught and the bonus points they earned. No new line after a zero-catch finale. The dialogue, illustration, score, and story completion remain as before.
- Verdict: improved. Inspected large-text [320x568 portrait before](sprint-shots/c949-320x568-before.png) / [after](sprint-shots/c949-320x568-after.png) and [844x390 landscape before](sprint-shots/c949-844x390-before.png) / [after](sprint-shots/c949-844x390-after.png). Three live pickups carry through to the ending as 3 bonus stars and +30 points, on their own line beneath the unchanged dialogue with clear space before the buttons. The fixture starts in the finale and lets the live timer end it.
- Regression: 6/6 native reunion card, reunion scene, Story voice, Star Storm, portrait framing and Stats in Play. Reunion card covers the zero and singular summaries on the reused card across four layouts, light mode, large text, focus and action checks. Latest full native 107/107 at 04:27:51 SGT (cycle 945).

### Cycle 950 (Dec 18) - keep a steady starlight ground marker in reduced motion (de341b8)
- What: reduced motion keeps the gold disc under each falling star so players can see its lane while it is above the track. The disc follows the star without pulsing. The extra streak stays disabled in reduced motion and light mode still omits the disc. Star movement, collision and points are unchanged.
- Verdict: improved. Inspected [left-lane portrait before](sprint-shots/c950-390x844-before.png) / [after](sprint-shots/c950-390x844-after.png) and [right-lane landscape before](sprint-shots/c950-844x390-before.png) / [after](sprint-shots/c950-844x390-after.png). The ground cue marks the correct side in both views even with the star high near scenery. The fixture positions a normally spawned star for visibility, with reduced motion enabled in both versions.
- Regression: 6/6 native Star Storm, reunion scene, Pearl Key, game feel, portrait framing and tuning margins. Star Storm verifies the marker advances with the star, stays on the ground with constant alpha 0.5, does not add a trail, and hides under light mode. Latest full native 107/107 at 04:27:51 SGT (cycle 945).

### Cycle 951 (Dec 18) - remove the Guardian shield cue during the starlight finale (ea2b490)
- What: the bright combat ring is hidden when the Guardian is calmed, so it does not keep suggesting an open firing window once shooting has ended. The Guardian's mask stays visible, and combat, score and finale timing are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c951-390x844-before.png) / [after](sprint-shots/c951-390x844-after.png) and [landscape before](sprint-shots/c951-844x390-before.png) / [after](sprint-shots/c951-844x390-after.png). After a landed final shot, the mint ring disappears while the Guardian, reunion scene and bonus message remain. The fixture moves the Guardian closer after the final hit to make the ring comparison legible.
- Regression: full native 107/107 at 05:19:04 SGT, exact root-suite inventory in four batches. Star Storm checks the ring hides and the mask remains visible after the actual calming shot.

### Cycle 952 (Dec 18) - call out simultaneous starlight catches (678ed25)
- What: the short pickup message names double and triple catches instead of just repeating the points. The total stays separate. Single catches, sound, point values and timing are unchanged. No new motion or flash.
- Verdict: improved. Inspected [double-catch portrait before](sprint-shots/c952-390x844-before.png) / [after](sprint-shots/c952-390x844-after.png) and [triple-catch landscape before](sprint-shots/c952-844x390-before.png) / [after](sprint-shots/c952-844x390-after.png), using reduced motion. Both callouts fit the existing status strip. The capture puts normally spawned stars within reach together and uses the live collision path.
- Regression: 6/6 native Star Storm, Pearl Key, Guardian feedback, pause guard, portrait framing and Stats in Play. Star Storm verifies an existing single catch and a later double with +20 while the total is three catches and +30. Latest full native 107/107 at 05:19:04 SGT (cycle 951).

### Cycle 953 (Dec 18) - keep the run clock visible on finale pause (99e585a)
- What: the paused starlight finale keeps the run clock beside the catch tally and bonus, matching the clock shown on the pause card during the fight. The safe-miss reminder stays on its own line. Timers and play rules are unchanged.
- Verdict: improved. Inspected [Story portrait before](sprint-shots/c953-390x844-before.png) / [after](sprint-shots/c953-390x844-after.png) and [Mission landscape before](sprint-shots/c953-844x390-before.png) / [after](sprint-shots/c953-844x390-after.png). Time 1m 12s matches the live HUD, and Time 2m 11s stays visible when landscape hides that HUD. Also inspected [320x568 with large text](sprint-shots/c953-320x568-after.png); the line fits and the controls stay clear. Capture sets representative elapsed times after live pickups.
- Regression: 6/6 native Star Storm, Pearl Key, Guardian feedback, pause guard, portrait framing and Stats in Play. Star Storm verifies the displayed time matches the run clock and that both the clock and storm age stay fixed during pause. Latest full native 107/107 at 05:19:04 SGT (cycle 951).

### Cycle 954 (Dec 18) - keep Mission crossing instructions visible after the intro (96d7043)
- What: a one-line slide/jump reminder stays on the live Frost Moon Crossing after the entry banner ends. The Guardian countdown and meter remain visible, and the fight replaces the reminder with its own instructions. No change to timers, hazards or controls.
- Verdict: improved. Inspected [portrait before](sprint-shots/c954-390x844-before.png) / [after](sprint-shots/c954-390x844-after.png) with 13s left and [landscape before](sprint-shots/c954-844x390-before.png) / [after](sprint-shots/c954-844x390-after.png) with 8s left and the midpoint cue active. The reminder is readable with the countdown, and controls and the nearby track stay clear. The capture advances the real phase clock with obstacle spawning held off for a deterministic comparison.
- Regression: 6/6 native systems, Pearl Key, Guardian feedback, pause guard, portrait framing and Stats in Play. Systems verifies the shorter reminder after the four-second intro, the midpoint cue and countdown meter, and its replacement when the fight begins. Latest full native 107/107 at 05:19:04 SGT (cycle 951).

### Cycle 955 (Dec 18) - teach the first obstacle in the Mission opening (7e691fd)
- What: the live Mission opening tells players to jump low blocks while collecting six mochi. The next line still tells them to last until the Guardian wakes; the Frost Moon is named when phase 2 starts. No change to hazards, controls or timings.
- Verdict: improved. Inspected [portrait before](sprint-shots/c955-390x844-before.png) / [after](sprint-shots/c955-390x844-after.png) and [landscape before](sprint-shots/c955-844x390-before.png) / [after](sprint-shots/c955-844x390-after.png) from the live first phase. A longer wording overlapped the count and was discarded. The final two short lines fit above the count and controls in both views.
- Regression: 6/6 native systems, Stats in Play, pause guard, How to Play, portrait framing and Guardian feedback. Systems checks the opening copy and existing phase handoffs. Latest full native 107/107 at 05:19:04 SGT (cycle 951).

### Cycle 956 (Dec 18) - give a specific alignment cue while the Mission Guardian's shield is closed (247cda2)
- What: the Mission fight names the lane to line up in and confirms when the player is already there. The cue still says the shield is closed. Ring warnings, open-shield cues and Story combat are unchanged; no changes to combat rules.
- Verdict: improved. Inspected [portrait before](sprint-shots/c956-390x844-before.png) / [after](sprint-shots/c956-390x844-after.png) from center with the Guardian on the right, and [landscape before](sprint-shots/c956-844x390-before.png) / [after](sprint-shots/c956-844x390-after.png) already in the correct lane. The specific action and confirmation both fit without moving the controls. The render skips the crossing wait and suppresses unrelated wave spawns.
- Regression: full native 107/107 at 06:09:16 SGT, exact root-suite inventory in four batches. Guardian in-flight HUD verifies the cue changes after a live lane input during the Mission fight and still gives way to opening and pause cues. Eclipse Rings verifies that the Mission warning still takes priority.

### Cycle 957 (Dec 18) - give a direct firing cue for the Mission Guardian opening (192f4aa)
- What: once the shield opens, the Mission HUD names the lane to move to before firing or says to fire now if lined up. The final-hit callout keeps the same distinction. Ring warnings and the two-hit-cap wait cue keep priority. No change to combat rules or timing.
- Verdict: improved. Inspected [center-lane portrait before](sprint-shots/c957-390x844-before.png) / [after](sprint-shots/c957-390x844-after.png) and [aligned landscape before](sprint-shots/c957-844x390-before.png) / [after](sprint-shots/c957-844x390-after.png) at the first opening. The specific actions fit alongside the opening tutorial, HP and controls. The capture skips the crossing wait, suppresses normal waves and uses a live lane input in landscape.
- Regression: 6/6 native Guardian in-flight HUD, Guardian feedback, Eclipse Rings, Star Storm, systems and portrait framing. The HUD test checks both cues during a live opening, the final-hit variants and the unchanged cap. Latest full native 107/107 at 06:09:16 SGT (cycle 956).

### Cycle 958 (Dec 18) - reserve the Mission FIRE highlight for aligned shots (899df69)
- What: during a Mission Guardian opening, FIRE stays white when the player still needs to line up, and keeps its mint cue when aligned. The dim tint still means the shield is closed or the opening has been used up. Input and shot rules are unchanged; no new animation.
- Verdict: improved. Inspected [off-lane portrait before](sprint-shots/c958-390x844-before.png) / [after](sprint-shots/c958-390x844-after.png) and [aligned landscape before](sprint-shots/c958-844x390-before.png) / [after](sprint-shots/c958-844x390-after.png) in reduced motion. The white label stays legible and no longer pulls against the move-left cue. The aligned mint screenshot remains unchanged.
- Regression: 6/6 native Guardian in-flight HUD, Guardian feedback, Eclipse Rings, Star Storm, systems and portrait framing. The HUD test verifies the tint change and firing copy after actual lane input during an opening. Latest full native 107/107 at 06:09:16 SGT (cycle 956).

### Cycle 959 (Dec 18) - teach the two-hit limit before the first Mission Guardian opening (c473758)
- What: the Mission wake banner tells players that only two hits land per opening, before a third shot can surprise them. It still tells them to match the lane and wait for an opening. No change to the hit cap, cooldown or encounter timing.
- Verdict: improved. Inspected [320x568 large-text before](sprint-shots/c959-320x568-before.png) / [after](sprint-shots/c959-320x568-after.png) and [landscape before](sprint-shots/c959-844x390-before.png) / [after](sprint-shots/c959-844x390-after.png) at the first live opening. The second line fits between the original advice and the live movement or firing cue. The controls and HP stay clear. The render skips the crossing wait and suppresses ordinary waves.
- Regression: 6/6 native Guardian in-flight HUD, Guardian feedback, Eclipse Rings, Pearl Key, systems and portrait framing. Systems verifies the new rule appears at combat entry with the same five-second banner, and Guardian in-flight HUD checks the existing cap cues. Latest full native 107/107 at 06:09:16 SGT (cycle 956).

### Cycle 960 (Dec 18) - explain optional starlight rewards in How to Play (1497434)
- What: the Guardian help explains that catching falling starlight earns bonus points and missing stars is safe. This matches Story and Mission without changing either ending.
- Verdict: improved. Inspected [portrait before](sprint-shots/c960-390x844-before.png) / [after](sprint-shots/c960-390x844-after.png) and [landscape before](sprint-shots/c960-844x390-before.png) / [after](sprint-shots/c960-844x390-after.png) at the bottom of the actual Help panel. The full instruction stays visible above the close button in both views.
- Regression: 6/6 native How to Play, Star Storm, Pearl Key, portrait framing, Stats in Play and pause guard. Help checks for both the reward and the safe miss; Star Storm verifies a zero-catch clear and earned bonus points. Latest full native 107/107 at 06:09:16 SGT (cycle 956).

### Cycle 961 (Dec 18) - identify the aimed Guardian bolt as a Story attack in Help (55023bc)
- What: the shared Guardian help says the lane-targeting bolt is a Story attack. The jump or lane-change advice stays, and the separate all-lane ring tip still applies to both fights. No change to either encounter.
- Verdict: improved. Inspected [portrait before](sprint-shots/c961-390x844-before.png) / [after](sprint-shots/c961-390x844-after.png) and [landscape before](sprint-shots/c961-844x390-before.png) / [after](sprint-shots/c961-844x390-after.png). The new mode label does not add a third line or crowd the ring and finale tips. Reused the cycle 960 Help capture.
- Regression: 6/6 native How to Play, Guardian Aim, Guardian in-flight HUD, Eclipse Rings, portrait framing and pause guard. The Help test verifies the Story label; the live fight code limits aimed bolt updates to the Story palace. Latest full native 107/107 at 06:09:16 SGT (cycle 956).

### Cycle 962 (Dec 18) - teach the Storm Sea exit in How to Play (65fa2ab)
- What: Story help says to jump waves and slide under arches after the Tide Pearl. This fills a gap in How to Play without changing the exit or its hazards.
- Verdict: improved. Inspected [portrait before](sprint-shots/c962-390x844-before.png) / [after](sprint-shots/c962-390x844-after.png) and [landscape before](sprint-shots/c962-844x390-before.png) / [after](sprint-shots/c962-844x390-after.png) in the live Help panel, scrolled to Story. The new tip wraps into two clear lines above Story Saves in both views with no overlap. The capture shows Help, not the playable crossing.
- Regression: full native 107/107 verified at 07:09:33 SGT, exact root-suite inventory in four batches. This was 17 seconds past the hourly checkpoint; no push in the gap. How to Play checks the crossing instruction in the Story section.

### Cycle 963 (Dec 18) - explain the Eclipse Key fight benefit in How to Play (857abac)
- What: Guardian help explains that in Story the Eclipse Key breaks one Guardian light before the fight. It makes the reward clear without changing either fight.
- Verdict: improved. Inspected the bottom of the actual Help panel in [portrait before](sprint-shots/c963-390x844-before.png) / [after](sprint-shots/c963-390x844-after.png) and [landscape before](sprint-shots/c963-844x390-before.png) / [after](sprint-shots/c963-844x390-after.png). The new two-line tip fits between the shield and bolt advice, with the whole Guardian section and close button still visible. Reused the cycle 960 Help capture.
- Regression: 6/6 native How to Play, Pearl and Key, Story Voice, Guardian Feedback, Star Storm and portrait framing. Pearl and Key verifies the live Story opening notice and three starting lights, with four unchanged in Mission. Latest full native 107/107 at 07:09:33 SGT (cycle 962).

### Cycle 964 (Dec 18) - explain magnet range and Chase availability in How to Play (3de4079)
- What: the modes guide explains that the magnet pulls in nearby treats and applies in Chase too. The three-treat chain and less-than-four-second gap remain in the instructions. No change to range, timing or scoring.
- Verdict: improved. Inspected [portrait before](sprint-shots/c964-390x844-before.png) / [after](sprint-shots/c964-390x844-after.png) and [landscape before](sprint-shots/c964-844x390-before.png) / [after](sprint-shots/c964-844x390-after.png) in the actual Help panel. The clearer magnet and existing shield instructions are fully visible in both. The paragraph wraps one line longer, so the last Mission line in landscape takes a small scroll. Reused the cycle 850 Help capture.
- Regression: 6/6 native How to Play, Systems, Shadow Creep, Stats in Play, Daily Ritual and portrait framing. Help checks the full new instruction; Systems exercises live activation after three treats and Shadow Creep covers the Chase magnet. Latest full native 107/107 at 07:09:33 SGT (cycle 962).

### Cycle 965 (Dec 18) - point touch players to the short lane swipe option (ed4e260)
- What: touch help names the Short Swipe option in Settings for players who find lane changes take too much finger movement. Existing jump, slide and touch-button instructions stay. No change to gesture thresholds or controls.
- Verdict: improved. Inspected the actual Touch section in [portrait before](sprint-shots/c965-390x844-before.png) / [after](sprint-shots/c965-390x844-after.png) and [landscape before](sprint-shots/c965-844x390-before.png) / [after](sprint-shots/c965-844x390-after.png). The tip wraps at two lines and all Touch instructions remain visible in both. Reused the cycle 853 Help capture.
- Regression: 6/6 native How to Play, Control Options, Touch Cancel, Gesture Fire, Settings Footer and portrait framing. Help checks the exact on-screen setting name; the live input handler uses its threshold for horizontal swipes only. Latest full native 107/107 at 07:09:33 SGT (cycle 962).

### Cycle 966 (Dec 18) - teach players to queue their next jump before landing (1b9c248)
- What: Keyboard help explains that a jump input just before landing lets Mochi jump again on touchdown. No change to input or jump timing.
- Verdict: improved. Inspected [portrait before](sprint-shots/c966-390x844-before.png) / [after](sprint-shots/c966-390x844-after.png) and [landscape before](sprint-shots/c966-844x390-before.png) / [after](sprint-shots/c966-844x390-after.png) in the actual How to Play panel. The full Keyboard section remains in view and the jump tip stays beside its keys. The Touch section starts two lines lower. Reused the cycle 849 Help capture.
- Regression: 6/6 native How to Play, Jump Buffer, Game Feel, Control Options, Popup Focus and portrait framing. Jump Buffer verifies that a queued input fires on landing and an input made too early expires. Latest full native 107/107 at 07:09:33 SGT (cycle 962).

### Cycle 967 (Dec 18) - explain when New Journey resets a Story save (d93905b)
- What: Story Saves now distinguishes retrying the current level from confirming ERASE SAVE & RESTART? on New Journey. It says where the reset puts the player. Save and menu behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c967-390x844-before.png) / [after](sprint-shots/c967-390x844-after.png) and [landscape before](sprint-shots/c967-844x390-before.png) / [after](sprint-shots/c967-844x390-after.png) in the actual Help panel. The new two-line warning fits between Retry and Backups, with the whole section visible in both views.
- Regression: full native 107/107 at 07:59:49 SGT, exact inventory across four batches. The Help test seeds a Story checkpoint with two pieces, presses the live New Journey button, reloads to verify both pieces are intact, then confirms and verifies the saved Meadow checkpoint with no pieces.

### Cycle 968 (Dec 18) - show how to resume a saved Story journey (eaf2927)
- What: the checkpoint guide names both menu steps: choose Story in the same browser profile and press RESUME JOURNEY. This helps players get back to Story even if the menu remembered another mode. No change to saving or mode selection.
- Verdict: improved. Inspected [portrait before](sprint-shots/c968-390x844-before.png) / [after](sprint-shots/c968-390x844-after.png) and [landscape before](sprint-shots/c968-844x390-before.png) / [after](sprint-shots/c968-844x390-after.png). The added steps fit in the same three lines in both views, without moving Retry, New Journey or Backups. Reused the cycle 967 Help capture.
- Regression: 6/6 native How to Play, Remember Mode, Verified Save, Pause Guard, Browser Save and portrait framing. The Help test seeds a two-piece checkpoint, switches the menu to Chase and back to Story, and presses RESUME JOURNEY to verify the saved level and both pieces. Latest full native 107/107 at 07:59:49 SGT (cycle 967).

### Cycle 969 (Dec 18) - explain the near-miss bonus in the track guide (56bc178)
- What: Read the Track explains that a close ground dodge around a tall obstacle can earn a near-miss bonus in Chill, Classic, Rush and Chase. No change to the scoring rule or hazard geometry.
- Verdict: improved. Inspected [portrait before](sprint-shots/c969-390x844-before.png) / [after](sprint-shots/c969-390x844-after.png) and [landscape before](sprint-shots/c969-844x390-before.png) / [after](sprint-shots/c969-844x390-after.png) in the actual Help panel. The whole Track section, including the new advice and collapsing-bridge cue, is readable at both sizes. In portrait a short scroll reaches the full close button. Reused the cycle 852 capture.
- Regression: 6/6 native How to Play, Near Miss, Skipped Contact, Shadow Creep, Comet Bridge and portrait framing. Near Miss verifies that a close pass scores once, a wider pass adds nothing, and the reward appears in the score breakdown. Latest full native 107/107 at 07:59:49 SGT (cycle 967).

### Cycle 970 (Dec 18) - teach how to earn a jump-clear bonus (a6ef1a4)
- What: the low-block tip explains how to earn the jump-clear bonus: stay above the block in its lane until it passes. No change to scoring, hazards or jumping.
- Verdict: improved. Inspected [portrait before](sprint-shots/c970-390x844-before.png) / [after](sprint-shots/c970-390x844-after.png) and [landscape before](sprint-shots/c970-844x390-before.png) / [after](sprint-shots/c970-844x390-after.png) in the actual Help panel. Two more lines explain the bonus, with the whole Track section still in view in both sizes. Reused the cycle 852 Help capture.
- Regression: 6/6 native How to Play, Jump Buffer, Near Miss, Skipped Contact, Pearl and Key, and portrait framing. Jump Buffer verifies an airborne pass in another lane earns nothing and a same-lane clear earns the bonus once. Latest full native 107/107 at 07:59:49 SGT (cycle 967).

### Cycle 971 (Dec 18) - identify the mint shield pickup in Help (ce33392)
- What: Modes and Goals tells players to look for the mint bubble, links it to one blocked hit, and explains that a second pickup does not stack. No pickup, spawning or damage behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c971-390x844-before.png) / [after](sprint-shots/c971-390x844-after.png) and [landscape before](sprint-shots/c971-844x390-before.png) / [after](sprint-shots/c971-844x390-after.png). The complete shield advice fits in the same space in each view. Reused the cycle 850 capture. The pickup shape and color match the native visual documented in cycle 689.
- Regression: full native 107/107 at 08:50:29 SGT; exact inventory matched across four batches. How to Play covers the pickup wording. Git whitespace check passed.

### Cycle 972 (Dec 18) - teach when to dodge the Story Guardian bolt (2f41cf18)
- What: Guardian Help distinguishes two timings: leave the marked lane when warned, or jump as the bolt reaches you. It no longer leaves a first-time player guessing whether to jump on the warning. No changes to either Guardian fight.
- Verdict: improved. Inspected [portrait before](sprint-shots/c972-390x844-before.png) / [after](sprint-shots/c972-390x844-after.png) and [landscape before](sprint-shots/c972-844x390-before.png) / [after](sprint-shots/c972-844x390-after.png). One extra line fits in both views, with the entire Guardian section and close button fully readable. Reused the cycle 960 capture.
- Regression: 6/6 native How to Play, Guardian Aim, Guardian Pickups, Guardian In-flight HUD, Eclipse Rings and portrait framing. Aim verifies changing lanes during the warning preserves hearts; Pickups verifies a timed jump avoids the hit. Latest full native 107/107 at 08:50:29 SGT (cycle 971).

### Cycle 973 (Dec 18) - teach how to line up for a Guardian opening (8c02d78a)
- What: Guardian Help makes use of the closed shield window: line up first, then press F or tap FIRE when it opens. The two-hit cap remains clear, and actual firing rules are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c972-390x844-after.png) / [after](sprint-shots/c973-390x844-after.png) and [landscape before](sprint-shots/c972-844x390-after.png) / [after](sprint-shots/c973-844x390-after.png). Baselines are the previous cycle's unchanged starting state. The added steps take two lines and the entire Guardian section and close button stay visible at both sizes.
- Regression: 6/6 native How to Play, Guardian Aim, Guardian Feedback, Guardian In-flight HUD, Touch Cancel and portrait framing. Latest full native 107/107 at 08:50:29 SGT (cycle 971).

### Cycle 974 (Dec 18) - point touch players to larger buttons in Help (a8cf393d)
- What: Touch Help now names the Larger touch buttons setting next to the Left/Right placement advice. Players who need more room to tap can find the option by its exact label. Controls, sizes and default settings are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c974-390x844-before.png) / [after](sprint-shots/c974-390x844-after.png) and [landscape before](sprint-shots/c974-844x390-before.png) / [after](sprint-shots/c974-844x390-after.png). The setting tip adds one line, and the entire Touch section is readable at both sizes. Reused the cycle 853 capture.
- Regression: 6/6 native How to Play, Touch Cancel, Comfort Options, Settings Footer, HUD Telemetry and portrait framing. The Help test pins the label, and the live layout still supports large buttons. Latest full native 107/107 at 08:50:29 SGT (cycle 971).

### Cycle 975 (Dec 18) - explain that Daily streaks need consecutive clears (a6520e28)
- What: Daily Help now says clears must be on consecutive days to build a streak. Same-day replays still use the same route and do not extend the streak. The route change, 300m goal and halfway tip remain.
- Verdict: improved. Inspected [portrait before](sprint-shots/c975-390x844-before.png) / [after](sprint-shots/c975-390x844-after.png) and [landscape before](sprint-shots/c975-844x390-before.png) / [after](sprint-shots/c975-844x390-after.png). The whole Daily tip stays visible in the same five lines in both views. Reused the cycle 848 capture. No changes to route selection or streak logic.
- Regression: full native 107/107 at 09:40:39 SGT; exact inventory matched across four batches, including Daily Ritual and How to Play. Git whitespace check passed.

### Cycle 976 (Dec 18) - explain Shadow Comet treats and checkpoint retry (6a98f8e3)
- What: Read the Track names treats as the way to push back the Shadow in Story, says what happens on a hit, and tells players they can retry the checkpoint if it catches up. No pickup, chase or save rules changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c976-390x844-before.png) / [after](sprint-shots/c976-390x844-after.png) and [landscape before](sprint-shots/c976-844x390-before.png) / [after](sprint-shots/c976-844x390-after.png). One extra line makes the rule concrete, and the complete Track section including the bridge tip remains readable in both sizes. Reused the cycle 852 capture.
- Regression: 6/6 native How to Play, Shadow Bell, Shadow Creep, Comet Bridge, Comet Fairness and portrait framing. Shadow Bell checks that a catch offers RETRY CHECKPOINT and preserves the chapter and bridge pieces. Latest full native 107/107 at 09:40:39 SGT (cycle 975).

### Cycle 977 (Dec 18) - explain the near-miss streak counter in Help (2f6941b4)
- What: Read the Track explains that the x-count on a near miss is a streak counter, not a score multiplier. No scoring, spawn or streak timing change.
- Verdict: improved. Inspected [portrait before](sprint-shots/c976-390x844-after.png) / [after](sprint-shots/c977-390x844-after.png) and [landscape before](sprint-shots/c976-844x390-after.png) / [after](sprint-shots/c977-844x390-after.png). The previous cycle's after frames are the unchanged baseline. The added line fits, including the complete bridge note below it in both views.
- Regression: 6/6 native How to Play, Near Miss, Skipped Contact, Comet Bridge, Run Totals and portrait framing. New Near Miss assertion confirms x2 gives 30 total, not 45. Latest full native 107/107 at 09:40:39 SGT (cycle 975).

### Cycle 978 (Dec 18) - show where to toggle unlocked Gold accents (6974584b)
- What: Modes and Goals names the Gold accents setting as the place to turn the cosmetic on or off after unlocking it. The single-run goal, eligible modes and saved unlock are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c975-390x844-after.png) / [after](sprint-shots/c978-390x844-after.png) and [landscape before](sprint-shots/c975-844x390-after.png) / [after](sprint-shots/c978-844x390-after.png). The same capture and unchanged section provide the baseline. Both lines of the new direction fit; the Daily tip moves farther down in landscape and remains reachable by scrolling.
- Regression: 6/6 native How to Play, Near Miss, Comfort Options, Settings Footer, Run Totals and portrait framing. Near Miss confirms unlocking Gold and keeping it unlocked after switching the cosmetic off. Latest full native 107/107 at 09:40:39 SGT (cycle 975).

### Cycle 979 (Dec 18) - name the Daily replay button in Help (67747bf7)
- What: Daily Help names the REPLAY DAILY button after a clear, keeping the same-route and no-extra-streak guidance. The game does not change the route or streak behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c979-390x844-before.png) / [after](sprint-shots/c979-390x844-after.png) and [landscape before](sprint-shots/c979-844x390-before.png) / [after](sprint-shots/c979-844x390-after.png). The button name is visible in both views; a [short landscape scroll](sprint-shots/c979-844x390-scrolled.png) shows the full Daily tip and the next heading. Reused the cycle 848 capture, increasing its scroll offset for the last view.
- Regression: 6/6 native How to Play, Daily Ritual, Remember Mode, Stats in Play, Pause Guard and portrait framing. Daily Ritual verifies the REPLAY DAILY label after clearing and the preserved same-day streak. Latest full native 107/107 at 09:40:39 SGT (cycle 975).

### Cycle 980 (Dec 18) - add a visual comfort guide to How to Play (d2395aaa)
- What: the new Visual Comfort section names Motion: reduced and Fewer visual effects in Settings. Either option turns off camera shake and the animated score count-up. No defaults, effects or options behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c980-390x844-before.png) / [after](sprint-shots/c980-390x844-after.png) and [landscape before](sprint-shots/c980-844x390-before.png) / [after](sprint-shots/c980-844x390-after.png). The new heading and tip fit in both orientations, without changing the text in the two neighboring sections. Reused the cycle 852 capture with the scroll anchored just above Guardian Fights.
- Regression: 6/6 native How to Play, Comfort Options, Motion Preference, Settings Footer, HUD Telemetry and portrait framing. Latest full native 107/107 at 09:40:39 SGT (cycle 975).

### Cycle 981 (Dec 18) - explain the magnet countdown in How to Play (a3857082)
- What: How to Play explains that the MAGNET timer shows time remaining on the power-up. The HUD already renders that countdown, including when a shield is active. No timing, HUD behavior or balance changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c981-390x844-before.png) / [after](sprint-shots/c981-390x844-after.png) and [landscape before](sprint-shots/c981-844x390-before.png) / [after](sprint-shots/c981-844x390-after.png). The sentence adds one line in each orientation, fits without overlap, and sits next to the pickup instructions.
- Regression: full native 107/107 exact inventory at 10:40:14 SGT before the Help copy edit, then 5/5 native How to Play, HUD Telemetry, Stats in Play, Systems and portrait framing after the edit.

### Cycle 982 (Dec 18) - explain the Mission Guardian fire cue in How to Play (b12713ef)
- What: Help connects the Mission Guardian FIRE NOW cue to the open shield and correct lane. The existing instructions for both controls, timing and the two-hit limit stay in place. Story does not use this cue; the note names Mission explicitly. No gameplay or cue changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c982-390x844-before.png) / [after](sprint-shots/c982-390x844-after.png) and [landscape before](sprint-shots/c982-844x390-before.png) / [after](sprint-shots/c982-844x390-after.png). The new line is fully visible alongside the same shield instructions in both orientations, with no overlap.
- Regression: 5/5 native How to Play, Guardian Aim, Guardian Feedback, Guardian Inflight HUD and portrait framing. Latest full native 107/107 at 10:40:14 SGT (cycle 981).

### Cycle 983 (Dec 18) - tell Daily runners what ends a run (1908fb80)
- What: Daily Help now states that one hit ends a run unless you have a shield. The existing Daily Ritual test confirms a shielded hit consumes the shield and an unshielded hit ends the run without using hearts. No gameplay or balance changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c983-390x844-before.png) / [after](sprint-shots/c983-390x844-after.png) and [landscape before](sprint-shots/c983-844x390-before.png) / [after](sprint-shots/c983-844x390-after.png). The whole Daily paragraph stays visible in both views and states the survival rule next to the distance goal.
- Regression: 5/5 native How to Play, Daily Ritual, Systems, Stats in Play and portrait framing. Latest full native 107/107 at 10:40:14 SGT (cycle 981).

### Cycle 984 (Dec 18) - show touch players how to change sound mid-run (94f2fd55)
- What: Touch Help points to the TURN SOUND ON and TURN SOUND OFF button in Pause. Players do not need a keyboard shortcut or to leave the run. The test checks that the actual pause control is visible; no sound, pause behavior or defaults changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c984-390x844-before.png) / [after](sprint-shots/c984-390x844-after.png) and [landscape before](sprint-shots/c984-844x390-before.png) / [after](sprint-shots/c984-844x390-after.png). The full sound instruction is readable alongside the pause and resume instructions in both views.
- Regression: 5/5 native How to Play, Pause Guard, Music Loop, World Music and portrait framing. Latest full native 107/107 at 10:40:14 SGT (cycle 981).

### Cycle 985 (Dec 18) - explain how Keep Run cancels restart or exit (857e4a8d)
- What: Touch Help names KEEP RUN as the way to cancel either discard confirmation and resume the current attempt. Buttons and discard behavior are unchanged. Pause Guard and Endless Discard verify the run state survives when the player keeps it.
- Verdict: improved. Inspected [portrait before](sprint-shots/c985-390x844-before.png) / [after](sprint-shots/c985-390x844-after.png) and [landscape before](sprint-shots/c985-844x390-before.png) / [after](sprint-shots/c985-844x390-after.png). The full tip fits in both orientations next to pause and resume, before the Story heading.
- Regression: 5/5 native How to Play, Pause Guard, Endless Discard, Retry Inputs and portrait framing. Latest full native 107/107 at 10:40:14 SGT (cycle 981).

### Cycle 986 (Dec 18) - point players to yellow run stats in Help (9a0ac0fb)
- What: Visual Comfort Help names Yellow run stats text in Settings as an option for players who find white numbers hard to read. The color, default, and settings behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c986-390x844-before.png) / [after](sprint-shots/c986-390x844-after.png) and [landscape before](sprint-shots/c986-844x390-before.png) / [after](sprint-shots/c986-844x390-after.png). The full two-line tip is visible after the motion advice in both orientations.
- Regression: 5/5 native How to Play, Comfort Options, Settings Footer, Ink Jade UI and portrait framing. Latest full native 107/107 at 10:40:14 SGT (cycle 981).

### Cycle 987 (Dec 18) - point players to visible lane boundaries (779a7a6c)
- What: Read the Track points to Show lane dividers in Settings for players who have trouble seeing where lanes meet. The track art, default and movement are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c987-390x844-before.png) / [after](sprint-shots/c987-390x844-after.png) and [landscape before](sprint-shots/c987-844x390-before.png) / [after](sprint-shots/c987-844x390-after.png). The three-line tip is fully visible above the obstacle controls in both views; the bottom of the landscape section still scrolls.
- Regression: full native 107/107 exact inventory on the prior main at 11:31:48 SGT, then 4/4 native How to Play, Comfort Options, Settings Footer and portrait framing after the Help change.

### Cycle 988 (Dec 18) - make magnet and shield tips easier to find (bd4b2a18)
- What: Magnet and Shield each start on their own line under Modes and Goals. Previously both labels could land mid-line inside the endless-mode paragraph. The wording and mechanics are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c988-390x844-before.png) / [after](sprint-shots/c988-390x844-after.png) and [landscape before](sprint-shots/c988-844x390-before.png) / [after](sprint-shots/c988-844x390-after.png). Both power-up labels now align with the left edge, and both tips remain fully visible in the same viewport. The later modes remain reachable by scrolling.
- Regression: 4/4 native How to Play, HUD Telemetry, Systems and portrait framing. Latest full native 107/107 at 11:31:48 SGT (cycle 987).

### Cycle 989 (Dec 18) - warn that New Journey deletes the checkpoint (5ed4439e)
- What: Story Saves now says that the second tap on ERASE SAVE & RESTART? deletes the checkpoint and starts over in the Meadow. Previously it only described resetting to the Meadow. Save behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c989-390x844-before.png) / [after](sprint-shots/c989-390x844-after.png) and [landscape before](sprint-shots/c989-844x390-before.png) / [after](sprint-shots/c989-844x390-after.png). The added line explains the permanent effect, and Story Saves remains fully readable in both views.
- Regression: 3/3 native How to Play (includes a saved checkpoint and both confirmation taps), Pause Guard and portrait framing. Latest full native 107/107 at 11:31:48 SGT (cycle 987).

### Cycle 990 (Dec 18) - point players to the simpler sky setting (326998f4)
- What: Visual Comfort Help now points players to Show moons and sky stars in Settings if they prefer a simpler sky. Settings and visuals themselves are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c990-390x844-before.png) / [after](sprint-shots/c990-390x844-after.png) and [landscape before](sprint-shots/c990-844x390-before.png) / [after](sprint-shots/c990-844x390-after.png). The two-line instruction fits at the end of Visual Comfort in both views. Guardian Fights remains directly below it and scrolls as before.
- Regression: 4/4 native How to Play, Comfort Options, Sky Resource Lifecycle and portrait framing. Full native 107/107 exact inventory on 326998f4 at 12:21:36 SGT.

### Cycle 991 (Dec 18) - help players find the alternate hazard palette (0eace87f)
- What: Visual Comfort Help points players to Colorblind-friendly hazard colors in Settings if the hazard colors are hard to tell apart. Palette values, cue words, settings defaults and gameplay are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c991-390x844-before.png) / [after](sprint-shots/c991-390x844-after.png) and [landscape before](sprint-shots/c991-844x390-before.png) / [after](sprint-shots/c991-844x390-after.png). The two-line tip fits under the existing comfort choices in both views and uses the exact Settings label. The added lines move the portrait close button below the anchored view; it still appears at the bottom of the scroll.
- Regression: 4/4 native How to Play, Comfort Options, Hazard Cues and portrait framing. Latest full native 107/107 at 12:21:36 SGT (cycle 990).

### Cycle 992 (Dec 18) - point players to smaller run stats text (c7e6f0ee)
- What: Visual Comfort Help names Smaller run stats text next to the existing tip for changing the text color. Run stats styling, sizing rules and settings defaults are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c992-390x844-before.png) / [after](sprint-shots/c992-390x844-after.png) and [landscape before](sprint-shots/c992-844x390-before.png) / [after](sprint-shots/c992-844x390-after.png). The tip is fully visible in both views, and both stats controls are now documented together. More of Guardian Fights is below the fold and remains reachable by scrolling.
- Regression: 4/4 native How to Play, Comfort Options, HUD Telemetry and portrait framing. Latest full native 107/107 at 12:21:36 SGT (cycle 990).

### Cycle 993 (Dec 18) - tell players where to find obstacle cues (345d6173)
- What: Read the Track points out that the words JUMP, SLIDE and DODGE appear on approaching obstacles. Previously Help explained the actions without telling players where to see those words during a run. Cue behavior and controls are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c993-390x844-before.png) / [after](sprint-shots/c993-390x844-after.png) and [landscape before](sprint-shots/c993-844x390-before.png) / [after](sprint-shots/c993-844x390-after.png). The two-line tip and all three actions fit together in both views, above the later Shadow Comet and bridge tips.
- Regression: 4/4 native How to Play, Hazard Cues, Comfort Options and portrait framing. Latest full native 107/107 at 12:21:36 SGT (cycle 990).

### Cycle 994 (Dec 18) - distinguish opening hints from mid-run notices (ac8784bc)
- What: Visual Comfort Help explains that turning off Run-start hints clears the opening tip faster without removing the mid-run notices. The hint durations and setting default are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c994-390x844-before.png) / [after](sprint-shots/c994-390x844-after.png) and [landscape before](sprint-shots/c994-844x390-before.png) / [after](sprint-shots/c994-844x390-after.png). Both sentences fit below the other comfort choices in both layouts. In landscape, the Guardian Fights heading is still visible below the tip and its content is further down the scroll.
- Regression: 4/4 native How to Play, Systems, Legacy Migration and portrait framing. Latest full native 107/107 at 12:21:36 SGT (cycle 990).

### Cycle 995 (Dec 18) - name the return to Settings at the top of Help (d5a1d902)
- What: The first How to Play button says BACK TO SETTINGS instead of CLOSE. It closes only this popup and returns to the Settings screen the player came from. Navigation, initial focus and the footer button are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c995-390x844-before.png) / [after](sprint-shots/c995-390x844-after.png) and [landscape before](sprint-shots/c995-844x390-before.png) / [after](sprint-shots/c995-844x390-after.png). The new label fits and names the destination without moving other controls.
- Regression: 3/3 native How to Play (both menu and paused entry, return and focus restoration), Settings Footer and portrait framing. Full native 107/107 exact inventory on d5a1d902 at 13:12:01 SGT.

### Cycle 996 (Dec 18) - make the keyboard sound shortcut easier to find (51aa4868)
- What: Keyboard Help gives M its own Sound on / off line and groups the two Escape instructions together. Key mappings and sound behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c996-390x844-before.png) / [after](sprint-shots/c996-390x844-after.png) and [landscape before](sprint-shots/c996-844x390-before.png) / [after](sprint-shots/c996-844x390-after.png). M is easier to scan and the popup exception is directly under the pause shortcut. The keyboard section remains fully readable in both views.
- Regression: 4/4 native How to Play, Pause Guard, Systems and portrait framing. Latest full native 107/107 at 13:12:01 SGT (cycle 995).

### Cycle 997 (Dec 18) - explain when to use short or long lane swipes (1b7298bf)
- What: Touch Help explains that short swipe takes less finger travel and long swipe can help with accidental lane changes. Settings and gesture thresholds are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c997-390x844-before.png) / [after](sprint-shots/c997-390x844-after.png) and [landscape before](sprint-shots/c997-844x390-before.png) / [after](sprint-shots/c997-844x390-after.png). The comparison is fully readable in both and gives a choice instead of recommending one sensitivity to everyone. The landscape pause tip ends a line below the fold and is reachable by scrolling.
- Regression: 4/4 native How to Play, Pause Guard, Systems and portrait framing. Latest full native 107/107 at 13:12:01 SGT (cycle 995).

### Cycle 998 (Dec 18) - name the pause discard and keep-run choices in Help (56487c0b)
- What: Touch Help names the two discard confirmations and explains that KEEP RUN resumes instead of ending the current attempt. Pause and discard behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c998-390x844-before.png) / [after](sprint-shots/c998-390x844-after.png) and [landscape before](sprint-shots/c998-844x390-before.png) / [after](sprint-shots/c998-844x390-after.png). All three button labels and both outcomes are readable together in both views. The extra lines push some Story text further down the scroll.
- Regression: 4/4 native How to Play, Pause Guard, Endless Discard and portrait framing. Latest full native 107/107 at 13:12:01 SGT (cycle 995).

### Cycle 999 (Dec 18) - make Help section headings stand out while scrolling (5ca3f5eb)
- What: Help section headings use the existing gold accent (8.27:1 contrast against the panel background). Body text keeps its color; text, spacing and focus are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c999-390x844-before.png) / [after](sprint-shots/c999-390x844-after.png) and [landscape before](sprint-shots/c999-844x390-before.png) / [after](sprint-shots/c999-844x390-after.png). Gold makes the Story Saves and Modes and Goals headings easier to pick out among the all-caps labels in the body. Both layouts retain the same wrapping and visible text at the matched scroll position.
- Regression: 4/4 native How to Play (all eight headings and unaccented bodies, both entry paths), Pause Guard, Systems and portrait framing. Latest full native 107/107 at 13:12:01 SGT (cycle 995).

### Cycle 1000 (Dec 18) - show how to avoid accidental tap jumps without losing swipe (d2e33af6)
- What: Touch Help explains where to turn off tap-to-jump if taps cause unwanted jumps, and confirms that swiping up still jumps. Input and the default are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1000-390x844-before.png) / [after](sprint-shots/c1000-390x844-after.png) and [landscape before](sprint-shots/c1000-844x390-before.png) / [after](sprint-shots/c1000-844x390-after.png). The complete tip fits near the top of the Touch section in both. In landscape some of the pause tip now sits below the fold, reachable by scrolling.
- Regression: full native 107/107 exact on-disk inventory on d2e33af6 at 14:03:56 SGT, including How to Play, Touch Cancel and portrait framing.

### Cycle 1001 (Dec 18) - explain that leaving a Story attempt keeps its checkpoint (6da9fdad)
- What: Story Saves Help distinguishes leaving the current attempt from erasing a Story checkpoint with New Journey. Save and exit behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1001-390x844-before.png) / [after](sprint-shots/c1001-390x844-after.png) and [landscape before](sprint-shots/c1001-844x390-before.png) / [after](sprint-shots/c1001-844x390-after.png). The entire Story Saves section, including both outcomes, is readable in both views.
- Regression: 4/4 native How to Play, Pause Guard, Verified Save and portrait framing. Latest full native 107/107 exact at 14:03:56 SGT (cycle 1000).

### Cycle 1002 (Dec 18) - explain what happens when Gold accents unlock (9eb0e27a)
- What: Modes and Goals Help explains that the cosmetic Gold accents turn on at first unlock and can then be toggled in Settings. It retains the same requirements; unlock logic, runner tint, and goal are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1002-390x844-before.png) / [after](sprint-shots/c1002-390x844-after.png) and [landscape before](sprint-shots/c1002-844x390-before.png) / [after](sprint-shots/c1002-844x390-after.png). The unlock, effect and switch all fit together in both views; the tip gains one line and pushes later information down the scroll.
- Regression: 4/4 native How to Play, Mochi Material Options, Endless Discard and portrait framing. Latest full native 107/107 exact at 14:03:56 SGT (cycle 1000).

### Cycle 1003 (Dec 18) - explain that Daily retries keep the same route (38343b32)
- What: Daily Help says that RETRY DAILY keeps the same route before the first clear of the day. This distinguishes practice after a failed attempt from REPLAY DAILY after a clear. Seeding and streak logic are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1003-390x844-before.png) / [after](sprint-shots/c1003-390x844-after.png) and [landscape before](sprint-shots/c1003-844x390-before.png) / [after](sprint-shots/c1003-844x390-after.png). Both retry and replay explanations are fully visible in both views. Later track tips move one line down the scroll.
- Regression: 4/4 native How to Play, Daily Ritual, Retry Inputs and portrait framing. Latest full native 107/107 exact at 14:03:56 SGT (cycle 1000).

### Cycle 1004 (Dec 18) - explain the one-hit rule for Chill, Classic and Rush (e00eec8e)
- What: Modes and Goals Help says an unshielded hit ends a Chill, Classic or Rush run. The nearby Shield entry explains how to block one hit. Collision, shields, and hearts are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1004-390x844-before.png) / [after](sprint-shots/c1004-390x844-after.png) and [landscape before](sprint-shots/c1004-844x390-before.png) / [after](sprint-shots/c1004-844x390-after.png). The rule fits immediately below the mode names, and the Shield and Chase tips stay fully visible in both.
- Regression: 4/4 native How to Play, Systems, Endless Discard and portrait framing. Latest full native 107/107 exact at 14:03:56 SGT (cycle 1000).

### Cycle 1005 (Dec 18) - explain the TOO CLOSE warning in Chase Help (7d094fa6)
- What: Chase Help identifies the live Shadow distance number and links the TOO CLOSE! warning to grabbing treats. The warning and chase rules are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1005-390x844-before.png) / [after](sprint-shots/c1005-390x844-after.png) and [landscape before](sprint-shots/c1005-844x390-before.png) / [after](sprint-shots/c1005-844x390-after.png). All of the Chase tip is visible, including what to do and why hearts do not save a caught run. It gains one line in both views.
- Regression: 4/4 native How to Play, Shadow Creep, Pause Guard and portrait framing. Latest full native 107/107 exact at 14:03:56 SGT (cycle 1000).

### Cycle 1006 (Dec 18) - explain the clean slide cue in Track Help (04366db1)
- What: Read the Track explains that LIMBO! confirms a clean slide, without adding score like a jump clear. Slide behavior and scoring are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1006-390x844-before.png) / [after](sprint-shots/c1006-390x844-after.png) and [landscape before](sprint-shots/c1006-844x390-before.png) / [after](sprint-shots/c1006-844x390-after.png). The new continuation is fully visible between JUMP and DODGE, one extra line at both sizes.
- Regression: 4/4 native How to Play, Cue Pass, Systems and portrait framing. Latest full native 107/107 exact at 14:52:35 SGT (cycle 1005, player commit 7d094fa6).

### Cycle 1007 (Dec 18) - distinguish the Chain and Magnet timers in Help (10ef37f5)
- What: Modes and Goals explains that CHAIN shows how much time remains to catch another treat, while MAGNET counts down the active pull. No timer or score changes.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1007-390x844-before.png) / [after](sprint-shots/c1007-390x844-after.png) and [landscape before](sprint-shots/c1007-844x390-before.png) / [after](sprint-shots/c1007-844x390-after.png). The timer roles are together in a fully visible paragraph, one extra line at both sizes.
- Regression: 4/4 native How to Play, Systems, HUD Telemetry and portrait framing. Latest full native 107/107 exact at 14:52:35 SGT (cycle 1005, player commit 7d094fa6).

### Cycle 1008 (Dec 18) - explain the system motion setting in Visual Comfort (7eae0c75)
- What: Visual Comfort tells browser players that Motion: system preference follows their device's reduced-motion setting. The manual override and visuals are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1008-390x844-before.png) / [after](sprint-shots/c1008-390x844-after.png) and [landscape before](sprint-shots/c1008-844x390-before.png) / [after](sprint-shots/c1008-844x390-after.png). It gives players the exact dropdown label and keeps the whole comfort section readable at both sizes.
- Regression: 4/4 native How to Play, Motion Preference, Web Export Compat and portrait framing. Latest full native 107/107 exact at 14:52:35 SGT (cycle 1005, player commit 7d094fa6).

### Cycle 1009 (Dec 18) - explain the Mission Guardian lane cue in Help (6942a3e6)
- What: Guardian Fights tells Mission players to use LINE UP for the lane and FIRE NOW for the shot. Shield windows and combat are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1009-390x844-before.png) / [after](sprint-shots/c1009-390x844-after.png) and [landscape before](sprint-shots/c1009-844x390-before.png) / [after](sprint-shots/c1009-844x390-after.png). Both cues fit in the same number of lines, with the Done button still readable.
- Regression: 4/4 native How to Play, Guardian Inflight HUD, Systems and portrait framing. Latest full native 107/107 exact at 14:52:35 SGT (cycle 1005, player commit 7d094fa6).

### Cycle 1010 (Dec 18) - show that hazard labels work in either palette (d669505f)
- What: Visual Comfort points to JUMP, SLIDE and DODGE as the same readable cues in both palettes. No palette or hazard behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1010-390x844-before.png) / [after](sprint-shots/c1010-390x844-after.png) and [landscape before](sprint-shots/c1010-844x390-before.png) / [after](sprint-shots/c1010-844x390-after.png). The replacement tells players what to look for without relying on color. It is fully readable in both views and adds one line.
- Regression: 4/4 native How to Play, Comfort Options, Hazard Cues and portrait framing. Latest full native 107/107 exact at 14:52:35 SGT (cycle 1005, player commit 7d094fa6).

### Cycle 1011 (Dec 18) - explain where Retry Mission starts (cef67084)
- What: Modes and Goals says RETRY MISSION starts over at the mochi phase. Retry behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1011-390x844-before.png) / [after](sprint-shots/c1011-390x844-after.png) and [landscape before](sprint-shots/c1011-844x390-before.png) / [after](sprint-shots/c1011-844x390-after.png). The new line answers whether Mission retries a phase or the whole run, and both Mission and Daily entries remain fully visible at the captured scroll position.
- Regression: 4/4 native How to Play, Retry Inputs, Stats in Play and portrait framing. Latest full native 107/107 exact at 15:42:37 SGT (cycle 1010, player commit d669505f).

### Cycle 1012 (Dec 18) - name the stats export controls in Story Saves Help (7318ec02)
- What: Story Saves names the THIS BROWSER STATS panel and EXPORT JSON / EXPORT CSV controls, while making clear that neither export restores a journey. No storage changes.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1012-390x844-before.png) / [after](sprint-shots/c1012-390x844-after.png) and [landscape before](sprint-shots/c1012-844x390-before.png) / [after](sprint-shots/c1012-844x390-after.png). The actual control names disambiguate the exports from a Story backup. The full warning still fits at both sizes.
- Regression: 4/4 native How to Play, Stats CSV, Browser Save and portrait framing. Latest full native 107/107 exact at 15:42:37 SGT (cycle 1010, player commit d669505f).

### Cycle 1013 (Dec 18) - explain the gold personal-best tape in Help (37f1d1be)
- What: Read the Track identifies the gold checkered personal-best distance tape, names the four modes that use it and says it is safe to cross. The tape and its crossing behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1013-390x844-before.png) / [after](sprint-shots/c1013-390x844-after.png) and [landscape before](sprint-shots/c1013-844x390-before.png) / [after](sprint-shots/c1013-844x390-after.png). The complete explanation is readable beside the hazard cues in both orientations, so the tape is distinguishable from hazards before the player has to react.
- Regression: 4/4 native How to Play, Stats in Play, Hazard Cues and portrait framing. Latest full native 107/107 exact at 15:42:37 SGT (cycle 1010, player commit d669505f).

### Cycle 1014 (Dec 18) - teach players to wait for the Eclipse Ring (50175b91)
- What: Guardian Fights identifies the exact WAIT FOR THE RING, THEN JUMP cue and distinguishes the warning from the moment to jump. The attack and its timing are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1014-390x844-before.png) / [after](sprint-shots/c1014-390x844-after.png) and [landscape before](sprint-shots/c1014-844x390-before.png) / [after](sprint-shots/c1014-844x390-after.png). The new instruction and the rest of the Guardian advice remain readable in both layouts. On landscape the last line still fits, with Done reachable by scrolling down.
- Regression: full native 107/107 exact at 16:32:46 SGT, four batches verified against every top-level test script.

### Cycle 1015 (Dec 18) - decode the Guardian aimed-bolt warnings in Help (e792fb5b)
- What: Guardian Fights explains that BOLT AIM names the lane to avoid and STAY CLEAR confirms a safe lane. The jump option remains. No change to the attack.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1015-390x844-before.png) / [after](sprint-shots/c1015-390x844-after.png) and [landscape before](sprint-shots/c1015-844x390-before.png) / [after](sprint-shots/c1015-844x390-after.png). The exact warning names distinguish what to do when already safe from what to do in the bolt path. Both orientations show the whole section; on landscape Done is a short scroll below it.
- Regression: 6/6 native How to Play, portrait framing and all four named Guardian suites. Latest full native 107/107 exact at 16:32:46 SGT (cycle 1014, player commit 50175b91).

### Cycle 1016 (Dec 18) - explain the SHIELD HELD pickup notice (628da482)
- What: Modes and Goals connects SHIELD HELD to collecting another mint bubble while still protected. The pickup behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1016-390x844-before.png) / [after](sprint-shots/c1016-390x844-after.png) and [landscape before](sprint-shots/c1016-844x390-before.png) / [after](sprint-shots/c1016-844x390-after.png). The full note is readable in both orientations and explains why a second bubble did not add protection.
- Regression: 4/4 native How to Play, Stats in Play, Systems and portrait framing. Latest full native 107/107 exact at 16:32:46 SGT (cycle 1014, player commit 50175b91).

### Cycle 1017 (Dec 18) - explain repeat lane changes on a single touch drag (f367d632)
- What: Touch Help explains that one continuous drag can cross two lanes. It recommends lifting after the first move for a one-lane dodge. The gesture handler and sensitivity are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1017-390x844-before.png) / [after](sprint-shots/c1017-390x844-after.png) and [landscape before](sprint-shots/c1017-844x390-before.png) / [after](sprint-shots/c1017-844x390-after.png). Both layouts show the full instruction beside the sensitivity advice, and the pause/discard block remains readable.
- Regression: 3/3 native How to Play, Portrait Framing and Touch Cancel. Latest full native 107/107 exact at 16:32:46 SGT (cycle 1014, player commit 50175b91).

### Cycle 1018 (Dec 18) - tell Story players which bridge pieces survive a retry (e14325e1)
- What: Story Saves explains that retry starts the current level over but keeps bridge pieces from earlier levels. No change to saves or retry behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1018-390x844-before.png) / [after](sprint-shots/c1018-390x844-after.png) and [landscape before](sprint-shots/c1018-844x390-before.png) / [after](sprint-shots/c1018-844x390-after.png). The full Story Saves block remains readable at both sizes; retry and New Journey now distinguish what progress is kept versus erased.
- Regression: 4/4 native How to Play, Portrait Framing, Pearl/Key and Retry Inputs. Pearl/Key covers retention of earlier pieces. Latest full native 107/107 exact at 16:32:46 SGT (cycle 1014, player commit 50175b91).

### Cycle 1019 (Dec 18) - explain how Daily replays can still set a best score (4be89432)
- What: Modes and Goals explains that a Daily replay can still set a best score, even though it does not extend the streak. No change to scoring or replay rules.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1019-390x844-before.png) / [after](sprint-shots/c1019-390x844-after.png) and [landscape before](sprint-shots/c1019-844x390-before.png) / [after](sprint-shots/c1019-844x390-after.png). The full Daily entry remains readable in both sizes and separates setting a score from extending a streak.
- Regression: full native 107/107 exact at 17:33:44 SGT, four batches verified against every top-level test script. The initial invocation hit its time cap; resumed from passed logs. No changes pushed until full proof was fresh.

### Cycle 1020 (Dec 18) - explain how to catch the Guardian finale stars (750123df)
- What: Guardian Fights names the CATCH THE STARLIGHT cue and explains that changing lanes to catch stars is a safe bonus round. No attack, movement, or scoring change.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1020-390x844-before.png) / [after](sprint-shots/c1020-390x844-after.png) and [landscape before](sprint-shots/c1020-844x390-before.png) / [after](sprint-shots/c1020-844x390-after.png). The new direction and the Done button are fully readable at the end of Help in both layouts.
- Regression: 4/4 native How to Play, Portrait Framing, Star Storm and Guardian Inflight HUD. Latest full native 107/107 exact at 17:33:44 SGT (cycle 1019, player commit 4be89432).

### Cycle 1021 (Dec 18) - show touch players how to queue a landing jump (26a5c72d)
- What: Touch Help explains that swiping up just before landing queues another jump. No input or timing change.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1021-390x844-before.png) / [after](sprint-shots/c1021-390x844-after.png) and [landscape before](sprint-shots/c1021-844x390-before.png) / [after](sprint-shots/c1021-844x390-after.png). The new tip is fully visible alongside the jump control in both layouts.
- Regression: 4/4 native How to Play, Portrait Framing, Jump Buffer and Touch Cancel. Jump Buffer verifies a near-landing input retriggers a jump and an earlier input expires. Latest full native 107/107 exact at 17:33:44 SGT (cycle 1019, player commit 4be89432).

### Cycle 1022 (Dec 18) - explain the warning crack before the star bridge drops (b999a067)
- What: Read the Track tells players that the bridge makes a short crack with sound on and that the crack is a warning, not the moment to jump. The visual crack remains an independent cue. No hazard timing or audio change.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1022-390x844-before.png) / [after](sprint-shots/c1022-390x844-after.png) and [landscape before](sprint-shots/c1022-844x390-before.png) / [after](sprint-shots/c1022-844x390-after.png). The complete wait-and-jump instruction is readable in both layouts.
- Regression: 3/3 native How to Play, Portrait Framing and Comet Bridge. Latest full native 107/107 exact at 17:33:44 SGT (cycle 1019, player commit 4be89432).

### Cycle 1023 (Dec 18) - show players where to find their saved Story chapter (a24c8de0)
- What: Story Saves directs players to the saved chapter name in the mode picker and explains where RESUME JOURNEY takes them. No change to saving or resuming.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1023-390x844-before.png) / [after](sprint-shots/c1023-390x844-after.png) and [landscape before](sprint-shots/c1023-844x390-before.png) / [after](sprint-shots/c1023-844x390-after.png). The full checkpoint directions remain readable at the top of the section in both layouts.
- Regression: full native 107/107 exact at 18:13:36 SGT, verified against the top-level test inventory. How to Play checks the chapter name in the picker and the resumed level and pieces.

### Cycle 1024 (Dec 18) - explain why the Chase shadow gains even on clean runs (557cc70b)
- What: Modes and Goals explains that the Shadow closes the gap even when you avoid every hit, and recommends collecting treats before the warning. No change to Chase behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1024-390x844-before.png) / [after](sprint-shots/c1024-390x844-after.png) and [landscape before](sprint-shots/c1024-844x390-before.png) / [after](sprint-shots/c1024-844x390-after.png). The new advice and its failure condition remain readable in both layouts.
- Regression: 4/4 native How to Play, Portrait Framing, Shadow Creep and Comet Bridge. Latest full native 107/107 exact at 18:13:36 SGT (cycle 1023, player commit a24c8de0).

### Cycle 1025 (Dec 18) - clarify that the low-heart warning remains in comfort modes (0a6a340d)
- What: Visual Comfort tells players that the low-heart warning is still visible as steady red with either Reduced Motion or Fewer visual effects. No change to the warning or settings.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1025-390x844-before.png) / [after](sprint-shots/c1025-390x844-after.png) and [landscape before](sprint-shots/c1025-844x390-before.png) / [after](sprint-shots/c1025-844x390-after.png). Both layouts show the full explanation with the settings that affect it.
- Regression: 4/4 native How to Play, Portrait Framing, Motion Preference and Comfort Options. Latest full native 107/107 exact at 18:13:36 SGT (cycle 1023, player commit a24c8de0).

### Cycle 1026 (Dec 18) - explain what another treat chain does during a magnet (76acab5d)
- What: Modes and Goals explains that another treat chain earns points during an active magnet without extending its timer. No change to the magnet or scoring.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1026-390x844-before.png) / [after](sprint-shots/c1026-390x844-after.png) and [landscape before](sprint-shots/c1026-844x390-before.png) / [after](sprint-shots/c1026-844x390-after.png). The new distinction stays with the full magnet instructions in both layouts.
- Regression: 4/4 native How to Play, Portrait Framing, Game Feel and Systems. Latest full native 107/107 exact at 18:13:36 SGT (cycle 1023, player commit a24c8de0).

### Cycle 1027 (Dec 18) - show players how to export records after a save warning (7688ee47)
- What: Story Saves names the shortcut from SAVE WARNING to THIS BROWSER STATS, so players know how to export a copy of their records before closing the game. The existing warning that exports do not restore journeys remains.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1027-390x844-before.png) / [after](sprint-shots/c1027-390x844-after.png) and [landscape before](sprint-shots/c1027-844x390-before.png) / [after](sprint-shots/c1027-844x390-after.png). The full export paragraph is visible in both layouts.
- Regression: 4/4 native How to Play, Portrait Framing, Storage Warning and Stats CSV. Latest full native 107/107 exact at 18:13:36 SGT (cycle 1023, player commit a24c8de0).

### Cycle 1028 (Dec 18) - tell players tall Dodge hazards cannot be jumped (72c5320a)
- What: Read the Track says why players should change lanes for a tall DODGE obstacle instead of trying to jump it. No change to movement or hazards.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1028-390x844-before.png) / [after](sprint-shots/c1028-390x844-after.png) and [landscape before](sprint-shots/c1028-844x390-before.png) / [after](sprint-shots/c1028-844x390-after.png). The new distinction and near-miss advice are both fully visible.
- Regression: full native 107/107 exact at 19:03:57 SGT, four batches verified against the top-level test inventory.

### Cycle 1029 (Dec 18) - explain when the Limbo slide cue is hidden (6e7d217e)
- What: Read the Track explains why a clean slide may show no LIMBO! pop-up when using comfort settings. The slide itself still works and adds no points.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1029-390x844-before.png) / [after](sprint-shots/c1029-390x844-after.png) and [landscape before](sprint-shots/c1029-844x390-before.png) / [after](sprint-shots/c1029-844x390-after.png). The full slide instructions read clearly in both.
- Regression: 4/4 native How to Play, Portrait Framing, Comfort Options and Systems. Latest full native 107/107 exact at 19:03:57 SGT (cycle 1028, player commit 72c5320a).

### Cycle 1030 (Dec 18) - explain the tall-block near-miss cue and reward (bd773e2f)
- What: Read the Track names the tall block and the +15 NEAR MISS callout so players can match the reward to the grounded dodge that earns it. No score logic changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1030-390x844-before.png) / [after](sprint-shots/c1030-390x844-after.png) and [landscape before](sprint-shots/c1030-844x390-before.png) / [after](sprint-shots/c1030-844x390-after.png). New text is fully visible in both; the next line continues below the landscape fold.
- Regression: 4/4 native How to Play, Portrait Framing, Systems and Stats Labels. Latest full native 107/107 exact at 19:03:57 SGT (cycle 1028, player commit 72c5320a).

### Cycle 1031 (Dec 18) - distinguish the best-distance tape from the Daily goal (f4c82c44)
- What: Read the Track connects the safe gold tape to BEST DISTANCE! and clarifies that the Daily goal remains 300m. This answers what to do when players reach an old record before clearing Daily.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1031-390x844-before.png) / [after](sprint-shots/c1031-390x844-after.png) and [landscape before](sprint-shots/c1031-844x390-before.png) / [after](sprint-shots/c1031-844x390-after.png). The tape and Daily goal text is fully visible in both.
- Regression: 4/4 native How to Play, Portrait Framing, Daily Ritual and Stats Labels. Latest full native 107/107 exact at 19:03:57 SGT (cycle 1028, player commit 72c5320a).

### Cycle 1032 (Dec 18) - explain the surviving-hit and remaining-hearts notice (3ee5c0a6)
- What: Read the Track explains where the in-run hit notice appears and how to check the hearts left after a surviving hit in Story, Chase or Mission. No hit logic changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1032-390x844-before.png) / [after](sprint-shots/c1032-390x844-after.png) and [landscape before](sprint-shots/c1032-844x390-before.png) / [after](sprint-shots/c1032-844x390-after.png). The whole hit notice paragraph is readable in both.
- Regression: 4/4 native How to Play, Portrait Framing, Stats in Play and Eclipse Rings. Latest full native 107/107 exact at 19:03:57 SGT (cycle 1028, player commit 72c5320a).

### Cycle 1033 (Dec 18) - distinguish scenery stars from collectible starlight (c6eedf00)
- What: Visual Comfort explains that hiding scenery moons and stars is safe even if players want to catch starlight after a Guardian fight. The two sets of stars are separate and behavior is unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1033-390x844-before.png) / [after](sprint-shots/c1033-390x844-after.png) and [landscape before](sprint-shots/c1033-844x390-before.png) / [after](sprint-shots/c1033-844x390-after.png). The full clarification is visible in both layouts.
- Regression: full native 107/107 exact at 19:54:06 SGT, four batches verified against the top-level test inventory.

### Cycle 1034 (Dec 18) - explain smaller run stats text in Chase (25ae0842)
- What: Visual Comfort explains that smaller text keeps every counter and that Chase already uses that size to fit the Shadow counter. Players can tell why enabling it during Chase does not make the text smaller.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1034-390x844-before.png) / [after](sprint-shots/c1034-390x844-after.png) and [landscape before](sprint-shots/c1034-844x390-before.png) / [after](sprint-shots/c1034-844x390-after.png). The full smaller-text guidance is visible in both.
- Regression: 4/4 native How to Play, Portrait Framing, Stats in Play and Comfort Options. Latest full native 107/107 exact at 19:54:06 SGT (cycle 1033, player commit c6eedf00).

### Cycle 1035 (Dec 18) - explain the system motion preference next to its setting (2e62c0c2)
- What: Settings explains beside the Motion picker that the browser follows the device's reduced-motion setting when System preference is selected. Players no longer have to open Help to interpret that choice. This is copy only, not a settings behavior change.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1035-390x844-before.png) / [after](sprint-shots/c1035-390x844-after.png) and [landscape before](sprint-shots/c1035-844x390-before.png) / [after](sprint-shots/c1035-844x390-after.png). The picker and full note are readable together in both.
- Regression: 4/4 native Comfort Options, How to Play, Portrait Framing and Web Export Compatibility. Latest full native 107/107 exact at 19:54:06 SGT (cycle 1033, player commit c6eedf00).

### Cycle 1036 (Dec 18) - explain when to choose a longer lane-change swipe (5d44855c)
- What: Settings explains that Long is for accidental lane changes while Short needs less finger travel. It keeps the existing note that jumping and sliding are unchanged. Copy only; no thresholds changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1036-390x844-before.png) / [after](sprint-shots/c1036-390x844-after.png) and [landscape before](sprint-shots/c1036-844x390-before.png) / [after](sprint-shots/c1036-844x390-after.png). The choice and full guidance appear together in both.
- Regression: 4/4 native Touch Cancel, How to Play, Portrait Framing and Comfort Options. Latest full native 107/107 exact at 19:54:06 SGT (cycle 1033, player commit c6eedf00).

### Cycle 1037 (Dec 18) - clarify that runner shapes are cosmetic (1dbc15e2)
- What: Settings tells players they can pick the runner shape by appearance without changing movement or hits. No runner behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1037-390x844-before.png) / [after](sprint-shots/c1037-390x844-after.png) and [landscape before](sprint-shots/c1037-844x390-before.png) / [after](sprint-shots/c1037-844x390-after.png). The new note is readable next to the picker in both.
- Regression: 4/4 native Runner Shapes, How to Play, Portrait Framing and Near Miss. Latest full native 107/107 exact at 19:54:06 SGT (cycle 1033, player commit c6eedf00).

### Cycle 1038 (Dec 18) - explain the one-thumb touch button layouts (432f6c41)
- What: Settings explains that the left and right layouts bring the touch buttons closer to the matching thumb. No button placement or input behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1038-390x844-before.png) / [after](sprint-shots/c1038-390x844-after.png) and [landscape before](sprint-shots/c1038-844x390-before.png) / [after](sprint-shots/c1038-844x390-after.png). The note and picker are readable together in both; the rest of Settings remains scrollable.
- Regression: full native 107/107, exact top-level inventory, at 20:44:23 SGT on this change (20+26+31+30).

### Cycle 1039 (Dec 18) - explain which stars the sky setting hides (f881664b)
- What: Settings explains beside the scenery toggle that Guardian bonus round collectibles still appear if the sky moons and stars are hidden. No rendering or gameplay behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1039-390x844-before.png) / [after](sprint-shots/c1039-390x844-after.png) and [landscape before](sprint-shots/c1039-844x390-before.png) / [after](sprint-shots/c1039-844x390-after.png). The note is fully readable directly beneath its toggle in both.
- Regression: 4/4 native Comfort Options, How to Play, Portrait Framing and Compact Moon Layout. Latest full native 107/107 exact at 20:44:23 SGT (cycle 1038, player commit 432f6c41).

### Cycle 1040 (Dec 18) - separate touch layout from runner appearance in Settings (b77365b1)
- What: Headings mark the start of the touch layout and runner appearance groups so the two sets of pickers can be found separately in the long Settings panel. No control behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1040-390x844-before.png) / [after](sprint-shots/c1040-390x844-after.png) and [landscape before](sprint-shots/c1040-844x390-before.png) / [after](sprint-shots/c1040-844x390-after.png). Both headings and their controls are visible in each viewport at the inspected scroll position.
- Regression: 4/4 native Comfort Options, Runner Shapes, Portrait Framing and Touch Cancel. Latest full native 107/107 exact at 20:44:23 SGT (cycle 1038, player commit 432f6c41).

### Cycle 1041 (Dec 18) - put both run stats display options together (a49fc92e)
- What: Settings puts the yellow-text and smaller-text switches next to each other in the list under RUN STATS. Players can find both without scrolling through unrelated options. Neither switch changed behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1041-390x844-before.png) / [after](sprint-shots/c1041-390x844-after.png) and [landscape before](sprint-shots/c1041-844x390-before.png) / [after](sprint-shots/c1041-844x390-after.png). Both options are adjacent and readable under their own heading in both.
- Regression: 4/4 native Comfort Options, Stats in Play, Portrait Framing and How to Play. Latest full native 107/107 exact at 20:44:23 SGT (cycle 1038, player commit 432f6c41).

### Cycle 1042 (Dec 18) - group movement button and tap switches with touch layout (e648fe13)
- What: Movement buttons, Larger touch buttons and Tap to jump are now in TOUCH LAYOUT, with the button positioning and swipe pickers. The related help moved with the switches. No controls changed behavior.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1042-390x844-before.png) / [after](sprint-shots/c1042-390x844-after.png) and [landscape before](sprint-shots/c1042-844x390-before.png) / [after](sprint-shots/c1042-844x390-after.png). The heading, all three switches and button positioning appear together, without unrelated scenery settings between them.
- Regression: 4/4 native Comfort Options, Touch Cancel, Portrait Framing and How to Play on the final change. Latest full native 107/107 exact at 20:44:23 SGT (cycle 1038, player commit 432f6c41).

### Cycle 1043 (Dec 18) - put motion and visual effects controls together (be02644a)
- What: MOTION AND EFFECTS places the Fewer visual effects switch next to the Motion picker and their shared help, instead of separating them with unrelated switches. No comfort behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1043-390x844-before.png) / [after](sprint-shots/c1043-390x844-after.png) and [landscape before](sprint-shots/c1043-844x390-before.png) / [after](sprint-shots/c1043-844x390-after.png). The heading, both controls and the whole note fit together in both.
- Regression: full native 107/107, exact top-level inventory, at 21:34:49 SGT on this change (20+26+31+30).

### Cycle 1044 (Dec 18) - label the run cues and scenery controls in Settings (77786eab)
- What: A RUN CUES AND SCENERY heading separates the sky, lane divider, opening hint and hazard palette switches from the Help button and the next settings group. No setting behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1044-390x844-before.png) / [after](sprint-shots/c1044-390x844-after.png) and [landscape before](sprint-shots/c1044-844x390-before.png) / [after](sprint-shots/c1044-844x390-after.png). The heading and all four switches are readable in both viewports. The palette note is below the fold in landscape and remains scrollable.
- Regression: 4/4 native Comfort Options, How to Play, Portrait Framing and Compact Moon Layout. Latest full native 107/107 exact at 21:34:49 SGT (cycle 1043, player commit be02644a).

### Cycle 1045 (Dec 18) - explain what smaller run stats text changes (a5c65139)
- What: In Settings, Smaller run stats text now says that it keeps all counters and that Chase already uses the smaller size to fit the Shadow counter. No display or scoring behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1045-390x844-before.png) / [after](sprint-shots/c1045-390x844-after.png) and [landscape before](sprint-shots/c1045-844x390-before.png) / [after](sprint-shots/c1045-844x390-after.png). Both switches and the full new help are readable above the next section in both viewports.
- Regression: 4/4 native Comfort Options, How to Play, Portrait Framing and Stats in Play. Latest full native 107/107 exact at 21:34:49 SGT (cycle 1043, player commit be02644a).

### Cycle 1046 (Dec 18) - name the touch button height control precisely (73459e94)
- What: Taller touch buttons replaces Larger touch buttons, so Settings names the dimension the switch changes. How to Play uses the same label and explains why to use it. No button sizes, settings behavior or inputs changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1046-390x844-before.png) / [after](sprint-shots/c1046-390x844-after.png), [landscape before](sprint-shots/c1046-844x390-before.png) / [after](sprint-shots/c1046-844x390-after.png) and portrait Help [before](sprint-shots/c1046-390x844-before-help.png) / [after](sprint-shots/c1046-390x844-after-help.png). The switch stays on one line in both Settings viewports, and the Help sentence fits without adding a line to the Touch section.
- Regression: 4/4 native Comfort Options, How to Play, Portrait Framing and Touch Cancel. Latest full native 107/107 exact at 21:34:49 SGT (cycle 1043, player commit be02644a).

### Cycle 1047 (Dec 18) - show that Settings changes apply immediately (6d24ef3c)
- What: The top of Settings says changes apply as players make them, next to Close, so nobody needs to look for a separate Apply button. The setting callbacks and save behavior are unchanged.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1047-390x844-before.png) / [after](sprint-shots/c1047-390x844-after.png) and [landscape before](sprint-shots/c1047-844x390-before.png) / [after](sprint-shots/c1047-844x390-after.png). The note fits on one line under Close with Art Credits, How to Play and the first options still visible.
- Regression: 11/11 native Comfort Options, How to Play, Portrait Framing, Browser Save, Art Credits, Popup Focus, Settings Footer, Storage Warning, Systems, Runner Shapes and Opening Card. Three tests now locate Help or Credits by button name instead of child index; their existing popup and focus checks still pass. Latest full native 107/107 exact at 21:34:49 SGT (cycle 1043, player commit be02644a).

### Cycle 1048 (Dec 18) - explain the sky setting override (32f885a2)
- What: The sky toggle explains that Fewer visual effects hides sky stars even when the sky toggle is on. The note still distinguishes Guardian bonus collectibles. No scenery or collectible behavior changed.
- Verdict: improved. Inspected [portrait before](sprint-shots/c1048-390x844-before.png) / [after](sprint-shots/c1048-390x844-after.png) and [landscape before](sprint-shots/c1048-844x390-before.png) / [after](sprint-shots/c1048-844x390-after.png). The toggle and the full clarification fit together in both viewports.
- Regression: full native 107/107, exact top-level inventory, at 22:25:32 SGT on this change (20+26+31+30).

### Cycle 1049 (Dec 18) - space out the main menu mode picker rows (6175557c)
- What: The mode picker gives adjacent choices more vertical room. Popup row separation rises from 4 to 8 logical pixels, and the rendered menu reports a height of 253 instead of 225 logical pixels for the same seven modes. No other dropdown or game behavior changed.
- Verdict: improved. Inspected [390x844 before](sprint-shots/c1049-390x844-before.png) / [after](sprint-shots/c1049-390x844-after.png), [844x390 before](sprint-shots/c1049-844x390-before.png) / [after](sprint-shots/c1049-844x390-after.png), [320x568 before](sprint-shots/c1049-320x568-before.png) / [after](sprint-shots/c1049-320x568-after.png) and [568x320 before](sprint-shots/c1049-568x320-before.png) / [after](sprint-shots/c1049-568x320-after.png). Rows have more space, and the entire popup with all seven choices still fits below the picker at the four inspected sizes.
- Regression: 5/5 native Opening Card, Portrait Framing, Popup Focus, Daily Ritual and How to Play. Latest full native 107/107 exact at 22:25:32 SGT (cycle 1048, player commit 32f885a2).

### Cycle 1050 (Dec 18) - make the mode dropdown easier to spot (bee76a31)
- What: The main menu mode selector uses a brighter warm-cream chevron, with a 16-pixel texture instead of the default 12-pixel texture and a 12-pixel inset instead of 4 logical pixels. It looks distinct from the neighboring action buttons without moving or resizing the picker.
- Verdict: improved. Inspected [390x844 before](sprint-shots/c1050-390x844-before.png) / [after](sprint-shots/c1050-390x844-after.png), [844x390 before](sprint-shots/c1050-844x390-before.png) / [after](sprint-shots/c1050-844x390-after.png) and [320x568 before](sprint-shots/c1050-320x568-before.png) / [after](sprint-shots/c1050-320x568-after.png). The arrow is brighter and clear of the edge at all three sizes, with the mode label fully visible and identical picker bounds in each pair.
- Regression: 5/5 native Opening Card, Portrait Framing, Popup Focus, Daily Ritual and How to Play. Latest full native 107/107 exact at 22:25:32 SGT (cycle 1048, player commit 32f885a2).

### Cycle 1051 (Dec 18) - name the save that New Journey erases (0bfa3d10)
- What: The New Journey confirmation says ERASE STORY SAVE & RESTART? instead of ERASE SAVE & RESTART?, so players can tell it affects the Story checkpoint even if Chase or another mode is selected. The Story Saves Help quotes the exact new prompt. The same two presses are required.
- Verdict: improved. Inspected menu [390x844 before](sprint-shots/c1051-390x844-before-menu.png) / [after](sprint-shots/c1051-390x844-after-menu.png), [844x390 before](sprint-shots/c1051-844x390-before-menu.png) / [after](sprint-shots/c1051-844x390-after-menu.png) and [320x568 before](sprint-shots/c1051-320x568-before-menu.png) / [after](sprint-shots/c1051-320x568-after-menu.png), plus Help [portrait before](sprint-shots/c1051-390x844-before-help.png) / [after](sprint-shots/c1051-390x844-after-help.png) and [landscape before](sprint-shots/c1051-844x390-before-help.png) / [after](sprint-shots/c1051-844x390-after-help.png). The prompt fits without resizing or moving the button. Help kept its line count. First press visibly leaves Chase selected and retains the stored Story checkpoint and its two bridge pieces; the native test reloads to verify the save, then confirms and verifies the reset to Meadow Story.
- Regression: full native 107/107 exact at 22:56:37 SGT from fresh logs (20/20 + 26/26 + 31/31 + 30/30); 5/5 targeted suites also passed.

### Cycle 1052 (Dec 18) - keep the return-menu guidance clear of the start button (f6632659)
- What: Replace the dense return-menu paragraph with a line each for Story saves, browser-local endless bests and the Daily route change at local midnight. The Moon Festival ribbon remains on the art. First launch, save behavior, course generation and mode controls are unchanged.
- Verdict: improved. Inspected [390x844 before](sprint-shots/c1052-390x844-before.png) / [after](sprint-shots/c1052-390x844-after.png), [844x390 before](sprint-shots/c1052-844x390-before.png) / [after](sprint-shots/c1052-844x390-after.png) and [320x568 before](sprint-shots/c1052-320x568-before.png) / [after](sprint-shots/c1052-320x568-after.png). The three guidance lines now all fit above the start button in landscape; the old paragraph ran behind it. The title and guidance dropped from seven rendered lines to five including the spacer. Portrait art gained 52 logical pixels of height without moving the picker.
- Regression: 5/5 native Opening Card, Popup Focus, Portrait Framing, Daily Ritual and Story Voice. Latest full native 107/107 exact at 22:56:37 SGT (cycle 1051, player commit 0bfa3d10).

### Cycle 1053 (Dec 18) - cancel a pending Story reset when another mode is picked (b2386f6f)
- What: selecting another mode restores the ordinary New Journey button. The next press asks for fresh confirmation before clearing Story progress. Confirming twice without switching still starts a new Story; no checkpoint format or game tuning changed.
- Verdict: improved. On a disposable native save at Chapter 3, selecting Chase while the reset was armed used to leave the erase button live and the next press overwrote the saved checkpoint with Chapter 1. After the change, selecting Chase leaves Start Chase and New Journey visible; the next press opens a fresh confirmation and the Chapter 3 file remains byte-for-byte intact. Inspected [portrait before](sprint-shots/c1053-390x844-before.png) / [after](sprint-shots/c1053-390x844-after.png) and [landscape before](sprint-shots/c1053-844x390-before.png) / [after](sprint-shots/c1053-844x390-after.png). How to Play regression covers the mode change, unchanged saved progress on first press, and deliberate reset on second press.
- Regression: exact full native 107/107 at 23:17:45 SGT (20/20, 26/26, 31/31, 30/30). The first sweep found a stale Festival Dressing assertion from cycle 1052: it expected the festival name to also be repeated in the old body copy. Test-only repair ceb1d578 checks the actual visible named ribbon instead; meadow dressing, Light mode and banner checks remain intact. The repaired suite passed on rerun. The test-only repair is not counted.

### Cycle 1054 (Dec 18) - show the current sound state on the audio button (63e6803e)
- What: a speaker with a cross shows that audio is currently off; a speaker with waves shows that it is on. The existing TURN SOUND ON/OFF labels still name the action. This only adds static icons; the audio toggle, cues and sound settings are unchanged.
- Verdict: improved. Both button states now have distinct shapes without relying on color or on interpreting the action as status. The sound button stayed 44 logical pixels tall with exactly the same native bounds in each tested orientation; the toggle still went off, on, off. Inspected [portrait muted before](sprint-shots/c1054-390x844-before-muted.png) / [after](sprint-shots/c1054-390x844-after-muted.png), [portrait audible before](sprint-shots/c1054-390x844-before-audible.png) / [after](sprint-shots/c1054-390x844-after-audible.png), [landscape muted before](sprint-shots/c1054-844x390-before-muted.png) / [after](sprint-shots/c1054-844x390-after-muted.png) and [landscape audible before](sprint-shots/c1054-844x390-before-audible.png) / [after](sprint-shots/c1054-844x390-after-audible.png). Adjacent controls stayed in place.
- Regression: 8/8 fast native (Opening Card, Festival Dressing, How to Play, Pause Guard, Cue Pass, Music Loop, Portrait Framing and Web Export Compat). Latest full native 107/107 at 23:17:45 SGT (cycle 1053).

### Cycle 1055 (Dec 18) - size the festival ribbon correctly on first launch (a86aff7a)
- What: size the festival caption from the finished card bounds in the same layout pass. The old order read the previous width, including zero on the first opening, and picked the small caption even on a wide card.
- Verdict: improved. At 844x390 the first native frame now shows the full caption at 18 logical pixels instead of just MOON FESTIVAL at 13. The 573.46px logical card did not move. Portrait keeps its short 13px caption and 342px card, so it does not gain a wrap. Inspected [landscape before](sprint-shots/c1055-844x390-before.png) / [after](sprint-shots/c1055-844x390-after.png) and [portrait before](sprint-shots/c1055-390x844-before.png) / [after](sprint-shots/c1055-390x844-after.png).
- Regression: 5/5 fast native (Opening Card, Festival Dressing, How to Play, Portrait Framing and Popup Focus). Opening Card now checks caption choice against the actual card width across its resize cases. Latest full native 107/107 at 23:17:45 SGT (cycle 1053).

### Cycle 1056 (Dec 18) - put How to Play before Art Credits in Settings (139dade1)
- What: order the two Settings links with How to Play first, before Art Credits. The controls, popup actions and initial Close focus are unchanged.
- Verdict: improved. The native focus probe on both sizes shows that one Tab from Close now lands on the gameplay guide rather than Art Credits; credits remains immediately after it. Touch users also see the guide above the credits. Inspected [portrait before](sprint-shots/c1056-390x844-before.png) / [after](sprint-shots/c1056-390x844-after.png) and [landscape before](sprint-shots/c1056-844x390-before.png) / [after](sprint-shots/c1056-844x390-after.png). The settings list below keeps its position.
- Regression: 5/5 fast native (Settings Footer, How to Play, Art Credits, Popup Focus and Portrait Framing). Latest full native 107/107 at 23:17:45 SGT (cycle 1053).

### Cycle 1057 (Dec 18) - show the best score after a completed Daily replay (264d3a6e)
- What: a successful same-day replay that did not set a record shows the existing Daily best in the results card. The previous line repeated the 300m already in the run totals. New records, first clears, streak rules, saved scores and generation are unchanged.
- Verdict: improved. In the native 897-point replay, the results card now gives the 3,450-point target on the same six lines, without moving Replay Daily. The saved best and the two-day streak remain unchanged. Inspected [portrait before](sprint-shots/c1057-390x844-before.png) / [after](sprint-shots/c1057-390x844-after.png) and [landscape before](sprint-shots/c1057-844x390-before.png) / [after](sprint-shots/c1057-844x390-after.png).
- Regression: 5/5 fast native (Daily Ritual, Stats in Play, Pause Guard, Portrait Framing and Remember Mode). Daily Ritual checks that first-clear and new-record wording remain distinct and that an ordinary completed replay shows the stored best. Latest full native 107/107 at 23:17:45 SGT (cycle 1053).

### Midnight proof (Dec 19 SGT)
- Exact 107/107 native suites at 00:03:51 SGT (20/20, 26/26, 31/31, 30/30) on the final Dec 18 player state, including the Daily replay target. Final remote Dec 18 tally: 137 validated improvements. This proof and ledger update do not count.

### Cycle 1058 (Dec 19) - celebrate a new best only once the displayed score beats it (ca1ed610)
- What: trigger the one-time best-score feedback from whole points, matching the live score display and saved results. Score accumulation, rewards and record storage did not change.
- Verdict: improved. In the [native threshold probe](sprint-probes/c1058-best-threshold.txt) with a 1,000-point best, the old cue fired at internal 1,000.75 while the display still said 1,000. The new cue stays off at 1,000.75, fires once at 1,001, and does not repeat at 1,002. The saved threshold stayed 1,000 throughout. Stats in Play also checks the fractional tie, first whole point over it, one-shot behavior and no first-run cue.
- Regression: exact full native 107/107 at 00:12:59 SGT (20/20, 26/26, 31/31, 30/30).

### Cycle 1059 (Dec 19) - show the points target during a Daily replay (e9fcd167)
- What: the Daily replay HUD keeps the clear status and shows the best score instead of repeating the fixed 300m distance. First attempts still display the route goal. The current score, progress bar, saves and scoring rules are unchanged.
- Verdict: improved. At 182m and 897 points, the native HUD now shows the 3,450-point score target while the progress strip still shows 182 / 300m. The three HUD rows remain readable with the Pause button clear in both sizes. A staged five-digit mark also fit in the portrait probe. Inspected [portrait before](sprint-shots/c1059-390x844-before.png) / [after](sprint-shots/c1059-390x844-after.png) and [landscape before](sprint-shots/c1059-844x390-before.png) / [after](sprint-shots/c1059-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Daily Ritual, Compact Moon Layout, HUD Telemetry and Portrait Framing). Stats in Play checks a first Daily still shows the 300m goal and a replay shows the stored score. Latest exact full native 107/107 at 00:12:59 SGT (cycle 1058).

### Cycle 1060 (Dec 19) - recognize a matched best on the Daily replay result (bf6c1d7c)
- What: call out a score tie on a completed same-day Daily replay without calling it a new record. Lower scores still show the target; higher scores keep the new-best notice. Saved points, route, replay and streak rules are unchanged.
- Verdict: improved. With a staged 3,450-point tie, the card now says Matched Daily best: 3,450 pts and still shows the seven-day streak. Both native layouts retain six lines and the same Replay Daily bounds. Inspected [portrait before](sprint-shots/c1060-390x844-before.png) / [after](sprint-shots/c1060-390x844-after.png) and [landscape before](sprint-shots/c1060-844x390-before.png) / [after](sprint-shots/c1060-844x390-after.png).
- Regression: 5/5 fast native (Daily Ritual, Stats in Play, Game Feel, Portrait Framing and Stats Labels). Daily Ritual checks lower, tied and higher replays and confirms the tie leaves the record and streak unchanged. Latest exact full native 107/107 at 00:12:59 SGT (cycle 1058).

### Cycle 1061 (Dec 19) - show the Daily best after a replay crash (41e7fd2a)
- What: after a Daily replay ends in a crash without a new record, show the best score to beat and confirm that the day's clear still counts. First-attempt crash and replay new-record messages are unchanged. No changes to score, streak, save or retries.
- Verdict: improved. At 897 points and 182m the result now keeps the clear status and shows the 3,450-point mark without moving Replay Daily. Native probe verified the stored score and seven-day streak stayed put. Inspected [portrait before](sprint-shots/c1061-390x844-before.png) / [after](sprint-shots/c1061-390x844-after.png) and [landscape before](sprint-shots/c1061-844x390-before.png) / [after](sprint-shots/c1061-844x390-after.png).
- Regression: exact full native 107/107 at 00:59:17 SGT (20/20, 26/26, 31/31, 30/30). Updated the old replay copy assertion and staged a below-best crash in Daily Ritual, which also verifies score and streak retention.

### Cycle 1062 (Dec 19) - recognize the first Daily score on a ritual clear (5017a0da)
- What: a clear that sets the player's first positive Daily score now recognizes that result instead of repeating the 300m already shown above it. Existing record, streak, replay and route rules are unchanged.
- Verdict: improved. The staged 1,576-point first clear now says First Daily score! and still shows the distance, new streak and Replay Daily in the same positions. Inspected [portrait before](sprint-shots/c1062-390x844-before.png) / [after](sprint-shots/c1062-390x844-after.png) and [landscape before](sprint-shots/c1062-844x390-before.png) / [after](sprint-shots/c1062-844x390-after.png), each on a fresh save.
- Regression: 5/5 fast native (Daily Ritual, Stats in Play, Game Feel, Stats Labels and Portrait Framing). Daily Ritual distinguishes the first-score message from a new record; Stats in Play still checks the ordinary clear note. Latest exact full native 107/107 at 00:59:17 SGT (cycle 1061).

### Cycle 1063 (Dec 19) - show when the Daily can keep a streak going (eaf05f6a)
- What: when yesterday was the most recent clear and the saved streak is at least two days, the picker says today's run can keep that streak going and still shows the personal best. A cleared or expired streak uses the existing state. No changes to any saved progress or clear rules.
- Verdict: improved. With yesterday cleared, the seven-day streak and 3,450-point best stay visible and the picker names the reason to start today's run. Matched picker and Start Daily bounds in all three captures. Inspected [compact portrait before](sprint-shots/c1063-320x568-before.png) / [after](sprint-shots/c1063-320x568-after.png), [portrait before](sprint-shots/c1063-390x844-before.png) / [after](sprint-shots/c1063-390x844-after.png) and [landscape before](sprint-shots/c1063-844x390-before.png) / [after](sprint-shots/c1063-844x390-after.png).
- Regression: 5/5 fast native (Browser Save, Daily Ritual, Remember Mode, Opening Card and Portrait Framing). Browser Save checks yesterday, today and expired streak states. Latest exact full native 107/107 at 00:59:17 SGT (cycle 1061).

### Cycle 1064 (Dec 19) - show that a failed Daily can still keep the streak (cdbb792d)
- What: when today's first clear is still pending and yesterday's streak can continue, a crash result shows the distance shortfall and that a retry can still keep the streak. The retry action, best score and streak rules did not change.
- Verdict: improved. A staged 282m miss with a seven-day streak now shows 18m short and confirms that the streak is still live. All three native sizes retain the same six lines and Retry Daily bounds. The save still held yesterday's clear and the seven-day streak. Inspected [compact portrait before](sprint-shots/c1064-320x568-before.png) / [after](sprint-shots/c1064-320x568-after.png), [portrait before](sprint-shots/c1064-390x844-before.png) / [after](sprint-shots/c1064-390x844-after.png) and [landscape before](sprint-shots/c1064-844x390-before.png) / [after](sprint-shots/c1064-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Daily Ritual, Browser Save, Retry Inputs and Portrait Framing). Stats in Play covers the streak-preserving miss, ordinary miss, new best and replay. Latest exact full native 107/107 at 00:59:17 SGT (cycle 1061).

### Cycle 1065 (Dec 19) - show the active Daily streak while paused (9f1cc13c)
- What: while paused on an uncleared Daily with an active streak of at least two days, say that clearing the run keeps the streak. A replay still shows its best score instead. No changes to pause, saves, scoring or clear rules.
- Verdict: improved. At 182m and 957 points, the seven-day streak appears below the existing distance, shield, and time details without moving Resume Run. Inspected [compact portrait before](sprint-shots/c1065-320x568-before.png) / [after](sprint-shots/c1065-320x568-after.png), [portrait before](sprint-shots/c1065-390x844-before.png) / [after](sprint-shots/c1065-390x844-after.png) and [landscape before](sprint-shots/c1065-844x390-before.png) / [after](sprint-shots/c1065-844x390-after.png).
- Regression: 5/5 fast native (Pause Guard, Daily Ritual, Popup Focus, Stats in Play and Portrait Framing). Pause Guard checks that the timer and streak survive pause and resume unchanged. Latest exact full native 107/107 at 00:59:17 SGT (cycle 1061).

### Cycle 1066 (Dec 19) - keep the Daily replay HUD current after beating the best (c4c40dda)
- What: once a running Daily replay beats the saved score in whole points, the HUD keeps the clear status and confirms the target was beaten rather than showing a stale target. Ties still show the target. No changes to the run, score, save, route or streak.
- Verdict: improved. At 4,129 points on a replay with a 3,450-point saved best, it now says Cleared · Best beaten, with the 182 / 300m progress and Pause button unchanged. The saved best was still 3,450 during the run. Inspected [compact portrait before](sprint-shots/c1066-320x568-before.png) / [after](sprint-shots/c1066-320x568-after.png), [portrait before](sprint-shots/c1066-390x844-before.png) / [after](sprint-shots/c1066-390x844-after.png) and [landscape before](sprint-shots/c1066-844x390-before.png) / [after](sprint-shots/c1066-844x390-after.png).
- Regression: exact full native 107/107 at 01:44:04 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play checks the fractional tie, first displayed point over the best and the unchanged saved score.

### Cycle 1067 (Dec 19) - show the lead over the Daily best while paused (8d664dba)
- What: a paused Daily replay that is ahead of the saved best now shows the whole-point lead. Below the target or tied, the pause card still shows the target. No changes to scoring, saving, streaks or pause controls.
- Verdict: improved. At 4,129 points against a stored 3,450, pause reads 679 pts over Daily best. The distance remaining, shield status and Resume Run bounds stay the same. Inspected [compact portrait before](sprint-shots/c1067-320x568-before.png) / [after](sprint-shots/c1067-320x568-after.png), [portrait before](sprint-shots/c1067-390x844-before.png) / [after](sprint-shots/c1067-390x844-after.png) and [landscape before](sprint-shots/c1067-844x390-before.png) / [after](sprint-shots/c1067-844x390-after.png).
- Regression: 5/5 fast native (Pause Guard, Popup Focus, Stats in Play, Portrait Framing and Daily Ritual). Pause Guard checks a displayed tie, one-point lead, larger lead and unchanged score and shield on resume. Daily Ritual stages a known below-best attempt for its existing shield and target check. Latest full native 107/107 at 01:44:04 SGT (cycle 1066).

### Cycle 1068 (Dec 19) - show the points gap on a near-best Daily replay clear (0c2213b2)
- What: on a completed Daily replay within 10% below the best, add the number of points the player fell short while keeping the target in view. A tie, new best or wider miss keeps its existing message. No changes to scoring, saves, streaks or course.
- Verdict: improved. At 3,432 points the card shows the 3,450 best and the 18-point gap, without moving Replay Daily or losing the seven-day streak or score breakdown. The saved record remained 3,450. Inspected [compact portrait before](sprint-shots/c1068-320x568-before.png) / [after](sprint-shots/c1068-320x568-after.png), [portrait before](sprint-shots/c1068-390x844-before.png) / [after](sprint-shots/c1068-390x844-after.png) and [landscape before](sprint-shots/c1068-844x390-before.png) / [after](sprint-shots/c1068-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Stats Labels, Portrait Framing, Pause Guard and Daily Ritual). Daily Ritual covers the close miss, ordinary miss, tie, new best and unchanged same-day streak. Latest full native 107/107 at 01:44:04 SGT (cycle 1066).

### Cycle 1069 (Dec 19) - recognize a tied Daily best after a replay crash (0a3dfa69)
- What: a same-day replay that ends in a crash but ties the best in whole points now recognizes the tie and confirms that the clear still counts. Lower scores still show the target and higher scores still show the new best. No changes to run or save logic.
- Verdict: improved. At 182m and 3,450 displayed points, the card says Clear kept · Best matched, without changing the jump tip, score breakdown, seven-day streak in the picker or Replay Daily bounds. Saved best stayed at 3,450. Inspected [compact portrait before](sprint-shots/c1069-320x568-before.png) / [after](sprint-shots/c1069-320x568-after.png), [portrait before](sprint-shots/c1069-390x844-before.png) / [after](sprint-shots/c1069-390x844-after.png) and [landscape before](sprint-shots/c1069-844x390-before.png) / [after](sprint-shots/c1069-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Stats Labels, Retry Inputs, Portrait Framing and Daily Ritual). Stats in Play checks a displayed tie with a fractional lead, and Daily Ritual still checks a below-best replay crash. Latest full native 107/107 at 01:44:04 SGT (cycle 1066).

### Cycle 1070 (Dec 19) - show the active streak in the Daily opening tip (9e24a1ad)
- What: when today's Daily can still extend a streak of two days or more, the opening tip connects the 300m goal to keeping that streak. The dodge instructions, optional hint timing, replay tip and default fresh-run tip are unchanged.
- Verdict: improved. A seven-day streak now gives the player a reason to clear the route as it begins. Both tip rows and the HUD and controls fit in the same places. The save still shows yesterday's clear and a seven-day streak. Inspected [compact portrait before](sprint-shots/c1070-320x568-before.png) / [after](sprint-shots/c1070-320x568-after.png), [portrait before](sprint-shots/c1070-390x844-before.png) / [after](sprint-shots/c1070-390x844-after.png) and [landscape before](sprint-shots/c1070-844x390-before.png) / [after](sprint-shots/c1070-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Browser Save, Opening Card, Portrait Framing and Daily Ritual). Stats in Play covers yesterday's active streak, an expired streak, today's replay and the unchanged dodge instructions. Latest full native 107/107 at 01:44:04 SGT (cycle 1066).

### Cycle 1071 (Dec 19) - show points needed to beat the Daily best while paused (f181d724)
- What: pausing a near-best Daily replay now shows the number of whole points needed to beat the best. At a displayed tie the pause card recognizes the match and needs one more point. Bigger gaps keep the target readout, and a lead still shows points over the best. No scoring, save or run changes.
- Verdict: improved. With a 3,450-point best, the 3,432-point replay shows the 19 points needed for a new best, and the 3,450-point replay shows the tie and the one-point goal. The 118m remaining, shield and Resume Run stayed visible and the record did not change. Inspected [compact portrait before](sprint-shots/c1071-320x568-before.png) / [after](sprint-shots/c1071-320x568-after.png), [portrait before](sprint-shots/c1071-390x844-before.png) / [after](sprint-shots/c1071-390x844-after.png) and [landscape tie before](sprint-shots/c1071-844x390-before.png) / [after](sprint-shots/c1071-844x390-after.png).
- Regression: exact full native 107/107 at 02:33:56 SGT (20/20, 26/26, 31/31 and 30/30 in fresh logs). Pause Guard covers near, wide and tied scores and unchanged points and shield on resume.

### Cycle 1072 (Dec 19) - show near-best gaps on the Daily replay crash card (8d2b742a)
- What: a same-day replay crash within 10% below the best shows how close the score was, confirms today's clear still counts and retains the best in the picker. Ties, new bests and wider misses keep their existing copy. No run, save or scoring changes.
- Verdict: improved. At a stored 3,450 best, native renders show 18 pts shy at 3,432 and 1 pt shy at 3,449. The low-block advice, score sources, 3,450 PB, seven-day streak and Replay Daily button stayed visible. Inspected [compact portrait before](sprint-shots/c1072-320x568-before.png) / [after](sprint-shots/c1072-320x568-after.png), [portrait before](sprint-shots/c1072-390x844-before.png) / [after](sprint-shots/c1072-390x844-after.png) and [landscape before](sprint-shots/c1072-844x390-before.png) / [after](sprint-shots/c1072-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Daily Ritual, Stats Labels, Portrait Framing and Retry Inputs). Daily Ritual verifies the singular and wide-miss states and unchanged record and streak. Latest exact full native 107/107 at 02:33:56 SGT (cycle 1071).

### Cycle 1073 (Dec 19) - keep the active Daily streak goal in the HUD (42a12e52)
- What: the live Daily HUD shows that 300m keeps an active streak, even after the opening tip disappears. The normal goal stays for a fresh or expired streak and replay status is unchanged. No run or save changes.
- Verdict: improved. At 182m, with the opening tip gone, the HUD still says 300m keeps 7-day streak. The 182 / 300m progress line, Pause position, and touch controls are unchanged; the save still shows yesterday's clear. Inspected [compact portrait before](sprint-shots/c1073-320x568-before.png) / [after](sprint-shots/c1073-320x568-after.png), [portrait before](sprint-shots/c1073-390x844-before.png) / [after](sprint-shots/c1073-390x844-after.png) and [landscape before](sprint-shots/c1073-844x390-before.png) / [after](sprint-shots/c1073-844x390-after.png).
- Regression: 5/5 fast native (Stats in Play, Daily Ritual, Stats Labels, Portrait Framing and Web Export Compatibility). Stats in Play verifies yesterday, expired streak, today's replay and the unchanged saved count. Latest exact full native 107/107 at 02:33:56 SGT (cycle 1071).

### Cycle 1074 (Dec 19) - explain the active streak on Daily discard prompts (3d6fa418)
- What: if today's first clear is still pending and yesterday's streak can continue, the Daily restart and exit prompts now explain that a clear today keeps the streak. Same-day replay and ordinary discard prompts stay unchanged. No changes to the discard or save rules.
- Verdict: improved. The native restart and exit prompts say that the attempt ends and still explain how to preserve the four-day streak. Keep Run, confirm, and the same-course note remain visible and the saved four-day streak is unchanged. Inspected [compact portrait restart before](sprint-shots/c1074-320x568-before.png) / [after](sprint-shots/c1074-320x568-after.png), [portrait restart before](sprint-shots/c1074-390x844-before.png) / [after](sprint-shots/c1074-390x844-after.png) and [landscape exit before](sprint-shots/c1074-844x390-before.png) / [after](sprint-shots/c1074-844x390-after.png).
- Regression: 5/5 fast native (Pause Guard, Daily Ritual, Endless Discard, Popup Focus and Portrait Framing). Pause Guard confirms both actions retain the date and streak, and the fresh and replay prompts are unchanged. Latest exact full native 107/107 at 02:33:56 SGT (cycle 1071).

### Cycle 1075 (Dec 19) - explain that a same-day Daily replay keeps the clear (79ebef59)
- What: How to Play now confirms that a crash in a same-day replay leaves the clear and streak intact. It still explains the same route, best-score opportunity, halfway notice, shield, retry, midnight reset and consecutive-day streak. No gameplay or save changes.
- Verdict: improved. Players can decide whether to replay without wondering if a crash takes away the clear. The complete Daily paragraph and next section title remain readable at all three sizes. Inspected [compact portrait before](sprint-shots/c1075-320x568-before.png) / [after](sprint-shots/c1075-320x568-after.png), [portrait before](sprint-shots/c1075-390x844-before.png) / [after](sprint-shots/c1075-390x844-after.png), and [landscape before](sprint-shots/c1075-844x390-before.png) / [after](sprint-shots/c1075-844x390-after.png).
- Regression: 5/5 fast native (How to Play, Daily Ritual, Moon Names, Popup Focus and Portrait Framing). How to Play asserts the new copy; Daily Ritual covers the underlying replay behavior. Latest exact full native 107/107 at 02:33:56 SGT (cycle 1071).

### Cycle 1076 (Dec 19) - confirm today's clear on the Daily replay pause card (9af43f5b)
- What: the pause summary now says today's clear is kept during a same-day Daily replay. First attempts are unchanged. No changes to the clear, scoring or save rules.
- Verdict: improved. The central pause card now explains what the replay cannot undo, even in landscape where the small HUD record is not shown. Distance left, shield, run totals and best-score goal stay visible without overlapping Resume or any other button. Inspected [compact portrait before](sprint-shots/c1076-320x568-before.png) / [after](sprint-shots/c1076-320x568-after.png), [portrait before](sprint-shots/c1076-390x844-before.png) / [after](sprint-shots/c1076-390x844-after.png) and [landscape tie before](sprint-shots/c1076-844x390-before.png) / [after](sprint-shots/c1076-844x390-after.png).
- Regression: exact full native 107/107 at 03:27:08 SGT (20/20, 26/26, 31/31, 30/30). Pause Guard and Daily Ritual verify replay-only wording, the best-score line and the unchanged record.

### Cycle 1077 (Dec 19) - explain the retry route after a missed Daily clear (6a02c9e2)
- What: when Retry Daily will use the same route, the failure card says it stays the same until local midnight. If midnight changed the seed while the run was still active, the card does not promise the same route. No gameplay, scoring or save changes.
- Verdict: improved. The player knows they can use what they learned from the crash on another attempt. The note fits with the dodge advice, 18m shortfall, active streak, new best and score breakdown without blocking Retry. Inspected [compact portrait before](sprint-shots/c1077-320x568-before.png) / [after](sprint-shots/c1077-320x568-after.png), [portrait before](sprint-shots/c1077-390x844-before.png) / [after](sprint-shots/c1077-390x844-after.png) and [landscape before](sprint-shots/c1077-844x390-before.png) / [after](sprint-shots/c1077-844x390-after.png). Also checked the landscape combination of an active streak and a new best.
- Regression: 5/5 fast native (Stats in Play, Daily Ritual, Stats Labels, Retry Inputs and Portrait Framing). Stats in Play verifies the current-seed and mismatched-seed cases, including the unchanged Retry Daily action. Latest exact full native 107/107 at 03:27:08 SGT (cycle 1076).

### Cycle 1078 (Dec 19) - warn before a Daily restart changes the route (148d2ee5)
- What: the Daily restart confirmation now says it uses today's new route when the current attempt was seeded on a different day. Normal same-day and replay prompts are unchanged. No changes to restart, seed selection or save rules.
- Verdict: improved. The old generic same-course line could mislead a runner returning after midnight. The new line explains the choice without shifting Keep Run or Discard & Restart. Inspected [compact portrait before](sprint-shots/c1078-320x568-before.png) / [after](sprint-shots/c1078-320x568-after.png), [portrait before](sprint-shots/c1078-390x844-before.png) / [after](sprint-shots/c1078-390x844-after.png) and [landscape before](sprint-shots/c1078-844x390-before.png) / [after](sprint-shots/c1078-844x390-after.png).
- Regression: 5/5 fast native (Pause Guard, Daily Ritual, Popup Focus, Endless Discard and Portrait Framing). Pause Guard verifies the previous-date seed remains until confirmation, then today's seed is used and the saved clear and streak are unchanged. Latest exact full native 107/107 at 03:27:08 SGT (cycle 1076).

### Cycle 1079 (Dec 19) - remind paused Mission players to jump low blocks (343fa749)
- What: the mochi phase pause card now explains how to avoid losing hearts to low blocks. The frost crossing and Guardian keep their own advice. No changes to obstacles, hearts, progress or scoring.
- Verdict: improved. Early in the mochi hunt and one pickup from the crossing, players can see how to protect their remaining hearts before resuming. The mochi goal, hearts, score, time and buttons stay in view. Inspected [compact portrait before](sprint-shots/c1079-320x568-before.png) / [after](sprint-shots/c1079-320x568-after.png), [portrait before](sprint-shots/c1079-390x844-before.png) / [after](sprint-shots/c1079-390x844-after.png) and [landscape before](sprint-shots/c1079-844x390-before.png) / [after](sprint-shots/c1079-844x390-after.png).
- Regression: 5/5 fast native (Pause Guard, Systems, Popup Focus, Endless Discard and Portrait Framing). Pause Guard checks the new hint, unchanged phase-two advice and identical mochi, score, time and hearts after resuming. Latest exact full native 107/107 at 03:27:08 SGT (cycle 1076).

### Cycle 1080 (Dec 19) - explain the mochi reset on Mission restart (993f23ba)
- What: if the player restarts Mission while gathering mochi and has collected some, the confirmation says the new attempt starts with zero. The later-phase warning and restart rules are unchanged.
- Verdict: improved. A player with one mochi or five can see the cost of restarting before deciding. Keep Run and Discard & Restart stay in their usual positions. Inspected [compact portrait before](sprint-shots/c1080-320x568-before.png) / [after](sprint-shots/c1080-320x568-after.png), [portrait before](sprint-shots/c1080-390x844-before.png) / [after](sprint-shots/c1080-390x844-after.png) and [landscape before](sprint-shots/c1080-844x390-before.png) / [after](sprint-shots/c1080-844x390-after.png).
- Regression: 5/5 fast native (Pause Guard, Systems, Popup Focus, Endless Discard and Portrait Framing). Pause Guard verifies Keep Run preserves all five mochi and confirmation starts at zero. Latest exact full native 107/107 at 03:27:08 SGT (cycle 1076).

### Cycle 1081 (Dec 19) - explain the Mission phase reset before exiting (41436539)
- What: exiting an unfinished Mission in Phase 2 or 3 now says the next Mission starts at Phase 1. The Phase 1 confirmation and earned-completion note stay unchanged.
- Verdict: improved. The new line makes it clear that the current phase is not a checkpoint. Inspected the Frost Moon Crossing exit confirmation in [compact portrait before](sprint-shots/c1081-320x568-before.png) / [after](sprint-shots/c1081-320x568-after.png), [portrait before](sprint-shots/c1081-390x844-before.png) / [after](sprint-shots/c1081-390x844-after.png) and [landscape before](sprint-shots/c1081-844x390-before.png) / [after](sprint-shots/c1081-844x390-after.png). Keep Run and Discard & Exit to Menu are fully visible and unchanged.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30) at 04:16:05 SGT. Pause Guard proves Keep Run preserves the crossing; exiting and starting a new Mission returns to Phase 1. Endless Discard separately verifies the earned-completion prompt and stats.

### Cycle 1082 (Dec 19) - name the Frost Moon Crossing survival goal on pause (73e8eef2)
- What: the Phase 2 pause card now says to survive the remaining time to face the Guardian. It uses the same timer and keeps the obstacle advice and run stats.
- Verdict: improved. The countdown now tells the player what to do, instead of only announcing when the Guardian wakes. The line fits at 18s in [compact portrait before](sprint-shots/c1082-320x568-before.png) / [after](sprint-shots/c1082-320x568-after.png), at 7s in [portrait before](sprint-shots/c1082-390x844-before.png) / [after](sprint-shots/c1082-390x844-after.png), and at 1s in [landscape before](sprint-shots/c1082-844x390-before.png) / [after](sprint-shots/c1082-844x390-after.png). Buttons and obstacle advice remain readable in all six inspected views.
- Regression: 5/5 fast native (Pause Guard, Systems, Portrait Framing, Popup Focus and Endless Discard). Pause Guard confirms the timer stays frozen while paused and resumes at the same crossing time. Exact full native 107/107 at 04:16:05 SGT (cycle 1081).

### Cycle 1083 (Dec 19) - name the survival goal on the live Frost Crossing meter (47f3b57c)
- What: the live crossing meter now names the stage and tells the player to survive the remaining seconds. The pause card already explains that the Guardian is next. Nothing changes the timer, meter, or event timing.
- Verdict: improved. The active caption describes the player's immediate goal and no longer repeats the Guardian wording when the halfway notice is on screen. Inspected [compact portrait before](sprint-shots/c1083-320x568-before.png) / [after](sprint-shots/c1083-320x568-after.png) at 14s, [portrait before](sprint-shots/c1083-390x844-before.png) / [after](sprint-shots/c1083-390x844-after.png) at the midpoint, and [landscape before](sprint-shots/c1083-844x390-before.png) / [after](sprint-shots/c1083-844x390-after.png) at 1s. Hazard advice and the meter stay unobstructed.
- Regression: 5/5 fast native (Systems, Portrait Framing, Pause Guard, How to Play and Endless Discard). Systems checks the 9s caption with a half-width meter and verifies the unchanged halfway notice and Guardian entry. Exact full native 107/107 at 04:16:05 SGT (cycle 1081).

### Cycle 1084 (Dec 19) - match Frost Crossing retry advice to the obstacle that hit (4394a1a4)
- What: the Frost Crossing result after an arch hit advises sliding under the arch; after a low-block hit it advises jumping the block. An unknown hit keeps the combined tip. The recorded outcome and all run rules stay the same.
- Verdict: improved. The result gives one useful correction for the obstacle that ended the run. The old tip wrapped in portrait and the new one fits on one line in both portrait sizes. Inspected arch hits in [compact portrait before](sprint-shots/c1084-320x568-before.png) / [after](sprint-shots/c1084-320x568-after.png) and [landscape before](sprint-shots/c1084-844x390-before.png) / [after](sprint-shots/c1084-844x390-after.png), and low block in [portrait before](sprint-shots/c1084-390x844-before.png) / [after](sprint-shots/c1084-390x844-after.png). Retry Mission and the result stats are visible in all six images.
- Regression: 5/5 fast native (Stats in Play, Systems, Portrait Framing, Endless Discard and Difficulty Data). Stats in Play verifies both hits, unknown-source fallback, and unchanged history outcomes. Exact full native 107/107 at 04:16:05 SGT (cycle 1081).

### Cycle 1085 (Dec 19) - give the Mission Guardian retry the right low-block advice (5398703b)
- What: a low-block hit in the Guardian fight now tells the player to jump the block. An unknown hit gives the correct block and firing advice; a ring hit retains its own advice. No change to hazards, stats, scores, saves or retries.
- Verdict: improved. The result no longer warns about bolts that this fight does not spawn. The before and after captures use a low block generated in Mission Phase 3 and a real collision. Inspected [compact portrait before](sprint-shots/c1085-320x568-before.png) / [after](sprint-shots/c1085-320x568-after.png), [portrait before](sprint-shots/c1085-390x844-before.png) / [after](sprint-shots/c1085-390x844-after.png) and [landscape before](sprint-shots/c1085-844x390-before.png) / [after](sprint-shots/c1085-844x390-after.png). The result stats and Retry Mission stay visible.
- Regression: exact full native 107/107 at 04:57:12 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play checks specific low-block advice, existing ring advice and the unknown-hit fallback.

### Cycle 1086 (Dec 19) - teach both FIRE controls when the Mission Guardian wakes (508412bb)
- What: the introduction tells players to match the Guardian's lane, wait for its shield to open, then press F or tap FIRE. It keeps the two-hit limit. No changes to controls, timing, hits or the live cues.
- Verdict: improved. Both inputs are now named before the player has to fire. Inspected the first opening in [compact portrait before](sprint-shots/c1086-320x568-before.png) / [after](sprint-shots/c1086-320x568-after.png), [compact with Large Text before](sprint-shots/c1086-320x568-large-before.png) / [after](sprint-shots/c1086-320x568-large-after.png), [portrait before](sprint-shots/c1086-390x844-before.png) / [after](sprint-shots/c1086-390x844-after.png), and [landscape before](sprint-shots/c1086-844x390-before.png) / [after](sprint-shots/c1086-844x390-after.png). The cue and FIRE button are clear in all eight images. The fixture fast-forwards the crossing clock and suppresses ordinary waves.
- Regression: 6/6 fast native (Systems, Guardian In-flight HUD, Guardian Feedback, Eclipse Rings, Portrait Framing and How to Play). Systems checks the new intro and the unchanged five-second banner and HP display. Exact full native 107/107 at 04:57:12 SGT (cycle 1085).

### Cycle 1087 (Dec 19) - identify the Frost Crossing jump and slide controls (81549361)
- What: when the Frost Crossing begins, the four-second banner pairs arches with Down or SLIDE and low blocks with Space or JUMP. The short hint that follows still spells out how to dodge both. Controls, obstacles, phase timing and the countdown are unchanged.
- Verdict: improved. Players get the key and the matching button as the hazards change, and the stage name already appears on the timer. Inspected [compact portrait with Large Text before](sprint-shots/c1087-320x568-before.png) / [after](sprint-shots/c1087-320x568-after.png), [portrait before](sprint-shots/c1087-390x844-before.png) / [after](sprint-shots/c1087-390x844-after.png), and [landscape before](sprint-shots/c1087-844x390-before.png) / [after](sprint-shots/c1087-844x390-after.png). The status, timer and buttons remain visible. The captures show the opening transition before the frost palette takes over.
- Regression: exact full native 107/107 (20/20, 26/26, 31/31, 30/30) at 05:16:34 SGT. Systems verifies the updated banner, the unchanged four seconds and subsequent hazard hint, the midpoint and entry to the Guardian fight.

### Cycle 1088 (Dec 19) - teach Frost Crossing swipes when touch buttons are hidden (cfdd9b12)
- What: with on-screen buttons turned off, the Frost Crossing intro now says to swipe down for arches and swipe up for low blocks. It still lists the keyboard keys. Players who keep the buttons still see the existing button and key hint. No input, timer or hazard rules changed.
- Verdict: improved. The intro no longer points at missing buttons in gesture mode. Inspected [compact portrait with Large Text before](sprint-shots/c1088-320x568-before.png) / [after](sprint-shots/c1088-320x568-after.png), [portrait before](sprint-shots/c1088-390x844-before.png) / [after](sprint-shots/c1088-390x844-after.png), and [landscape before](sprint-shots/c1088-844x390-before.png) / [after](sprint-shots/c1088-844x390-after.png). Both lines and the countdown fit in all six views.
- Regression: 6/6 fast native (Systems, Touch Cancel, Encounter Layout, Portrait Framing, How to Play and Eclipse Rings). Systems checks both banners and runs actual touch events through the input handler to verify swiping down slides and swiping up jumps with tap-to-jump off. Exact full native 107/107 at 05:16:34 SGT (cycle 1087).

### Cycle 1089 (Dec 19) - celebrate the sixth mochi at the Frost Crossing handoff (fe1196c9)
- What: the phase handoff now confirms all six mochi were found as the progress display switches from gathering to the Frost Crossing timer. The existing feel-gated sky-shift pop, flash, chime and phase rules are unchanged.
- Verdict: improved. The player sees why the route changed and gets credit for the goal that just disappeared. Inspected [compact portrait in Light Mode and Large Text before](sprint-shots/c1089-320x568-before.png) / [after](sprint-shots/c1089-320x568-after.png), [portrait before](sprint-shots/c1089-390x844-before.png) / [after](sprint-shots/c1089-390x844-after.png), and [landscape before](sprint-shots/c1089-844x390-before.png) / [after](sprint-shots/c1089-844x390-after.png). All use an actual sixth pickup and show the timer, controls and two hazard hints unchanged.
- Regression: 6/6 fast native (Systems, Stats in Play, Portrait Framing, HUD Telemetry, Guardian In-flight HUD and Pause Guard). Systems checks an actual sixth pickup, the phase handoff at zero crossing time and the following hint. Exact full native 107/107 at 05:16:34 SGT (cycle 1087).

### Cycle 1090 (Dec 19) - show mochi progress on the Mission gathering result (55041d6b)
- What: a loss during the gathering stage now shows how many of the six mochi the player got and keeps the jump advice. Stats, saved results and retries stay the same.
- Verdict: improved. Players can see how close they were to finishing the stage. Inspected [compact portrait at 5/6 before](sprint-shots/c1090-320x568-before.png) / [after](sprint-shots/c1090-320x568-after.png), [portrait at 4/6 before](sprint-shots/c1090-390x844-before.png) / [after](sprint-shots/c1090-390x844-after.png) and [landscape at 0/6 before](sprint-shots/c1090-844x390-before.png) / [after](sprint-shots/c1090-844x390-after.png). The fixtures collect placed treats through the game loop and end on a generated low block. Counts, advice, stats and Retry Mission fit in both orientations.
- Regression: 6/6 fast native (Stats in Play, Stats Labels, Endless Discard, Systems, Portrait Framing and Difficulty Data). Stats in Play checks 0/6 and 5/6 as well as unchanged later-phase advice and history. Exact full native 107/107 at 05:16:34 SGT (cycle 1087).

### Cycle 1091 (Dec 19) - explain what the six mochi open at Mission launch (93cc4771)
- What: the opening banner tells players that six mochi open the Frost Crossing. It keeps the low-block jump advice and the Guardian destination. The seven-second opening and all phase rules are unchanged.
- Verdict: improved. The opening connects the live mochi counter to its reward rather than treating collection and the Guardian as unrelated goals. An earlier three-line version overlapped the counter in compact portrait; the revised two-line version leaves it clear. Inspected [compact portrait with Light Mode and Large Text before](sprint-shots/c1091-320x568-before.png) / [after](sprint-shots/c1091-320x568-after.png), [portrait before](sprint-shots/c1091-390x844-before.png) / [after](sprint-shots/c1091-390x844-after.png) and [landscape before](sprint-shots/c1091-844x390-before.png) / [after](sprint-shots/c1091-844x390-after.png).
- Regression: exact full native 107/107 (20/20, 26/26, 31/31, 30/30) at 05:59:46 SGT. Systems checks the banner text and that its seven-second duration and subsequent phase handoffs still hold.

### Cycle 1092 (Dec 19) - name how many mochi remain at the gathering midpoint (61aeec1f)
- What: the third pickup says "3 MORE MOCHI TO CROSS" instead of "HALFWAY TO THE FROST MOON". Pickup timing, points, cue duration and rules are unchanged.
- Verdict: improved. The cue names what to collect next instead of sounding like a distance update. The fixture collected three placed treats through the actual pickup loop. Inspected [compact portrait with Light Mode and Large Text before](sprint-shots/c1092-320x568-before.png) / [after](sprint-shots/c1092-320x568-after.png), [portrait before](sprint-shots/c1092-390x844-before.png) / [after](sprint-shots/c1092-390x844-after.png), and [landscape before](sprint-shots/c1092-844x390-before.png) / [after](sprint-shots/c1092-844x390-after.png). The cue fits alongside the banner and half-filled meter.
- Regression: 6/6 fast native (Systems, Stats in Play, Portrait Framing, HUD Telemetry, Game Feel and Cue Scale). Systems verifies the third pickup shows the cue in the HUD while pickups one, two and four do not start it. Exact full native 107/107 at 05:59:46 SGT (cycle 1091).

### Cycle 1093 (Dec 19) - show time left after losing the Frost Crossing (f8325e0c)
- What: the failure card reports the seconds left on the Frost Crossing clock, using the same rounding as the live timer. It keeps the advice for the obstacle that ended the run. No timing, history, score or retry rules changed.
- Verdict: improved. Players can tell whether they nearly reached the Guardian and how to avoid the obstacle. Inspected [compact portrait with Light Mode and Large Text at 8s before](sprint-shots/c1093-320x568-before.png) / [after](sprint-shots/c1093-320x568-after.png), [portrait at 4s before](sprint-shots/c1093-390x844-before.png) / [after](sprint-shots/c1093-390x844-after.png) and [landscape at 1s before](sprint-shots/c1093-844x390-before.png) / [after](sprint-shots/c1093-844x390-after.png). Each fixture advances the crossing clock in the game loop and ends with a generated arch or low-block collision. The settled card retains the same stats and Retry Mission.
- Regression: 6/6 fast native (Systems, Stats in Play, Portrait Framing, Endless Discard, Stats Labels and Difficulty Data). Stats in Play checks the arch, low block and fallback. Exact full native 107/107 at 05:59:46 SGT (cycle 1091).

### Cycle 1094 (Dec 19) - show how close the Mission Guardian was to defeat (62512af9)
- What: the final-phase loss card now shows how many hits the Guardian still needed, alongside the low-block or eclipse-ring advice. This is display only; the history reason, points and retry are unchanged.
- Verdict: improved. The player can distinguish a one-hit miss from a fight that barely started, and still sees what to dodge. Inspected [compact portrait with Light Mode and Large Text at 1 hit before](sprint-shots/c1094-320x568-before.png) / [after](sprint-shots/c1094-320x568-after.png), [portrait at 4 hits before](sprint-shots/c1094-390x844-before.png) / [after](sprint-shots/c1094-390x844-after.png) and [landscape at 2 hits before](sprint-shots/c1094-844x390-before.png) / [after](sprint-shots/c1094-844x390-after.png). The fixtures land actual shots, then lose the last heart to a generated low block or eclipse ring. Count, advice, stats and Retry Mission remain visible in each view.
- Regression: exact full native 107/107 (20/20, 26/26, 31/31, 30/30) at 06:37:45 SGT. Stats in Play checks singular/plural counts, the shield-opening fallback and saved outcomes; Eclipse Rings checks a real fatal Mission ring.

### Cycle 1095 (Dec 19) - match Frost Crossing pause tips to the active controls (f16c1da7)
- What: the Frost Crossing pause card pairs overhead arches with SLIDE or Down and low blocks with JUMP or Space. With on-screen buttons off, it gives swipe directions and still lists both keyboard keys. Resume, hazards and the timer are unchanged.
- Verdict: improved. The pause card tells players how to act when the intro is gone, without asking for buttons they turned off. Inspected [compact gesture portrait with Light Mode and Large Text before](sprint-shots/c1095-320x568-before.png) / [after](sprint-shots/c1095-320x568-after.png), [button portrait before](sprint-shots/c1095-390x844-before.png) / [after](sprint-shots/c1095-390x844-after.png) and [gesture landscape before](sprint-shots/c1095-844x390-before.png) / [after](sprint-shots/c1095-844x390-after.png). The summary, both tips and all action buttons fit at the captured sizes.
- Regression: 6/6 fast native (Pause Guard, Systems, Portrait Framing, Touch Cancel, Endless Discard and How to Play). Pause Guard checks both tips, the frozen timer and that resume and discard still work. Exact full native 107/107 at 06:37:45 SGT (cycle 1094).

### Cycle 1096 (Dec 19) - show mochi still needed on the Mission pause card (f6f7a2fc)
- What: the Phase 1 pause card now says how many more mochi open the Frost Crossing. The live HUD still shows how many of the six have been collected. The pause, jump tip, points and goal are unchanged.
- Verdict: improved. The card gives the player the number to collect when they resume, even in landscape where the live HUD is hidden while paused. Inspected [compact portrait with Light Mode and Large Text at 1 left before](sprint-shots/c1096-320x568-before.png) / [after](sprint-shots/c1096-320x568-after.png), [portrait at 6 left before](sprint-shots/c1096-390x844-before.png) / [after](sprint-shots/c1096-390x844-after.png) and [landscape at 3 left before](sprint-shots/c1096-844x390-before.png) / [after](sprint-shots/c1096-844x390-after.png). The fixtures collect generated treats through the pickup loop, then pause; the summary and actions fit at all three sizes.
- Regression: 6/6 fast native (Pause Guard, Systems, Portrait Framing, Endless Discard, HUD Telemetry and Stats in Play). Pause Guard checks 6 and 1 left and that resuming keeps progress. Exact full native 107/107 at 06:37:45 SGT (cycle 1094).

### Cycle 1097 (Dec 19) - keep swipe directions after the Frost Crossing intro (15cd5ffe)
- What: once the four-second opening banner ends, the running Frost Crossing tip tells players with on-screen buttons off to swipe down for arches and up for low blocks. The existing button-mode hint, countdown and control behavior are unchanged.
- Verdict: improved. Players who missed the opening still have the gestures at hand. Inspected [compact gesture portrait with Light Mode and Large Text before](sprint-shots/c1097-320x568-before.png) / [after](sprint-shots/c1097-320x568-after.png), [button portrait before](sprint-shots/c1097-390x844-before.png) / [after](sprint-shots/c1097-390x844-after.png) and [gesture landscape before](sprint-shots/c1097-844x390-before.png) / [after](sprint-shots/c1097-844x390-after.png). The hint fits on one line and the timer and meter are still clear.
- Regression: 6/6 fast native (Pause Guard, Systems, Portrait Framing, Touch Cancel, HUD Telemetry and How to Play). Systems checks both settings after the intro ends. Exact full native 107/107 at 06:37:45 SGT (cycle 1094).


### Cycle 1098 (Dec 19) - name what happens when the Frost Crossing timer ends (b9bfe3a6)
- What: in the last three seconds, the HUD says GUARDIAN WAKES IN 3s, then 2s and 1s. At four seconds and above, it still says to survive the Frost Crossing. The timer and phase transition are unchanged.
- Verdict: improved. The last three seconds tell the player what comes next without moving the meter or hiding the obstacle advice. Inspected [compact gesture portrait with Light Mode and Large Text at 3s before](sprint-shots/c1098-320x568-before.png) / [after](sprint-shots/c1098-320x568-after.png), [button portrait at 2s before](sprint-shots/c1098-390x844-before.png) / [after](sprint-shots/c1098-390x844-after.png), and [gesture landscape at 1s before](sprint-shots/c1098-844x390-before.png) / [after](sprint-shots/c1098-844x390-after.png). The fixture generated a low-block wave and verified the Guardian had not entered. Meter fill widths were unchanged in all three pairs.
- Regression: exact full native 107/107 at 07:28:29 SGT. Systems checks the 4s boundary, all three new labels, that the Crossing phase remains active through 1s, and the later Guardian entry.


### Cycle 1099 (Dec 19) - say how many mochi short the Mission ended (84fefcec)
- What: the mochi-gathering result states how many short of the Frost Crossing the run ended. A hit on the same frame as the sixth pickup can report that all six were found. The low-block tip, result stats, saved outcome, and Retry Mission button are unchanged.
- Verdict: improved. The player sees the distance from the goal without working it out from a fraction. Inspected [compact Light Mode portrait at 1 short before](sprint-shots/c1099-320x568-before.png) / [after](sprint-shots/c1099-320x568-after.png), [portrait at 6 short before](sprint-shots/c1099-390x844-before.png) / [after](sprint-shots/c1099-390x844-after.png), and [landscape at 3 short before](sprint-shots/c1099-844x390-before.png) / [after](sprint-shots/c1099-844x390-after.png). The fixtures collected generated mochi and ended on generated low-block hits. The text fits at all three sizes.
- Regression: 6/6 fast native (Stats in Play, Systems, Pause Guard, Portrait Framing, HUD Telemetry and Endless Discard). Stats in Play checks 6 and 1 short, the six-found boundary, and the unchanged retry and saved outcome. Exact full native 107/107 at 07:28:29 SGT (cycle 1098).


### Cycle 1100 (Dec 19) - keep the Mission mochi reminder accurate (bb8b70bf)
- What: if the halfway reminder is still showing when the player collects the fourth mochi, it now says two more instead of three. It does not restart the reminder timer or change what happens on the fifth pickup.
- Verdict: improved. The old reminder contradicted the 4 / 6 HUD and meter after quick pickups. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1100-320x568-before.png) / [after](sprint-shots/c1100-320x568-after.png), [button portrait before](sprint-shots/c1100-390x844-before.png) / [after](sprint-shots/c1100-390x844-after.png), and [gesture landscape before](sprint-shots/c1100-844x390-before.png) / [after](sprint-shots/c1100-844x390-after.png). All collect four generated mochi after the intro. The meter remains 120 px wide in game coordinates, and the jump cue is unchanged.
- Regression: 6/6 fast native (Systems, HUD Telemetry, Portrait Framing, Pause Guard, Stats in Play and Guardian Pickups). Systems checks third, fourth and fifth pickups and that the reminder timer is not reset. Exact full native 107/107 at 07:28:29 SGT (cycle 1098).


### Cycle 1101 (Dec 19) - teach the active jump controls at Mission start (5f9d092c)
- What: the Mission opening still says that six mochi open the Frost Crossing. For low blocks it now names JUMP and Space with movement buttons on, or swipe up and Space with the buttons hidden.
- Verdict: improved. The first obstacle has an instruction the player can act on with their current controls. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1101-320x568-before.png) / [after](sprint-shots/c1101-320x568-after.png), [button portrait before](sprint-shots/c1101-390x844-before.png) / [after](sprint-shots/c1101-390x844-after.png), and [gesture landscape before](sprint-shots/c1101-844x390-before.png) / [after](sprint-shots/c1101-844x390-after.png). Goal, hint and progress fit on separate lines above the generated low block, with the same banner time and control visibility in each pair.
- Regression: 6/6 fast native (Systems, Touch Cancel, How to Play, Portrait Framing, HUD Telemetry and Story Voice). Systems checks both starting messages and that the banner lasts seven seconds. Exact full native 107/107 at 07:28:29 SGT (cycle 1098).


### Cycle 1102 (Dec 19) - keep the all-lanes warning after the Mission ring launches (ae879c92)
- What: the incoming Mission eclipse ring now says it covers all lanes as well as when to jump. The charging cue, Story ring and attack behavior are unchanged.
- Verdict: improved. A player who missed the charge can still see that switching lanes will not help. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1102-320x568-before.png) / [after](sprint-shots/c1102-320x568-after.png), [button portrait before](sprint-shots/c1102-390x844-before.png) / [after](sprint-shots/c1102-390x844-after.png), and [gesture landscape before](sprint-shots/c1102-844x390-before.png) / [after](sprint-shots/c1102-844x390-after.png). The launched ring is at z=-14.50 at the same 11.03s Guardian clock, with all three hearts. The cue fits on one line and the on-track JUMP label stays visible.
- Regression: 6/6 fast native (Eclipse Rings, Guardian In-flight HUD, Systems, Pause Guard, Portrait Framing and HUD Telemetry). Eclipse Rings checks charge, actual launch and the resulting retry tip. Exact full native 107/107 at 07:28:29 SGT (cycle 1098).


### Cycle 1103 (Dec 19) - show the eclipse ring covers all lanes on pause (1c16ad51)
- What: Story and Mission pause cards tell players that the ring covers all lanes, both while it charges and once it launches. The jump timing remains specific to each state.
- Verdict: improved. The pause overlay can hide parts of the ring, but the player can see that changing lanes is not a way around it. Inspected [compact Light Mode Mission charge before](sprint-shots/c1103-320x568-before.png) / [after](sprint-shots/c1103-320x568-after.png), [Story portrait after launch before](sprint-shots/c1103-390x844-before.png) / [after](sprint-shots/c1103-390x844-after.png), and [Mission landscape after launch before](sprint-shots/c1103-844x390-before.png) / [after](sprint-shots/c1103-844x390-after.png). The fixtures pause during real ring windows and confirm the Guardian clock stays frozen. The advice and all pause actions fit in all three sizes.
- Regression: exact full native 107/107 at 08:19:36 SGT. Eclipse Rings checks the two pause messages and that pause freezes the charging timer and the launched ring.


### Cycle 1104 (Dec 19) - explain eclipse ring lane coverage on Mission retry (9b3d77f0)
- What: when an eclipse ring ends the Mission, the retry card retains the Guardian hit count and tells players to jump as the ring nears because it covers all lanes. Advice for other hits and all combat remain unchanged.
- Verdict: improved. The old tip named the jump timing but left players guessing whether they could dodge sideways. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1104-320x568-before.png) / [after](sprint-shots/c1104-320x568-after.png), [button portrait before](sprint-shots/c1104-390x844-before.png) / [after](sprint-shots/c1104-390x844-after.png), and [gesture landscape before](sprint-shots/c1104-844x390-before.png) / [after](sprint-shots/c1104-844x390-after.png) after a real ring takes the last heart. With a deliberate line break, the advice fits above the same stats and retry action in all three.
- Regression: 6/6 fast native (Eclipse Rings, Stats in Play, Portrait Framing, Systems, Pause Guard and Guardian In-flight HUD). The ring test verifies an actual fatal collision; Stats in Play checks retry advice for every Mission phase. Exact full native 107/107 at 08:19:36 SGT (cycle 1103).


### Cycle 1105 (Dec 19) - explain eclipse ring lanes on Story retry (28c3e557)
- What: the Story checkpoint card identifies the eclipse ring as an all-lane hazard and tells players to jump as it reaches them. The count of saved pieces remains visible; checkpoint and combat behavior are unchanged.
- Verdict: improved. The previous copy named the collision and its timing without saying that a lane change would not help. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1105-320x568-before.png) / [after](sprint-shots/c1105-320x568-after.png), [button portrait before](sprint-shots/c1105-390x844-before.png) / [after](sprint-shots/c1105-390x844-after.png), and [gesture landscape before](sprint-shots/c1105-844x390-before.png) / [after](sprint-shots/c1105-844x390-after.png). All show the settled checkpoint after a generated ring takes the last heart at the same 12.24s Guardian clock. The card retains five safe pieces and all actions fit.
- Regression: 6/6 fast native (Eclipse Rings, Story Voice, Stats in Play, Portrait Framing, Retry Inputs and Systems). Eclipse Rings verifies the actual fatal hit, saved pieces and retry action. Exact full native 107/107 at 08:19:36 SGT (cycle 1103).


### Cycle 1106 (Dec 19) - teach both Guardian bolt dodges on Story retry (331fd732)
- What: a fatal Guardian bolt still prompts switching lanes at lock-on and now offers jumping as the bolt reaches the player. The bridge-piece count stays on its own line. Attack and retry behavior do not change.
- Verdict: improved. Players who miss the lane-change cue get a second dodge to try. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1106-320x568-before.png) / [after](sprint-shots/c1106-320x568-after.png), [button portrait before](sprint-shots/c1106-390x844-before.png) / [after](sprint-shots/c1106-390x844-after.png), and [gesture landscape before](sprint-shots/c1106-844x390-before.png) / [after](sprint-shots/c1106-844x390-after.png). Each settled retry follows the same aimed bolt at 2.42s, with five safe pieces and all actions fitting.
- Regression: 6/6 fast native (Guardian In-flight HUD, Guardian Aim, Eclipse Rings, Portrait Framing, Retry Inputs and Story Voice). Guardian In-flight verifies the fatal bolt, a separate successful timed jump, and the checkpoint action. Exact full native 107/107 at 08:19:36 SGT (cycle 1103).


### Cycle 1107 (Dec 19) - show jump timing while the Guardian takes aim (b9a2ca1e)
- What: the Story HUD tells players still in the aimed lane to jump when the bolt nears. It keeps the closed-shield state and lane-change advice. Players already clear of the target lane still see STAY CLEAR.
- Verdict: improved. The previous aim cue could invite a jump before the bolt launched. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1107-320x568-before.png) / [after](sprint-shots/c1107-320x568-after.png), [button portrait before](sprint-shots/c1107-390x844-before.png) / [after](sprint-shots/c1107-390x844-after.png), and [right-lane gesture landscape before](sprint-shots/c1107-844x390-before.png) / [after](sprint-shots/c1107-844x390-after.png). Each warning is at the same 0.57s age and three hearts; the new prompt fits on one line beneath the unchanged lane cue.
- Regression: 6/6 fast native (Guardian In-flight HUD, Guardian Aim, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight covers center and outer warnings and verifies STAY CLEAR after a lane change. Exact full native 107/107 at 08:19:36 SGT (cycle 1103).


### Cycle 1108 (Dec 19) - keep Story bolt timing visible after launch (94d9bfde)
- What: after a Guardian bolt launches with its shield still closed, Story players in the bolt lane keep the instruction to jump when the bolt nears. Players outside that lane still see STAY CLEAR; the open-shield advice and attack timing are unchanged.
- Verdict: improved. Replaces a WAIT cue that competed with the dodge cue. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1108-320x568-before.png) / [after](sprint-shots/c1108-320x568-after.png), [button portrait before](sprint-shots/c1108-390x844-before.png) / [after](sprint-shots/c1108-390x844-after.png), and [right-lane gesture landscape before](sprint-shots/c1108-844x390-before.png) / [after](sprint-shots/c1108-844x390-after.png). The timing cue fits on one line in each layout; each pair has the same bolt z=-8.40, Guardian clock 1.80s and three hearts.
- Regression: 6/6 fast native (Guardian In-flight HUD, Guardian Aim, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play); exact full native 107/107 at 09:07:22 SGT. Guardian In-flight covers the center and both edge lanes, the outside-lane cue and open-shield behavior.


### Cycle 1109 (Dec 19) - name the next action after a Guardian bolt (4864c190)
- What: when a Story player is safely outside an incoming bolt lane that also blocks the open Guardian, the HUD now says to line up after the bolt. The other HUD line still identifies the bolt lane and says STAY CLEAR. In-lane dodge advice and attack timings do not change.
- Verdict: improved. The new cue tells the player when to return to the firing lane rather than giving two ways of saying to wait. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1109-320x568-before.png) / [after](sprint-shots/c1109-320x568-after.png), [button portrait before](sprint-shots/c1109-390x844-before.png) / [after](sprint-shots/c1109-390x844-after.png), and [gesture landscape before](sprint-shots/c1109-844x390-before.png) / [after](sprint-shots/c1109-844x390-after.png). All show the center player with three hearts and the bolt in the left firing lane at 2.42s; the cue fits on one line in each layout.
- Regression: 6/6 fast native (Guardian In-flight HUD, Guardian Aim, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight verifies the new safe-lane cue, the distinct in-lane cue, and the restored firing prompt once the bolt leaves. Exact full native 107/107 at 09:07:22 SGT (cycle 1108).


### Cycle 1110 (Dec 19) - show Story bolt jump timing in pause (5b93527b)
- What: the Story Guardian pause summary now tells players in the targeted lane to jump as the bolt nears, whether it is still aiming or already in flight. The lane-change alternative and outside-lane warnings stay as they were.
- Verdict: improved. Players deciding what to do after resuming no longer have to guess when to jump. Inspected [compact Light Mode gesture warning before](sprint-shots/c1110-320x568-before.png) / [after](sprint-shots/c1110-320x568-after.png), [button portrait in-flight before](sprint-shots/c1110-390x844-before.png) / [after](sprint-shots/c1110-390x844-after.png), and [gesture landscape left-lane warning before](sprint-shots/c1110-844x390-before.png) / [after](sprint-shots/c1110-844x390-after.png). All retain the same one-line cue and unobstructed pause buttons. The attack clocks stayed frozen at 0.55s during the warning and 1.80s in flight, with three hearts in all pairs.
- Regression: 6/6 fast native (Guardian In-flight HUD, Guardian Aim, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight verifies warning and launched-bolt instructions, the frozen clock, and the unchanged safe-lane pause cue. Exact full native 107/107 at 09:07:22 SGT (cycle 1108).


### Cycle 1111 (Dec 19) - show when to return to the firing lane on pause (c37f225f)
- What: if the Story Guardian is open but its bolt blocks the firing lane, the pause screen tells players who are already clear to line up after it passes. The message still names the blocked lane, and the in-lane dodge instructions are unchanged.
- Verdict: improved. The pause screen now tells players what to do after the wait instead of only saying to let the bolt pass. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1111-320x568-before.png) / [after](sprint-shots/c1111-320x568-after.png), [button portrait before](sprint-shots/c1111-390x844-before.png) / [after](sprint-shots/c1111-390x844-after.png), and [gesture landscape before](sprint-shots/c1111-844x390-before.png) / [after](sprint-shots/c1111-844x390-after.png). All show the center player with three hearts, a frozen 2.42s clock, and the bolt blocking the left firing lane. The cue remains one line and clear of the buttons.
- Regression: exact full native 107/107 at 09:37:17 SGT. Guardian In-flight verifies the pause cue in the safe lane and that the normal firing instruction returns after the bolt clears.


### Cycle 1112 (Dec 19) - name the open Story firing lane after the bolt clears (928a96c8)
- What: once the Story Guardian is open and no bolt is approaching, the regular opening HUD tells off-lane players which way to move before firing. Already aligned, final-hit and active-bolt cues are unchanged. No changes to firing or attack windows.
- Verdict: improved. Players get an explicit first move rather than a generic ALIGN AND FIRE. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1112-320x568-before.png) / [after](sprint-shots/c1112-320x568-after.png), [gesture landscape before](sprint-shots/c1112-844x390-before.png) / [after](sprint-shots/c1112-844x390-after.png), and [aligned button portrait control before](sprint-shots/c1112-390x844-before.png) / [after](sprint-shots/c1112-390x844-after.png). All show the same 3.28s opening, three hearts, and no approaching bolt. The off-lane cue fits on one line and the aligned cue is unchanged.
- Regression: 7/7 fast native (Guardian In-flight HUD, Guardian Aim, Guardian Feedback, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight verifies left, right and center prompts and the switch after the bolt clears; Guardian Feedback retains final-hit coverage. Exact full native 107/107 at 09:37:17 SGT (cycle 1111).


### Cycle 1113 (Dec 19) - keep Story FIRE neutral until the player lines up (d0a551bf)
- What: during a Story Guardian opening, FIRE stays neutral in the wrong lane and still turns mint in the Guardian's lane. This matches the existing Mission feedback. FIRE remains available, and shooting, hit limits and opening timing are unchanged.
- Verdict: improved. The button no longer signals readiness while the HUD is telling the player to move first. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1113-320x568-before.png) / [after](sprint-shots/c1113-320x568-after.png), [button portrait before](sprint-shots/c1113-390x844-before.png) / [after](sprint-shots/c1113-390x844-after.png), and [gesture landscape before](sprint-shots/c1113-844x390-before.png) / [after](sprint-shots/c1113-844x390-after.png). The open shield and MOVE LEFT message are identical at 3.28s with three hearts; the button changed from mint modulation (0.74, 1, 0.857, 1) to neutral (1, 1, 1, 1) in all three off-lane setups.
- Regression: 7/7 fast native (Guardian In-flight HUD, Guardian Aim, Guardian Feedback, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight verifies neutral but enabled FIRE off-lane and mint feedback when lined up in Story and Mission. Exact full native 107/107 at 09:37:17 SGT (cycle 1111).


### Cycle 1114 (Dec 19) - give the final Story Guardian hit an action cue (336b0062)
- What: when the Story Guardian needs one more hit and the shield is open and clear, the HUD says which way to move if needed, or FIRE NOW if already lined up. Bolt, ring and two-hit-limit cues are unchanged, as are the shield timing and firing rules.
- Verdict: improved. The final-hit line gives the immediate action rather than asking everyone to align. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1114-320x568-before.png) / [after](sprint-shots/c1114-320x568-after.png), [aligned button portrait before](sprint-shots/c1114-390x844-before.png) / [after](sprint-shots/c1114-390x844-after.png), and [gesture landscape before](sprint-shots/c1114-844x390-before.png) / [after](sprint-shots/c1114-844x390-after.png). The same 7.39s Guardian clock, three hearts, one hit left and no bolt were verified in each pair. The new cue fits on one line in all three layouts.
- Regression: 7/7 fast native (Guardian In-flight HUD, Guardian Aim, Guardian Feedback, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). The Story checks cover the aligned cue and all three off-lane directions. Exact full native 107/107 at 09:37:17 SGT (cycle 1111).


### Cycle 1115 (Dec 19) - give lined-up Story players the fire cue (86d46c78)
- What: during a regular Story Guardian opening, the HUD says FIRE NOW when the player is lined up and no bolt is in the firing lane. A bolt in a different lane keeps its separate stay-clear warning. If it blocks the firing lane, the existing dodge and wait cues still take priority. No firing, attack or opening rules changed.
- Verdict: improved. The HUD confirms the current lane is right instead of telling aligned players to move. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1115-320x568-before.png) / [after](sprint-shots/c1115-320x568-after.png), [button portrait before](sprint-shots/c1115-390x844-before.png) / [after](sprint-shots/c1115-390x844-after.png), and [gesture landscape before](sprint-shots/c1115-844x390-before.png) / [after](sprint-shots/c1115-844x390-after.png). In gesture layouts, the left-lane player has three hearts and the center bolt warning stays on its own line at 2.42s. The button portrait shows the same aligned cue after the bolt clears at 3.28s. No control or label moves in the rendered pairs.
- Regression: exact full native 107/107 at 10:19:07 SGT. Guardian Aim and Guardian In-flight check fire readiness after a dodge, readiness when the bolt is in a different lane, and that a bolt blocking the firing lane takes priority.


### Cycle 1116 (Dec 19) - keep FIRE neutral while the firing lane is threatened (db97b958)
- What: during a Story Guardian opening, an approaching bolt in the player's firing lane suppresses the mint FIRE highlight. The neutral control is still enabled. A bolt in a different lane does not suppress it, and mint returns as soon as the aligned lane is clear. No attack, firing or dodge behavior changed.
- Verdict: improved. The FIRE color now agrees with LET BOLT PASS instead of telling the player to fire with one cue and to wait with the other. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1116-320x568-before.png) / [after](sprint-shots/c1116-320x568-after.png), [gesture landscape before](sprint-shots/c1116-844x390-before.png) / [after](sprint-shots/c1116-844x390-after.png), and [clear-lane button portrait control before](sprint-shots/c1116-390x844-before.png) / [after](sprint-shots/c1116-390x844-after.png). The same left bolt at 2.42s changed the tint from (0.74, 1.0, 0.857, 1.0) to fully neutral in both affected layouts; the clear-lane 3.28s control stayed mint.
- Regression: 7/7 fast native (Guardian In-flight HUD, Guardian Aim, Guardian Feedback, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight checks the neutral enabled button under a bolt threat and the mint cue when the bolt is elsewhere. Exact full native 107/107 at 10:19:07 SGT (cycle 1115).


### Cycle 1117 (Dec 19) - put bolt timing ahead of firing advice in the threatened lane (a1709c31)
- What: when the Story Guardian opens and a bolt still bears down on an off-lane player, the HUD leaves the shield state visible and tells the player to jump when the bolt nears. The top cue keeps the lane-change option. Firing cues for safe aligned players, blocked firing lanes, the two-hit cap and all combat behavior are unchanged.
- Verdict: improved. The lower line no longer asks the threatened player to align and fire before addressing the bolt. Inspected [compact Light Mode gesture portrait before](sprint-shots/c1117-320x568-before.png) / [after](sprint-shots/c1117-320x568-after.png), [gesture landscape before](sprint-shots/c1117-844x390-before.png) / [after](sprint-shots/c1117-844x390-after.png), and [safe aligned button portrait before](sprint-shots/c1117-390x844-before.png) / [after](sprint-shots/c1117-390x844-after.png). All show 2.42s on the Guardian clock with three hearts. The new line fits below the center and right dodge cues, and the safe control still says FIRE NOW.
- Regression: 7/7 fast native (Guardian In-flight HUD, Guardian Aim, Guardian Feedback, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Guardian In-flight checks the threatened lane, safe lane and the two-hit limit in the same encounter. Exact full native 107/107 at 10:19:07 SGT (cycle 1115).


### Cycle 1118 (Dec 19) - show how to get under the falling stars (b6e8f5f1)
- What: before the first catch in the Story or Mission finale, the HUD now says to move under falling stars. The prompt still calls them a bonus and gives way to the same catch and points tally after the first pickup. Catch detection, points and the storm timer are unchanged.
- Verdict: improved. The prompt gives a move to try rather than only naming the goal. Inspected [compact Light Mode Story portrait before](sprint-shots/c1118-320x568-before.png) / [after](sprint-shots/c1118-320x568-after.png), [button Story portrait before](sprint-shots/c1118-390x844-before.png) / [after](sprint-shots/c1118-390x844-after.png), and [gesture Mission landscape before](sprint-shots/c1118-844x390-before.png) / [after](sprint-shots/c1118-844x390-after.png). The finale clock is 1.13s, with three spawned stars and zero catches in each pair. The new prompt fits on one line in all three layouts.
- Regression: 7/7 fast native (Star Storm, Guardian Feedback, Guardian In-flight HUD, Eclipse Rings, Portrait Framing, HUD Telemetry and How to Play). Star Storm checks the cue in both modes, the switch to the tally after catching, and the unpenalized zero-catch Mission result. Exact full native 107/107 at 10:19:07 SGT (cycle 1115).


### Cycle 1119 (Dec 19) - distinguish Mission ring charge from the jump cue (c8933f9e)
- What: during the Mission charge, the HUD tells players to wait, then jump. Once the ring launches, the existing cue still says to jump when it reaches them. Ring timing, speed and collision are unchanged.
- Verdict: improved. The charge phase names the immediate action instead of repeating jump advice before the ring is moving. Inspected [compact Light Mode gesture before](sprint-shots/c1119-320x568-before.png) / [after](sprint-shots/c1119-320x568-after.png), [portrait buttons before](sprint-shots/c1119-390x844-before.png) / [after](sprint-shots/c1119-390x844-after.png) and [landscape gesture before](sprint-shots/c1119-844x390-before.png) / [after](sprint-shots/c1119-844x390-after.png). Each shows the same charge at age 0.15 seconds, with three hearts and Fire still disabled. All three cues fit without moving controls.
- Exact full native: 107/107 at 11:07:50 SGT (20/20, 26/26, 31/31, 30/30). Eclipse Rings checks both Mission timing cues and the same launch, jump-clear and all-lane hit behavior.


### Cycle 1120 (Dec 19) - name the bolt dodge on the Mission retry card (93311c59)
- What: a bolt that ends the Mission guardian fight now prompts the player to switch lanes at lock-on, instead of giving the generic advice to fire. The detailed outcome names the bolt and gives a timed jump as the alternative. Ring and other retry text, remaining Guardian hits, retry action, scoring and combat are unchanged.
- Verdict: improved. The advice addresses the hit that ended the run. Inspected [compact Light Mode before](sprint-shots/c1120-320x568-before.png) / [after](sprint-shots/c1120-320x568-after.png), [portrait buttons before](sprint-shots/c1120-390x844-before.png) / [after](sprint-shots/c1120-390x844-after.png) and [landscape before](sprint-shots/c1120-844x390-before.png) / [after](sprint-shots/c1120-844x390-after.png). Each displays two Guardian hits left, 1,000 points, 315m, six treats and 1m 14s. Reworked the three-line draft to one line, keeping Retry and Stats visible in all three sizes.
- Regression: 7/7 targeted (Stats in Play, Eclipse Rings, Guardian Feedback, Guardian In-flight HUD, Star Storm, Portrait Framing, How to Play). Stats in Play checks the cause-specific cue and stored outcome against other Mission deaths. Latest exact native 107/107 at 11:07:50 SGT (cycle 1119).


### Cycle 1121 (Dec 19) - give Grove branch retries one move to try (b867fd9c)
- What: after a run-ending Cinnamon Grove branch hit, the Story checkpoint card tells the player to slide (buttons) or swipe down (gestures) as the branch reaches them. The general tips remain for other Grove retry cases. Controls, branch movement and hit detection are unchanged.
- Verdict: improved. The retry names which move and when, replacing unrelated advice to jump. Inspected [compact Light Mode gesture before](sprint-shots/c1121-320x568-before.png) / [after](sprint-shots/c1121-320x568-after.png), [portrait buttons before](sprint-shots/c1121-390x844-before.png) / [after](sprint-shots/c1121-390x844-after.png) and [landscape gesture before](sprint-shots/c1121-844x390-before.png) / [after](sprint-shots/c1121-844x390-after.png). All pairs keep two bridge pieces, the same line count and the same Retry Checkpoint position.
- Regression: 7/7 targeted (Stats in Play, Eclipse Rings, Story Voice, How to Play, Portrait Framing, Shadow Bell and Cue Pass). Stats in Play confirms both control prompts, the branch-specific timing, and that another Grove hit keeps the general advice. Latest exact native 107/107 at 11:07:50 SGT (cycle 1119).


### Cycle 1122 (Dec 19) - name the actual Storm Sea whirlpool on retry (c6b6ef6a)
- What: after a fatal Storm Sea whirlpool hit, the Story retry tells the player to jump the whirlpool, or swipe up to jump in gesture mode. Other Storm Sea hits retain the lightning-arch advice. No physics or checkpoint changes.
- Verdict: improved. The card now names the hazard on the track instead of waves and gives one move to try. Inspected [compact Light Mode before](sprint-shots/c1122-320x568-before.png) / [after](sprint-shots/c1122-320x568-after.png), [portrait buttons before](sprint-shots/c1122-390x844-before.png) / [after](sprint-shots/c1122-390x844-after.png) and [landscape gesture before](sprint-shots/c1122-844x390-before.png) / [after](sprint-shots/c1122-844x390-after.png). Three bridge pieces safe and unchanged Retry placement in each pair; one fewer message line in landscape.
- Regression: 7/7 targeted (Stats in Play, Sea Hazards, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Updated the old Storm Sea example to simulate a lightning-arch hit, with both whirlpool control modes separately tested. Latest exact native 107/107 at 11:07:50 SGT (cycle 1119).


### Cycle 1123 (Dec 19) - show the lightning gate dodge on Storm Sea retry (6bcab0bc)
- What: after a fatal lightning gate hit, the Story checkpoint card now tells button players to slide and gesture players to swipe down under the gate. The whirlpool jump cue remains distinct. No change to the gate, controls, collision or checkpoint state.
- Verdict: improved. The card no longer leads with jump advice when the hazard called for a slide. Inspected [compact Light Mode before](sprint-shots/c1123-320x568-before.png) / [after](sprint-shots/c1123-320x568-after.png), [portrait buttons before](sprint-shots/c1123-390x844-before.png) / [after](sprint-shots/c1123-390x844-after.png) and [landscape gesture before](sprint-shots/c1123-844x390-before.png) / [after](sprint-shots/c1123-844x390-after.png). Three bridge pieces safe and unchanged Retry placement in all pairs; one fewer text line in landscape.
- Regression: 7/7 targeted (Stats in Play, Sea Hazards, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Stats in Play checks gate and whirlpool advice in both control modes. Latest exact native 107/107 at 11:07:50 SGT (cycle 1119).


### Cycle 1124 (Dec 19) - show the serpent dodge on Silver Dunes retry (50133713)
- What: after a fatal sand serpent hit, the Silver Dunes checkpoint card asks button players to switch lanes and gesture players to swipe sideways. Advice for a crater hit stays the same. No change to hazards, collision, or checkpoint state.
- Verdict: improved. The card names the serpent and gives the correct dodge up front instead of opening with a jump. Inspected [compact Light Mode before](sprint-shots/c1124-320x568-before.png) / [after](sprint-shots/c1124-320x568-after.png), [portrait buttons before](sprint-shots/c1124-390x844-before.png) / [after](sprint-shots/c1124-390x844-after.png) and [landscape gestures before](sprint-shots/c1124-844x390-before.png) / [after](sprint-shots/c1124-844x390-after.png). One bridge piece remains safe, Retry Checkpoint and Stats stay in place, and the landscape subtitle fits on one line instead of two.
- Regression: exact native 107/107 at 11:58:22 SGT (20/20, 26/26, 31/31, 30/30; batch inventory matched all test scripts). Stats in Play checks the serpent card for buttons and gestures.


### Cycle 1125 (Dec 19) - teach the crater jump on Silver Dunes retry (6236f1cb)
- What: after a fatal crater hit, the retry card tells button players to jump and gesture players to swipe up. The serpent dodge is still a lane change. No change to hazards or checkpoint state.
- Verdict: improved. The card matches the hazard players saw and drops unrelated lane-switch advice. Inspected [compact Light Mode before](sprint-shots/c1125-320x568-before.png) / [after](sprint-shots/c1125-320x568-after.png), [portrait buttons before](sprint-shots/c1125-390x844-before.png) / [after](sprint-shots/c1125-390x844-after.png) and [landscape gestures before](sprint-shots/c1125-844x390-before.png) / [after](sprint-shots/c1125-844x390-after.png). One bridge piece remains safe, Retry Checkpoint and Stats stay visible in place, and the landscape subtitle fits on one line instead of two.
- Regression: 7/7 targeted (Stats in Play, Sea Hazards, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Stats in Play now checks distinct crater and serpent cards for both control modes. Latest native exact 107/107 at 11:58:22 SGT (cycle 1124).


### Cycle 1126 (Dec 19) - teach the bee swarm dodge on the opening Story retry (905cf4f1)
- What: when the bee swarm ends the opening Story run, the retry card says to switch lanes with buttons or swipe sideways with gestures. Hay bale advice is unchanged. No change to hazards or checkpoint state.
- Verdict: improved. Players see the bee swarm named without an unrelated jump instruction and get the action for their selected controls. Inspected [compact Light Mode before](sprint-shots/c1126-320x568-before.png) / [after](sprint-shots/c1126-320x568-after.png), [portrait buttons before](sprint-shots/c1126-390x844-before.png) / [after](sprint-shots/c1126-390x844-after.png) and [landscape gestures before](sprint-shots/c1126-844x390-before.png) / [after](sprint-shots/c1126-844x390-after.png). No-pieces message is intact; Retry Checkpoint and Stats stay visible in place; landscape loses one line of wrapping.
- Regression: 7/7 targeted (Stats in Play, Sea Hazards, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Stats in Play checks both control settings for the focused bee advice. Latest exact native 107/107 at 11:58:22 SGT (cycle 1124).


### Cycle 1127 (Dec 19) - teach the hay bale jump on the opening Story retry (bfc922e4)
- What: when a hay bale ends the opening Story run, the card now gives jump timing for buttons or the upward jump swipe for gestures. The bee swarm dodge stays separate. No change to hazards or checkpoint state.
- Verdict: improved. The card names the bale and leaves out unrelated lane advice. Inspected [compact Light Mode before](sprint-shots/c1127-320x568-before.png) / [after](sprint-shots/c1127-320x568-after.png), [portrait buttons before](sprint-shots/c1127-390x844-before.png) / [after](sprint-shots/c1127-390x844-after.png) and [landscape gestures before](sprint-shots/c1127-844x390-before.png) / [after](sprint-shots/c1127-844x390-after.png). The no-pieces message and menu placement are unchanged; landscape uses one line instead of two.
- Regression: 7/7 targeted (Stats in Play, Sea Hazards, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Stats in Play checks both opening hazards in both control layouts. Latest exact native 107/107 at 11:58:22 SGT (cycle 1124).


### Cycle 1128 (Dec 19) - teach the ice patch jump on Cinnamon Grove retry (1bc36261)
- What: when the ice patch ends a Cinnamon Grove run, the retry card now names the ice and says to jump or swipe up depending on the selected controls. The branch duck is still taught separately. No change to hazards or checkpoint state.
- Verdict: improved. Players no longer see an instruction to slide first when jumping was needed. Inspected [compact Light Mode before](sprint-shots/c1128-320x568-before.png) / [after](sprint-shots/c1128-320x568-after.png), [portrait buttons before](sprint-shots/c1128-390x844-before.png) / [after](sprint-shots/c1128-390x844-after.png) and [landscape gestures before](sprint-shots/c1128-844x390-before.png) / [after](sprint-shots/c1128-844x390-after.png). Two bridge pieces remain safe, menu placement and line count are unchanged in all three sizes.
- Regression: 7/7 targeted (Stats in Play, Sea Hazards, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Stats in Play checks that ice and branch advice are distinct in both control layouts. Latest exact native 107/107 at 11:58:22 SGT (cycle 1124).

### Cycle 1129 (Dec 19) - teach the all-lane gap on Shadow Comet retry (2fdaae0e)
- What: the retry card now says the bridge gap spans all lanes and gives the jump input for buttons or gestures. No change to collision, Chase mode or checkpoint state.
- Verdict: improved. No suggestion that changing lanes alone could avoid the bridge gap. Inspected [compact Light Mode before](sprint-shots/c1129-320x568-before.png) / [after](sprint-shots/c1129-320x568-after.png), [portrait buttons before](sprint-shots/c1129-390x844-before.png) / [after](sprint-shots/c1129-390x844-after.png), and [landscape gestures before](sprint-shots/c1129-844x390-before.png) / [after](sprint-shots/c1129-844x390-after.png). Line count, checkpoint actions and four safe pieces are unchanged.
- Regression: exact native suite 107/107 at 12:48:37 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play checks both control schemes and retained checkpoint pieces; Comet Bridge verifies collision in every lane.

### Cycle 1130 (Dec 19) - teach the jump swipe on the Story eclipse-ring retry (4f6cdd08)
- What: the final Story checkpoint card now says to swipe up as the eclipse ring nears when gestures are selected. Button players still see the jump reminder; the all-lane warning, hazard and checkpoint mechanics are unchanged.
- Verdict: improved. Gesture players get the input and when to use it. Inspected [compact Light Mode before](sprint-shots/c1130-320x568-before.png) / [after](sprint-shots/c1130-320x568-after.png), [portrait buttons before](sprint-shots/c1130-390x844-before.png) / [after](sprint-shots/c1130-390x844-after.png), and [landscape gestures before](sprint-shots/c1130-844x390-before.png) / [after](sprint-shots/c1130-844x390-after.png). Card height, five safe pieces and all menu actions stayed in place.
- Regression: 7/7 targeted (Eclipse Rings, Stats in Play, Story Voice, How to Play, Portrait Framing, Pearl Key and Cue Pass). Eclipse Rings runs the actual collision for both control layouts and checks retry and retained pieces. Latest exact native 107/107 at 12:48:37 SGT (cycle 1129).

### Cycle 1131 (Dec 19) - teach both gesture dodges on the Story bolt retry (e19255e7)
- What: when the Guardian bolt ends the final Story run, the retry card now says to swipe sideways at lock-on or swipe up as the bolt nears. Button instructions, bolt timings and checkpoint state are unchanged.
- Verdict: improved. The card gives the two inputs and tells them apart by timing. Inspected [compact Light Mode before](sprint-shots/c1131-320x568-before.png) / [after](sprint-shots/c1131-320x568-after.png), [portrait buttons before](sprint-shots/c1131-390x844-before.png) / [after](sprint-shots/c1131-390x844-after.png), and [landscape gestures before](sprint-shots/c1131-844x390-before.png) / [after](sprint-shots/c1131-844x390-after.png). The settled card retains its line count, five safe pieces and all menu actions.
- Regression: 7/7 targeted (Guardian Inflight HUD, Eclipse Rings, Stats in Play, Story Voice, How to Play, Portrait Framing and Cue Pass). Guardian Inflight HUD runs the actual bolt collision in both layouts and verifies retry and retained pieces. Latest exact native 107/107 at 12:48:37 SGT (cycle 1129).

### Cycle 1132 (Dec 19) - name the upward swipe on the Mission eclipse-ring result (0b971af3)
- What: if the Guardian's ring ends a Mission, the result card now says to swipe up as it nears for gesture controls. The all-lane warning, button hint, hits left and saved outcome stay unchanged.
- Verdict: improved. Mission gesture players get the exact input and timing on the failure card. Inspected [compact Light Mode before](sprint-shots/c1132-320x568-before.png) / [after](sprint-shots/c1132-320x568-after.png), [portrait buttons before](sprint-shots/c1132-390x844-before.png) / [after](sprint-shots/c1132-390x844-after.png), and [landscape gestures before](sprint-shots/c1132-844x390-before.png) / [after](sprint-shots/c1132-844x390-after.png). Scores, card height, Retry Mission and bottom Stats action remain readable and in place.
- Regression: 7/7 targeted (Eclipse Rings, Stats in Play, Guardian Inflight HUD, Story Voice, How to Play, Portrait Framing and Cue Pass). Eclipse Rings checks the actual fatal ring collision with gestures, retry and saved reason; Stats in Play covers the button wording. Latest exact native 107/107 at 12:48:37 SGT (cycle 1129).

### Cycle 1133 (Dec 19) - name the sideways swipe on the Mission bolt result (16f30ca7)
- What: if the Guardian's bolt ends a Mission, the result now tells gesture players to swipe sideways at lock-on. Button instructions, hits left and saved reason stay unchanged.
- Verdict: improved. The card tells players which swipe dodges the bolt, without burying it below the run stats. Inspected [compact Light Mode before](sprint-shots/c1133-320x568-before.png) / [after](sprint-shots/c1133-320x568-after.png), [portrait buttons before](sprint-shots/c1133-390x844-before.png) / [after](sprint-shots/c1133-390x844-after.png), and [landscape gestures before](sprint-shots/c1133-844x390-before.png) / [after](sprint-shots/c1133-844x390-after.png). Fatal-hit fixture: the hint stays one line and the score, retry and Stats controls are unchanged.
- Regression: 7/7 targeted (Shadow Bolt, Eclipse Rings, Stats in Play, Guardian Inflight HUD, Story Voice, How to Play and Portrait Framing). Stats in Play confirms both layouts, singular Guardian hit count and the saved reason. Latest exact native 107/107 at 12:48:37 SGT (cycle 1129).

### Cycle 1134 (Dec 19) - name the downward swipe on the Mission arch result (0deca4b4)
- What: when a frost crossing arch ends a Mission, gesture players now see "Swipe down under the arch." The button slide hint, time left, score, saved outcome and retry are unchanged.
- Verdict: improved. Gesture players get the exact input. Inspected settled result fixtures: [compact Light Mode before](sprint-shots/c1134-320x568-before.png) / [after](sprint-shots/c1134-320x568-after.png), [portrait buttons before](sprint-shots/c1134-390x844-before.png) / [after](sprint-shots/c1134-390x844-after.png), and [landscape gestures before](sprint-shots/c1134-844x390-before.png) / [after](sprint-shots/c1134-844x390-after.png). The hint stays on one line, and the result menu stays in place.
- Regression: exact native 107/107 at 13:40:53 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play checks both control layouts, the remaining timer and the saved crossing outcome.

### Cycle 1135 (Dec 19) - name the upward swipe for low blocks on the frost crossing result (79a4f921)
- What: a fatal low-block hit during the Mission frost crossing now tells gesture players to swipe up over the block. Button players still see the jump reminder; time left and saved crossing outcome are unchanged.
- Verdict: improved. The result names the swipe directly and stays on one line. Inspected settled fixtures: [compact Light Mode before](sprint-shots/c1135-320x568-before.png) / [after](sprint-shots/c1135-320x568-after.png), [portrait buttons before](sprint-shots/c1135-390x844-before.png) / [after](sprint-shots/c1135-390x844-after.png), and [landscape gestures before](sprint-shots/c1135-844x390-before.png) / [after](sprint-shots/c1135-844x390-after.png). The score and menu remain in place.
- Regression: 7/7 targeted (Stats in Play, Crossing Visual, Campaign, Story Voice, How to Play, Portrait Framing and Cue Pass). Stats in Play checks both input schemes, retained timer, retry and saved crossing outcome. Latest exact native 107/107 at 13:40:53 SGT (cycle 1134).

### Cycle 1136 (Dec 19) - teach the jump swipe on the Mission mochi result (1e5e2dd4)
- What: the Mission gathering result adds "Swipe up to jump." for gesture controls after the mochi count. Button players still see "Jump low blocks." The count and saved outcome are unchanged.
- Verdict: improved. The retry advice matches the selected controls. Reworked the two-line draft into one line to keep the landscape menu in place. Inspected settled fixtures: [compact Light Mode before](sprint-shots/c1136-320x568-before.png) / [after](sprint-shots/c1136-320x568-after.png), [portrait buttons before](sprint-shots/c1136-390x844-before.png) / [after](sprint-shots/c1136-390x844-after.png), and [landscape gestures before](sprint-shots/c1136-844x390-before.png) / [after](sprint-shots/c1136-844x390-after.png). Score, retry and Stats remain visible and in place.
- Regression: 7/7 targeted (Stats in Play, Crossing Visual, Campaign, Story Voice, How to Play, Portrait Framing and Cue Pass). Stats in Play checks both controls, the one-mochi-short and six-mochi-found cases, retry and saved gathering outcome. Latest exact native 107/107 at 13:40:53 SGT (cycle 1134).

### Cycle 1137 (Dec 19) - name the low-block swipe on the Mission Guardian result (32b61c0d)
- What: if a low block ends the Mission Guardian phase, the result tells gesture players to swipe up over the block. The button reminder, Guardian hits left and saved phase outcome stay intact.
- Verdict: improved. Gesture players get the exact input on a single line alongside the hit count. Inspected settled fixtures: [compact Light Mode before](sprint-shots/c1137-320x568-before.png) / [after](sprint-shots/c1137-320x568-after.png), [portrait buttons before](sprint-shots/c1137-390x844-before.png) / [after](sprint-shots/c1137-390x844-after.png), and [landscape gestures before](sprint-shots/c1137-844x390-before.png) / [after](sprint-shots/c1137-844x390-after.png). Score, retry and Stats stay readable and in place.
- Regression: 7/7 targeted (Stats in Play, Guardian Inflight HUD, Eclipse Rings, Campaign, Story Voice, How to Play and Portrait Framing). Stats in Play checks both input schemes, singular hit count, retry and saved Guardian phase. Latest exact native 107/107 at 13:40:53 SGT (cycle 1134).

### Cycle 1138 (Dec 19) - teach the upward swipe on the Chase low-block result (525a0909)
- What: when a low block takes the final heart in Chase, the result tells gesture players to swipe up as the obstacle nears. The button advice and separate caught-by-shadow result are unchanged.
- Verdict: improved. The result now gives the gesture and preserves the timing cue. Inspected settled fixtures: [compact Light Mode before](sprint-shots/c1138-320x568-before.png) / [after](sprint-shots/c1138-320x568-after.png), [portrait buttons before](sprint-shots/c1138-390x844-before.png) / [after](sprint-shots/c1138-390x844-after.png), and [landscape gestures before](sprint-shots/c1138-844x390-before.png) / [after](sprint-shots/c1138-844x390-after.png). The card height, score, Retry Chase and Stats are unchanged.
- Regression: 7/7 targeted (Stats in Play, Control Options, Campaign, Story Voice, How to Play, Portrait Framing and Cue Pass). Stats in Play confirms both inputs, unchanged saved reason and retry, and the separate caught-by-shadow result. Latest exact native 107/107 at 13:40:53 SGT (cycle 1134).

### Cycle 1139 (Dec 19) - teach the downward swipe on the Chase arch result (211c0e11)
- What: when an overhead arch takes the final Chase heart, the result tells gesture players to swipe down to slide. Button advice, the nonfatal heart-loss hint and the separate caught-by-shadow result are unchanged.
- Verdict: improved. Gesture players get the exact input, with no extra line or menu shift. Inspected settled fatal-hit fixtures: [compact Light Mode before](sprint-shots/c1139-320x568-before.png) / [after](sprint-shots/c1139-320x568-after.png), [portrait buttons before](sprint-shots/c1139-390x844-before.png) / [after](sprint-shots/c1139-390x844-after.png), and [landscape gestures before](sprint-shots/c1139-844x390-before.png) / [after](sprint-shots/c1139-844x390-after.png). Score, Retry Chase and Stats are unchanged. These fixtures check the result, not actual collision gameplay.
- Regression: exact native 107/107 at 14:29:35 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play covers low-block and arch advice for both control layouts and checks the saved Chase outcome.

### Cycle 1140 (Dec 19) - name the sideways swipe on the Chase tall-block result (23070e62)
- What: if a tall block takes the final Chase heart, the result now names the sideways swipe for gesture players and keeps the warning not to jump. Button advice, score and saved Chase outcome are unchanged.
- Verdict: improved. Inspected settled fatal-hit fixtures: [compact Light Mode before](sprint-shots/c1140-320x568-before.png) / [after](sprint-shots/c1140-320x568-after.png), [portrait buttons before](sprint-shots/c1140-390x844-before.png) / [after](sprint-shots/c1140-390x844-after.png), and [landscape gestures before](sprint-shots/c1140-844x390-before.png) / [after](sprint-shots/c1140-844x390-after.png). The advice stays on one line, and Retry Chase and Stats stay in place. The fixtures check the result card, not a gameplay collision.
- Regression: 7/7 targeted (Stats in Play, Campaign, Control Options, Cue Pass, How to Play, Story Voice and Portrait Framing). Stats in Play verifies both control schemes, the saved outcome and a separate caught-by-shadow result. Latest exact native 107/107 at 14:29:35 SGT (cycle 1139).

### Cycle 1141 (Dec 19) - teach the gap jump on the Chase bridge result (3e3df918)
- What: if the collapsing bridge takes the final Chase heart, the result now tells gesture players that the gap spans all lanes and to swipe up over it. Button advice and the saved Chase outcome are unchanged.
- Verdict: improved. The result explains both why switching lanes did not help and what input clears the gap. Inspected settled renders from an injected bridge resolved through the normal collision path: [compact Light Mode before](sprint-shots/c1141-320x568-before.png) / [after](sprint-shots/c1141-320x568-after.png), [portrait buttons before](sprint-shots/c1141-390x844-before.png) / [after](sprint-shots/c1141-390x844-after.png), and [landscape gestures before](sprint-shots/c1141-844x390-before.png) / [after](sprint-shots/c1141-844x390-after.png). The new advice stays on one line; score, retry and Stats stay in place.
- Regression: 7/7 targeted (Comet Bridge, Comet Fairness, Control Options, How to Play, Stats in Play, Story Voice and Portrait Framing). Stats in Play checks actual grounded side-lane bridge contact with one heart left under both input schemes, plus unchanged retry and saved outcome. Comet Fairness checks all three lanes and a successful jump. Latest exact native 107/107 at 14:29:35 SGT (cycle 1139).

### Cycle 1142 (Dec 19) - name the slide gesture on Daily and classic arch results (52a48fb0)
- What: when an arch ends a Daily, Chill, Classic or Rush run, the result tells gesture players to swipe down to slide. Button players keep the existing reminder. Scores, Daily goal progress and retry behavior are unchanged.
- Verdict: improved. Inspected renders from an injected arch resolved by the normal collision path: [compact Daily Light Mode before](sprint-shots/c1142-320x568-before.png) / [after](sprint-shots/c1142-320x568-after.png), [portrait Classic buttons before](sprint-shots/c1142-390x844-before.png) / [after](sprint-shots/c1142-390x844-after.png), and [landscape Daily gestures before](sprint-shots/c1142-844x390-before.png) / [after](sprint-shots/c1142-844x390-after.png). The advice stays on one line, with no score or menu shift.
- Regression: 7/7 targeted (Stats in Play, Daily Ritual, Campaign, Control Options, How to Play, Story Voice and Portrait Framing). Stats in Play checks both input schemes and preserved retry in all four modes. Latest exact native 107/107 at 14:29:35 SGT (cycle 1139).

### Cycle 1143 (Dec 19) - teach the jump gesture on Daily and classic low-block results (b0234f79)
- What: when a low block ends a Daily, Chill, Classic or Rush run, the result tells gesture players to swipe up as it nears. The existing button advice and timing cue are retained.
- Verdict: improved. Inspected settled renders produced by normal collision with an injected low block: [compact Daily Light Mode before](sprint-shots/c1143-320x568-before.png) / [after](sprint-shots/c1143-320x568-after.png), [portrait Classic buttons before](sprint-shots/c1143-390x844-before.png) / [after](sprint-shots/c1143-390x844-after.png), and [landscape Classic gestures before](sprint-shots/c1143-844x390-before.png) / [after](sprint-shots/c1143-844x390-after.png). Scores, the Daily goal note, Retry and Stats stay in place.
- Regression: 7/7 targeted (Stats in Play, Daily Ritual, Campaign, Control Options, How to Play, Story Voice and Portrait Framing). Stats in Play checks both input schemes and the preserved retry for arch and low-block results in all four modes. Latest exact native 107/107 at 14:29:35 SGT (cycle 1139).

### Cycle 1144 (Dec 19) - name the sideways swipe on Daily and classic tall-block results (bd172114)
- What: when a tall block ends a Daily, Chill, Classic or Rush run, the result tells gesture players to swipe sideways and keeps the warning not to jump. Button advice is unchanged.
- Verdict: improved. Inspected settled renders from an injected tall block resolved through normal collision: [compact Daily Light Mode before](sprint-shots/c1144-320x568-before.png) / [after](sprint-shots/c1144-320x568-after.png), [portrait Rush buttons before](sprint-shots/c1144-390x844-before.png) / [after](sprint-shots/c1144-390x844-after.png), and [landscape Rush gestures before](sprint-shots/c1144-844x390-before.png) / [after](sprint-shots/c1144-844x390-after.png). The advice stays on one line, with no shift in scores, Daily goal progress, Retry or Stats.
- Regression: exact native 107/107 at 15:19:52 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play checks both controls and preserved retry across all four modes.

### Cycle 1145 (Dec 19) - name the jump on a Shadow Comet low-block retry (41b512ce)
- What: when a low block takes the last heart in Shadow Comet, the Story checkpoint card now identifies the low block and gives the jump or the upward swipe, depending on the control setting. Generic advice still applies when there is no hazard-specific advice.
- Verdict: improved. Inspected settled before/after renders using the normal collision path with an injected low block: [compact Light Mode gestures before](sprint-shots/c1145-320x568-before.png) / [after](sprint-shots/c1145-320x568-after.png), [portrait buttons before](sprint-shots/c1145-390x844-before.png) / [after](sprint-shots/c1145-390x844-after.png), and [landscape gestures before](sprint-shots/c1145-844x390-before.png) / [after](sprint-shots/c1145-844x390-after.png). The message is one line shorter in each view. The saved bridge-piece count and menu controls stay visible and in place.
- Regression: 7/7 targeted (Stats in Play, Campaign, Story Voice, Comet Bridge, How to Play, Control Options and Portrait Framing). Stats in Play verifies an actual grounded low-block collision in both controls, the four saved bridge pieces and the checkpoint retry. Latest exact native 107/107 at 15:19:52 SGT (cycle 1144).

### Cycle 1146 (Dec 19) - name the slide on a Shadow Comet arch retry (7fee185f)
- What: if an overhead arch takes the last heart in Shadow Comet, the checkpoint card now names the arch and tells gesture players to swipe down to slide. Button players get the direct slide reminder.
- Verdict: improved. Inspected settled renders of an injected arch resolved through normal collision: [compact Light Mode gestures before](sprint-shots/c1146-320x568-before.png) / [after](sprint-shots/c1146-320x568-after.png), [portrait buttons before](sprint-shots/c1146-390x844-before.png) / [after](sprint-shots/c1146-390x844-after.png), and [landscape gestures before](sprint-shots/c1146-844x390-before.png) / [after](sprint-shots/c1146-844x390-after.png). The message is one line shorter across all three views. The saved bridge-piece count, checkpoint retry and menu controls remain in place.
- Regression: 7/7 targeted (Stats in Play, Campaign, Story Voice, Comet Bridge, How to Play, Control Options and Portrait Framing). Stats in Play confirms normal arch collision, both input-specific messages and the unchanged checkpoint and pieces. Latest exact native 107/107 at 15:19:52 SGT (cycle 1144).

### Cycle 1147 (Dec 19) - name the lane dodge on a Shadow Comet tall-block retry (29548dda)
- What: if a tall block takes the last heart in Shadow Comet, the checkpoint card names the block, says how to dodge with the current controls and warns against jumping it.
- Verdict: improved. Inspected settled renders of normal collision with an injected tall block: [compact Light Mode gestures before](sprint-shots/c1147-320x568-before.png) / [after](sprint-shots/c1147-320x568-after.png), [portrait buttons before](sprint-shots/c1147-390x844-before.png) / [after](sprint-shots/c1147-390x844-after.png), and [landscape gestures before](sprint-shots/c1147-844x390-before.png) / [after](sprint-shots/c1147-844x390-after.png). The card is one line shorter in each view, with the bridge-piece count and all buttons still visible in place.
- Regression: 7/7 targeted (Stats in Play, Campaign, Story Voice, Comet Bridge, How to Play, Control Options and Portrait Framing). Stats in Play verifies a tall-block collision in both control settings, the saved pieces and the checkpoint retry. Latest exact native 107/107 at 15:19:52 SGT (cycle 1144).

### Cycle 1148 (Dec 19) - clarify the Story shadow catch checkpoint (e28dcb3b)
- What: if the shadow catches up in Shadow Comet, the result says to collect treats and shows how many bridge pieces are safe. Previously it said to gather light and did not show retained progress on this path. Hearts, catch timing and retry behavior are unchanged.
- Verdict: improved. Inspected settled renders through the normal catch path with the gap set to the catch threshold: [compact Light Mode before](sprint-shots/c1148-320x568-before.png) / [after](sprint-shots/c1148-320x568-after.png), [portrait before](sprint-shots/c1148-390x844-before.png) / [after](sprint-shots/c1148-390x844-after.png), and [landscape before](sprint-shots/c1148-844x390-before.png) / [after](sprint-shots/c1148-844x390-after.png). The text fits before the same retry button; the shadow overlay and menu placement are unchanged.
- Regression: 6/6 targeted (Stats in Play, Campaign, Story Voice, Shadow Creep, Comet Bridge and Portrait Framing). Stats in Play verifies the catch with two hearts, the four saved pieces and the retry resetting the gap on the same checkpoint. Latest exact native 107/107 at 15:19:52 SGT (cycle 1144).

### Cycle 1149 (Dec 19) - show the hearts left on a Chase shadow catch (36a7700b)
- What: the Chase scorecard now says how many hearts were left when the shadow caught the runner. That makes the end distinct from running out of hearts while keeping the advice that treats push the shadow back. The saved outcome is unchanged.
- Verdict: improved. Inspected settled renders through the normal catch path with the gap set to the catch threshold: [compact Light Mode at one heart before](sprint-shots/c1149-320x568-before.png) / [after](sprint-shots/c1149-320x568-after.png), [portrait at two hearts before](sprint-shots/c1149-390x844-before.png) / [after](sprint-shots/c1149-390x844-after.png), and [landscape at two hearts before](sprint-shots/c1149-844x390-before.png) / [after](sprint-shots/c1149-844x390-after.png). The new line wraps cleanly in portrait and leaves Retry Chase and Stats in place.
- Regression: exact native 107/107 at 16:11:39 SGT (20/20, 26/26, 31/31, 30/30). Stats in Play exercises both singular and plural through the normal catch path, checks the retry label and saved outcome, and verifies that hearts do not change on catch.

### Cycle 1150 (Dec 19) - name the slide controls at the start of Chase (19dcc700)
- What: the Chase opening hint now names the input for arches: the SLIDE button or Down key, or a downward swipe or Down key when movement buttons are hidden. It still tells players to grab treats to push the shadow back.
- Verdict: improved. Inspected live run-start renders: [compact Light Mode gestures before](sprint-shots/c1150-320x568-before.png) / [after](sprint-shots/c1150-320x568-after.png), [portrait buttons before](sprint-shots/c1150-390x844-before.png) / [after](sprint-shots/c1150-390x844-after.png), and [landscape gestures before](sprint-shots/c1150-844x390-before.png) / [after](sprint-shots/c1150-844x390-after.png). The tip stays on the original lines, without moving or covering the gold goal, Shadow counter, Pause button or touch controls.
- Regression: 7/7 targeted (Stats in Play, Control Options, How to Play, Campaign, Story Voice, Portrait Framing and Shadow Creep). Stats in Play exercises both layouts through actual run start. Latest exact native 107/107 at 16:11:39 SGT (cycle 1149).

### Cycle 1151 (Dec 19) - name the lane-change input in the classic-mode opening hint (d64d176d)
- What: the Chill, Classic and Rush opening hints tell players how to get around tall blocks, using LEFT/RIGHT with buttons or a sideways swipe with buttons off. The jump and magnet tips remain.
- Verdict: improved. Inspected actual run start at [Chill, compact Light Mode and large text before](sprint-shots/c1151-320x568-before.png) / [after](sprint-shots/c1151-320x568-after.png), [Classic with buttons before](sprint-shots/c1151-390x844-before.png) / [after](sprint-shots/c1151-390x844-after.png), and [Rush, landscape gestures before](sprint-shots/c1151-844x390-before.png) / [after](sprint-shots/c1151-844x390-after.png). The shorter instruction fits the original line, and the gold goal, HUD and controls are clear in all three.
- Regression: 7/7 targeted, including both layouts across the three modes through actual run start. Latest exact native 107/107 at 16:11:39 SGT (cycle 1149).

### Cycle 1152 (Dec 19) - give Daily runners the exact tall-block input (04dd74f1)
- What: the Daily introduction now names LEFT/RIGHT when buttons are on and a sideways swipe when they are off. The low-block jump reminder, route-reset time, 300m goal, clear, and streak copy remain as before.
- Verdict: improved. Inspected live run-start renders: [fresh Daily, compact large-text Light Mode before](sprint-shots/c1152-320x568-before.png) / [after](sprint-shots/c1152-320x568-after.png), [same-day replay, portrait buttons before](sprint-shots/c1152-390x844-before.png) / [after](sprint-shots/c1152-390x844-after.png), and [streak defense, landscape gestures before](sprint-shots/c1152-844x390-before.png) / [after](sprint-shots/c1152-844x390-after.png). The control hint fits the existing line, with no HUD or button obstruction.
- Regression: 7/7 targeted, including three Daily starting states and both layouts through actual run start. Latest exact native 107/107 at 16:11:39 SGT (cycle 1149).

### Cycle 1153 (Dec 19) - teach the bee-dodge input in the first Story chapter (cd2ee593)
- What: Neon Meadow now tells a new Story runner to use LEFT/RIGHT or a sideways swipe to dodge the bees according to their control layout. The dew-drop goal and hay-bale jump advice remain in the original first line.
- Verdict: improved. Inspected actual chapter-start captures: [compact large-text Light Mode before](sprint-shots/c1153-320x568-before.png) / [after](sprint-shots/c1153-320x568-after.png), [portrait buttons before](sprint-shots/c1153-390x844-before.png) / [after](sprint-shots/c1153-390x844-after.png), and [landscape gestures before](sprint-shots/c1153-844x390-before.png) / [after](sprint-shots/c1153-844x390-after.png). The new instruction fits one line without moving the story quote, dew meter, Pause or movement controls.
- Regression: 7/7 targeted; Story Voice exercises both layouts at chapter start and still checks the remaining chapter intros. Latest exact native 107/107 at 16:11:39 SGT (cycle 1149).

### Cycle 1154 (Dec 19) - teach the tall-block dodge input in Silver Dunes (69b39f03)
- What: the second Story chapter tells players to use LEFT/RIGHT or a sideways swipe around tall blocks, depending on their control layout. The crater-hop instruction stays above it.
- Verdict: improved. Inspected actual chapter starts: [compact large-text Light Mode before](sprint-shots/c1154-320x568-before.png) / [after](sprint-shots/c1154-320x568-after.png), [portrait buttons before](sprint-shots/c1154-390x844-before.png) / [after](sprint-shots/c1154-390x844-after.png), and [landscape gestures before](sprint-shots/c1154-844x390-before.png) / [after](sprint-shots/c1154-844x390-after.png). The new instruction fits alongside the Lantern meter and chapter quote without moving controls or covering more of the track.
- Regression: exact 107/107 at 17:04:27 SGT (20/20, 26/26, 31/31 and 30/30 in fresh logs). The first run found a stale comparison of the displayed banner to unformatted base text in Moon Names. Updated that assertion, kept the canonical name/order/layout checks, and added explicit coverage of both control cues in Story Voice. No unverified push.

### Cycle 1155 (Dec 19) - teach the branch-dodge input in Cinnamon Grove (3d360386)
- What: the Cinnamon Grove opening now names SLIDE or a downward swipe for ducking branches. It keeps the low-block jump reminder and firefly prompt as before.
- Verdict: improved. Inspected actual chapter starts in [compact large-text Light Mode before](sprint-shots/c1155-320x568-before.png) / [after](sprint-shots/c1155-320x568-after.png), [portrait buttons before](sprint-shots/c1155-390x844-before.png) / [after](sprint-shots/c1155-390x844-after.png), and [landscape gestures before](sprint-shots/c1155-844x390-before.png) / [after](sprint-shots/c1155-844x390-after.png). The instruction fits on its original line without obscuring the Blossom meter, status strip or controls.
- Regression: 7/7 targeted, including both layouts at chapter start, Moon Names, and portrait framing. Latest exact native 107/107 at 17:04:27 SGT (cycle 1154).

### Cycle 1156 (Dec 19) - distinguish wave jumps and lightning arch dodges in Storm Sea (adfb49fa)
- What: Storm Sea now gives waves and lightning arches separate instructions at chapter start, naming SLIDE or a downward swipe for the arches.
- Verdict: improved. Inspected actual chapter starts in [compact large-text Light Mode before](sprint-shots/c1156-320x568-before.png) / [after](sprint-shots/c1156-320x568-after.png), [portrait buttons before](sprint-shots/c1156-390x844-before.png) / [after](sprint-shots/c1156-390x844-after.png), and [landscape gestures before](sprint-shots/c1156-844x390-before.png) / [after](sprint-shots/c1156-844x390-after.png). Each hazard gets its own line within the original panel height and the Tide Pearl meter remains visible.
- Regression: 7/7 targeted, including both chapter layouts, Moon Names, Sea Visual, and portrait framing. Latest exact native 107/107 at 17:04:27 SGT (cycle 1154).

### Cycle 1157 (Dec 19) - teach both Guardian firing controls on the Palace retry card (e5e25b4a)
- What: the Palace checkpoint retry now names FIRE and the F key, still telling players to dodge bolts, jump rings, and wait for the shield to open. An initial start-banner approach was dropped because the first bolt warning displaced it too soon.
- Verdict: improved. Inspected real checkpoint loss in [compact large-text Light Mode before](sprint-shots/c1157-320x568-before.png) / [after](sprint-shots/c1157-320x568-after.png), [portrait buttons before](sprint-shots/c1157-390x844-before.png) / [after](sprint-shots/c1157-390x844-after.png), and [landscape gestures before](sprint-shots/c1157-844x390-before.png) / [after](sprint-shots/c1157-844x390-after.png). The tip fits in the same line count in all three. Bridge pieces and retry button stay visible.
- Regression: 7/7 targeted (including Stats in Play checkpoint assertion, Story Voice, Pearl Key, Guardian Aim and portrait framing); latest exact native 107/107 at 17:04:27 SGT (cycle 1154). No gameplay mechanics changed.

### Cycle 1158 (Dec 19) - name treats in the Shadow Comet opening cue (1ebe41b3)
- What: Shadow Comet now says treats push back the shadow and hits let it catch up. This uses the same pickup name as the close-shadow advice instead of telling players to grab unspecified light.
- Verdict: improved. Inspected actual chapter starts in [compact large-text Light Mode before](sprint-shots/c1158-320x568-before.png) / [after](sprint-shots/c1158-320x568-after.png), [portrait buttons before](sprint-shots/c1158-390x844-before.png) / [after](sprint-shots/c1158-390x844-after.png), and [landscape gestures before](sprint-shots/c1158-844x390-before.png) / [after](sprint-shots/c1158-844x390-after.png). Same two lines of advice and Eclipse Key goal visible in every frame.
- Regression: 7/7 targeted, including Story Voice, Campaign, Moon Names and portrait framing. Latest exact native 107/107 at 17:04:27 SGT (cycle 1154).
- Hourly exact native check after this cycle: 107/107 at 17:53:04 SGT on `4ba72dae`. Fresh logs; batch passes 20/20, 26/26, 31/31, 30/30, with exact inventory match to all root `test_*.gd` suites.

### Cycle 1159 (Dec 19) - name the lane buttons after a tall-block crash (ae17cfbb)
- What: when using buttons, tall-block loss cards name LEFT/RIGHT instead of only saying to switch lanes. Daily, Chill, Classic, Rush, Chase and Shadow Comet keep the warning not to jump. Gesture instructions are unchanged.
- Verdict: improved. Inspected actual simulated collisions and retry cards in [compact large-text Light Mode Daily before](sprint-shots/c1159-320x568-before.png) / [after](sprint-shots/c1159-320x568-after.png), [portrait Chase before](sprint-shots/c1159-390x844-before.png) / [after](sprint-shots/c1159-390x844-after.png), and [landscape Shadow Comet before](sprint-shots/c1159-844x390-before.png) / [after](sprint-shots/c1159-844x390-after.png). The instruction fits the same line count, with each retry button in the same position.
- Regression: 7/7 targeted, including both control layouts in Stats in Play. Latest exact native 107/107 at 17:53:04 SGT (cycle 1158). No gameplay mechanics changed.

### Cycle 1160 (Dec 19) - name SLIDE after an overhead-arch collision (e5ad1a0b)
- What: overhead-arch loss cards in Daily, Chill, Classic, Rush, Chase and Shadow Comet now name SLIDE and say to use it as the arch nears. The swipe-down advice is unchanged in gesture mode.
- Verdict: improved. Inspected [compact large-text Light Mode Classic before](sprint-shots/c1160-320x568-before.png) / [after](sprint-shots/c1160-320x568-after.png), [portrait Chase before](sprint-shots/c1160-390x844-before.png) / [after](sprint-shots/c1160-390x844-after.png), and [landscape Shadow Comet before](sprint-shots/c1160-844x390-before.png) / [after](sprint-shots/c1160-844x390-after.png). The engine processed an actual simulated arch collision for each card. The tip fits the same line and each retry action stays visible.
- Regression: 7/7 targeted with both layouts in Stats in Play. Latest exact native 107/107 at 17:53:04 SGT (cycle 1158). No gameplay mechanics changed.

### Cycle 1161 (Dec 19) - name JUMP and Space after a low-block collision (4cb3baed)
- What: low-block loss cards in Daily, Chill, Classic, Rush, Chase and Shadow Comet now name JUMP and the Space key. They keep the as-it-nears timing cue and the gesture-mode swipe-up advice.
- Verdict: improved. Inspected [compact large-text Light Mode Daily before](sprint-shots/c1161-320x568-before.png) / [after](sprint-shots/c1161-320x568-after.png), [portrait Chase before](sprint-shots/c1161-390x844-before.png) / [after](sprint-shots/c1161-390x844-after.png), and [landscape Shadow Comet before](sprint-shots/c1161-844x390-before.png) / [after](sprint-shots/c1161-844x390-after.png). A simulated collision triggered each card, with no additional line wrapping or movement of the retry action.
- Regression: 7/7 targeted, including both layouts in Stats in Play. Latest exact native 107/107 at 17:53:04 SGT (cycle 1158). No gameplay mechanics changed.

### Cycle 1162 (Dec 19) - name the jump controls after a fatal Palace ring hit (a6b8df37)
- What: the Palace checkpoint retry card now names JUMP and Space for the all-lane Eclipse ring. The timing cue and swipe-up instruction are unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1162-320x568-before.png) / [after](sprint-shots/c1162-320x568-after.png), [portrait before](sprint-shots/c1162-390x844-before.png) / [after](sprint-shots/c1162-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1162-844x390-before.png) / [after](sprint-shots/c1162-844x390-after.png). The live ring collision triggered the retry card in all captures; all five pieces remained safe, the card stayed at five lines, and the retry button did not move.
- Regression: fresh exact native 107/107 at 18:41:59 SGT (20/20, 26/26, 31/31, 30/30; exact inventory matched), including fatal ring retries in both control layouts. No gameplay mechanics changed.

### Cycle 1163 (Dec 19) - name the dodge controls after a fatal Palace bolt hit (398efd20)
- What: Palace checkpoint retries after a bolt hit now name LEFT/RIGHT at lock-on and JUMP as the bolt nears. Gesture instructions and dodge timing are unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1163-320x568-before.png) / [after](sprint-shots/c1163-320x568-after.png), [portrait before](sprint-shots/c1163-390x844-before.png) / [after](sprint-shots/c1163-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1163-844x390-before.png) / [after](sprint-shots/c1163-844x390-after.png). Each capture used a simulated live bolt collision. All five pieces stayed safe and the five-line layout and retry action position did not change.
- Regression: 7/7 targeted, including fatal bolt retries with both control layouts. Latest exact native 107/107 at 18:41:59 SGT (cycle 1162). No gameplay mechanics changed.

### Cycle 1164 (Dec 19) - name the slide controls after a Cinnamon Grove branch hit (e8cb0c74)
- What: the Cinnamon Grove checkpoint retry card after a branch hit now names SLIDE and the Down key. It retains the timing cue and swipe-down advice.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1164-320x568-before.png) / [after](sprint-shots/c1164-320x568-after.png), [portrait before](sprint-shots/c1164-390x844-before.png) / [after](sprint-shots/c1164-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1164-844x390-before.png) / [after](sprint-shots/c1164-844x390-after.png). A simulated engine collision triggered each card; both saved bridge pieces, the line count and retry action position were unchanged.
- Regression: 7/7 targeted, including both branch-hit control layouts. Latest exact native 107/107 at 18:41:59 SGT (cycle 1162). No gameplay mechanics changed.

### Cycle 1165 (Dec 19) - name the slide controls after a Storm Sea gate hit (fe0b4491)
- What: the Storm Sea checkpoint retry after a lightning gate hit now names SLIDE and the Down key. Swipe mode still tells players to swipe down under the gate.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1165-320x568-before.png) / [after](sprint-shots/c1165-320x568-after.png), [portrait before](sprint-shots/c1165-390x844-before.png) / [after](sprint-shots/c1165-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1165-844x390-before.png) / [after](sprint-shots/c1165-844x390-after.png). Simulated lightning gate collisions triggered the retry, all three pieces stayed safe, and line count and retry placement were unchanged.
- Regression: 8/8 targeted after updating both copy assertions, including Storm Sea hazards. Latest exact native 107/107 at 18:41:59 SGT (cycle 1162). No gameplay mechanics changed.

### Cycle 1166 (Dec 19) - name the jump controls after a Storm Sea whirlpool hit (f6a36fd9)
- What: the Storm Sea checkpoint retry after a whirlpool hit now names JUMP and Space. Swipe mode retains its swipe-up instruction.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1166-320x568-before.png) / [after](sprint-shots/c1166-320x568-after.png), [portrait before](sprint-shots/c1166-390x844-before.png) / [after](sprint-shots/c1166-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1166-844x390-before.png) / [after](sprint-shots/c1166-844x390-after.png). The engine collision triggered each retry with all three pieces safe. Line count and retry placement stayed the same.
- Regression: fresh exact native 107/107 at 19:32:02 SGT (20/20, 26/26, 31/31, 30/30; exact inventory matched), including Stats in Play and Storm Sea Hazards. No gameplay mechanics changed.

### Cycle 1167 (Dec 19) - name the ice-patch jump controls on their own line (6a88e6fb)
- What: Cinnamon Grove retries after an ice-patch collision now show JUMP or Space together below the saved-pieces line. Swipe mode keeps its swipe-up instruction.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1167-320x568-before.png) / [after](sprint-shots/c1167-320x568-after.png), [portrait before](sprint-shots/c1167-390x844-before.png) / [after](sprint-shots/c1167-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1167-844x390-before.png) / [after](sprint-shots/c1167-844x390-after.png). Simulated collisions confirmed both bridge pieces stayed safe, the controls no longer break across lines, and total line count and retry placement stayed the same.
- Regression: 7/7 targeted, including both Cinnamon Grove retry control layouts. Latest exact native 107/107 at 19:32:02 SGT (cycle 1166). No gameplay mechanics changed.

### Cycle 1168 (Dec 19) - show the Meadow hay-bale jump controls on one line (be9c0c78)
- What: The Meadow hay-bale retry now names JUMP and Space on their own line in button mode. Swipe mode still says to swipe up.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1168-320x568-before.png) / [after](sprint-shots/c1168-320x568-after.png), [portrait before](sprint-shots/c1168-390x844-before.png) / [after](sprint-shots/c1168-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1168-844x390-before.png) / [after](sprint-shots/c1168-844x390-after.png). The simulated collision ends the run with no bridge pieces yet. In both portraits the cue fits on one line without adding a line or moving Retry Checkpoint; the landscape swipe card is unchanged.
- Regression: targeted 7/7, including both control layouts and the new line break. Latest exact 107/107 at 19:32:02 SGT (cycle 1166). No gameplay mechanics changed.

### Cycle 1169 (Dec 19) - name the Meadow bee-swarm dodge controls (2e317c16)
- What: Meadow bee-swarm retries now say LEFT/RIGHT to dodge on their own line in button mode. Swipe mode still says to swipe sideways.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1169-320x568-before.png) / [after](sprint-shots/c1169-320x568-after.png), [portrait before](sprint-shots/c1169-390x844-before.png) / [after](sprint-shots/c1169-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1169-844x390-before.png) / [after](sprint-shots/c1169-844x390-after.png). A simulated bee collision on the last heart leaves the correct zero-piece status; the portraits now keep the swarm and its controls together without adding lines or moving Retry Checkpoint. The swipe card is unchanged.
- Regression: targeted 7/7, including both Meadow retry layouts. Latest exact 107/107 at 19:32:02 SGT (cycle 1166). No gameplay mechanics changed.

### Cycle 1170 (Dec 19) - show the Silver Dunes crater jump controls on one line (b2531b06)
- What: Silver Dunes crater retries now say JUMP or Space on their own line in button mode. Swipe mode still says to swipe up.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1170-320x568-before.png) / [after](sprint-shots/c1170-320x568-after.png), [portrait before](sprint-shots/c1170-390x844-before.png) / [after](sprint-shots/c1170-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1170-844x390-before.png) / [after](sprint-shots/c1170-844x390-after.png). A simulated crater collision on the last heart leaves the bridge piece safe. Both portraits now show the full instruction without stranding the word "crater" or moving Retry Checkpoint; the swipe card is unchanged.
- Regression: targeted 7/7, including both Silver Dunes retry layouts. Latest exact 107/107 at 19:32:02 SGT (cycle 1166). No gameplay mechanics changed.

### Cycle 1171 (Dec 19) - give the Silver Dunes serpent dodge its own line (f9a0fceb)
- What: Silver Dunes serpent retries now say LEFT/RIGHT to dodge on their own line in button mode. Swipe mode still says to swipe sideways.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1171-320x568-before.png) / [after](sprint-shots/c1171-320x568-after.png), [portrait before](sprint-shots/c1171-390x844-before.png) / [after](sprint-shots/c1171-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1171-844x390-before.png) / [after](sprint-shots/c1171-844x390-after.png). A simulated serpent collision kept the collected bridge piece. The control cue fits on a single line on both portraits; the number of lines, Retry Checkpoint placement and swipe card did not change.
- Regression: exact native 107/107, fresh four batches (20/20, 26/26, 31/31, 30/30), suite list matched all discovered root tests, finished at 20:21:50 SGT. No gameplay mechanics changed.

### Cycle 1172 (Dec 19) - name the Shadow Comet bridge-gap jump controls (b04ef2cb)
- What: Shadow Comet story retries for the collapsed bridge now name JUMP and Space while keeping the warning that the gap spans all lanes. Swipe mode keeps its existing cue.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1172-320x568-before.png) / [after](sprint-shots/c1172-320x568-after.png), [portrait before](sprint-shots/c1172-390x844-before.png) / [after](sprint-shots/c1172-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1172-844x390-before.png) / [after](sprint-shots/c1172-844x390-after.png). The simulated gap collision kept all four collected pieces; both portraits now have the warning and control together on their own line without moving Retry Checkpoint or adding space. The landscape swipe card is unchanged.
- Regression: targeted 8/8 including the difficulty matrix and both checkpoint layouts. Latest exact 107/107 at 20:21:50 SGT (cycle 1171). No gameplay mechanics changed.

### Cycle 1173 (Dec 19) - tell Chase players how to clear the full-width bridge gap (a515689d)
- What: The Chase result after a fatal collapsed-bridge hit names JUMP and Space and explains that the gap covers every lane. Swipe mode keeps its swipe-up cue.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1173-320x568-before.png) / [after](sprint-shots/c1173-320x568-after.png), [portrait before](sprint-shots/c1173-390x844-before.png) / [after](sprint-shots/c1173-390x844-after.png), and [landscape swipe mode before](sprint-shots/c1173-844x390-before.png) / [after](sprint-shots/c1173-844x390-after.png). The simulated collision retains the out-of-hearts reason and score details. Both portraits fit the new cue on the same line without moving Retry Chase; the swipe card is unchanged.
- Regression: targeted 8/8 including off-center gap collision and shadow-catch behavior. Latest exact 107/107 at 20:21:50 SGT (cycle 1171). No gameplay mechanics changed.

### Cycle 1174 (Dec 19) - give the Shadow Comet swipe retry a gap timing cue (6125a94c)
- What: After a collapsed bridge hit, swipe players now see "All lanes: swipe up at the gap." on its own line. This keeps the gesture and its timing together and separates it from the saved-pieces count. The buttons cue is unchanged.
- Verdict: improved. Inspected [320px Light Mode swipe before](sprint-shots/c1174-320x568-before.png) / [after](sprint-shots/c1174-320x568-after.png), [portrait buttons before](sprint-shots/c1174-390x844-before.png) / [after](sprint-shots/c1174-390x844-after.png), and [landscape swipe before](sprint-shots/c1174-844x390-before.png) / [after](sprint-shots/c1174-844x390-after.png). All four saved pieces remained after the simulated collision. The new line uses the same height on the narrow screen and adds one line in landscape without moving or overlapping Retry Checkpoint.
- Regression: targeted 8/8, including the difficulty matrix and both checkpoint layouts. Latest exact 107/107 at 20:21:50 SGT (cycle 1171). No gameplay mechanics changed.

### Cycle 1175 (Dec 19) - explain what changes the Shadow Comet gap after a catch (db8e6d47)
- What: The Shadow Comet catch retry now gives the outcome and recovery advice separate lines. It explains both how treats push the shadow back and how hits bring it closer, while keeping the saved-pieces count.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1175-320x568-before.png) / [after](sprint-shots/c1175-320x568-after.png), [portrait before](sprint-shots/c1175-390x844-before.png) / [after](sprint-shots/c1175-390x844-after.png), and [landscape swipe before](sprint-shots/c1175-844x390-before.png) / [after](sprint-shots/c1175-844x390-after.png). The simulated catch came with two hearts left and all four collected pieces safe. The advice fits on one line without the former stranded words in portrait; in landscape it adds one line without moving or overlapping Retry Checkpoint.
- Regression: targeted 7/7, including Shadow Creep and story catch results. Latest exact native 107/107 at 20:21:50 SGT (cycle 1171). No gameplay mechanics changed.

### Cycle 1176 (Dec 19) - explain what changes the shadow gap on a Chase catch (f71f1c36)
- What: A Chase result when the shadow catches the runner now names the shadow and shows the remaining hearts separately from its advice. The advice covers both treats pushing it back and hits bringing it closer.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1176-320x568-before.png) / [after](sprint-shots/c1176-320x568-after.png), [portrait before](sprint-shots/c1176-390x844-before.png) / [after](sprint-shots/c1176-390x844-after.png), and [landscape swipe before](sprint-shots/c1176-844x390-before.png) / [after](sprint-shots/c1176-844x390-after.png). The simulated catch kept singular and plural heart counts and the score rows. The new advice fits without extra lines in portrait. Landscape takes one extra line and moves Retry Chase down 22 layout pixels without clipping any buttons.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match exact root test inventory), finished at 21:12:12 SGT. No mechanics or history wording changed.

### Cycle 1177 (Dec 19) - name both slide controls after a Shadow Comet arch hit (abb96fb2)
- What: After a fatal Shadow Comet arch hit, button mode now names the SLIDE button and Down key on their own line. The timing and swipe-mode advice are unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1177-320x568-before.png) / [after](sprint-shots/c1177-320x568-after.png), [portrait before](sprint-shots/c1177-390x844-before.png) / [after](sprint-shots/c1177-390x844-after.png), and [landscape swipe before](sprint-shots/c1177-844x390-before.png) / [after](sprint-shots/c1177-844x390-after.png). A simulated collision kept all four collected pieces safe. Both portraits keep the arch and its controls together without increasing the line count or moving Retry Checkpoint; the swipe card is unchanged.
- Regression: targeted 7/7, including the live arch collision and both layouts. Latest exact native 107/107 at 21:12:12 SGT (cycle 1176). No gameplay mechanics changed.

### Cycle 1178 (Dec 19) - keep LEFT/RIGHT together after a Shadow Comet tall-block hit (1065df05)
- What: The Shadow Comet retry after a tall-block hit gives the button-mode dodge cue its own line. The instruction still says to switch lanes rather than jump, and swipe mode is unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1178-320x568-before.png) / [after](sprint-shots/c1178-320x568-after.png), [portrait before](sprint-shots/c1178-390x844-before.png) / [after](sprint-shots/c1178-390x844-after.png), and [landscape swipe before](sprint-shots/c1178-844x390-before.png) / [after](sprint-shots/c1178-844x390-after.png). The two directions no longer split across lines on either portrait, while all four saved pieces, the line count, and Retry Checkpoint placement stay unchanged.
- Regression: targeted 7/7, including the tall-block collision and both layouts. Latest exact native 107/107 at 21:12:12 SGT (cycle 1176). No gameplay mechanics changed.

### Cycle 1179 (Dec 19) - keep JUMP and Space together after a Shadow Comet low-block hit (53a0b7b6)
- What: Button mode puts the existing Shadow Comet low-block advice on its own line. The hazard, jump inputs and timing remain together instead of wrapping between JUMP and Space. Swipe mode is unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1179-320x568-before.png) / [after](sprint-shots/c1179-320x568-after.png), [portrait before](sprint-shots/c1179-390x844-before.png) / [after](sprint-shots/c1179-390x844-after.png), and [landscape swipe before](sprint-shots/c1179-844x390-before.png) / [after](sprint-shots/c1179-844x390-after.png). A simulated collision preserved all four bridge pieces. The line count and Retry Checkpoint placement are unchanged.
- Regression: targeted 7/7, including the low-block collision and both layouts. Latest exact native 107/107 at 21:12:12 SGT (cycle 1176). No gameplay mechanics changed.

### Cycle 1180 (Dec 19) - name both slide controls after a Chase arch hit (3fc959cb)
- What: Chase button-mode results after a fatal overhead-arch hit now name the SLIDE button and Down key together. Swipe mode and the timing cue stay the same.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1180-320x568-before.png) / [after](sprint-shots/c1180-320x568-after.png), [portrait before](sprint-shots/c1180-390x844-before.png) / [after](sprint-shots/c1180-390x844-after.png), and [landscape swipe before](sprint-shots/c1180-844x390-before.png) / [after](sprint-shots/c1180-844x390-after.png). The simulated collision kept the out-of-hearts line and score rows. Both button portraits fit the new controls on one line without moving Retry Chase; the swipe result is unchanged.
- Regression: targeted 7/7, including both Chase arch result layouts and Shadow Creep. Latest exact native 107/107 at 21:12:12 SGT (cycle 1176). No gameplay mechanics changed.

### Cycle 1181 (Dec 19) - name both jump controls after a Mission eclipse ring hit (b9d08290)
- What: The Mission failure card after a fatal Guardian ring hit now names JUMP and Space. It keeps the all-lane warning, timing cue, and Guardian hits remaining. Swipe mode is unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1181-320x568-before.png) / [after](sprint-shots/c1181-320x568-after.png), [portrait before](sprint-shots/c1181-390x844-before.png) / [after](sprint-shots/c1181-390x844-after.png), and [landscape swipe before](sprint-shots/c1181-844x390-before.png) / [after](sprint-shots/c1181-844x390-after.png). A simulated ring collision kept the Guardian's remaining hits and score rows. The new cue fits on one line in both portraits, and the card height and Retry Mission placement remain unchanged.
- Regression: targeted 7/7, including Eclipse Rings and the remaining-hit grammar and control layouts. Latest exact native 107/107 at 21:12:12 SGT (cycle 1176). No gameplay mechanics changed.

### Cycle 1182 (Dec 19) - name LEFT/RIGHT after a Mission Guardian bolt hit (ce7fe4d5)
- What: After a fatal Guardian bolt hit, Mission button mode now names LEFT/RIGHT at lock-on. It labels the Guardian hit count separately. Swipe mode and the saved outcome are unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1182-320x568-before.png) / [after](sprint-shots/c1182-320x568-after.png), [portrait before](sprint-shots/c1182-390x844-before.png) / [after](sprint-shots/c1182-390x844-after.png), and [landscape swipe before](sprint-shots/c1182-844x390-before.png) / [after](sprint-shots/c1182-844x390-after.png). The simulated bolt collision preserved Guardian progress and the score rows. The extra portrait line fits without moving or overlapping Retry Mission.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match exact root test inventory), verified at 22:12:21 SGT, nine seconds past the hourly verification checkpoint. Held the change until verification passed. No gameplay mechanics changed.

### Cycle 1183 (Dec 19) - name both slide controls after a Mission frost arch hit (06c7670b)
- What: The Mission frost-crossing result now names the SLIDE button and Down key after an arch collision. It still shows how much crossing time was left and keeps the swipe-down advice in swipe mode.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1183-320x568-before.png) / [after](sprint-shots/c1183-320x568-after.png), [portrait before](sprint-shots/c1183-390x844-before.png) / [after](sprint-shots/c1183-390x844-after.png), and [landscape swipe before](sprint-shots/c1183-844x390-before.png) / [after](sprint-shots/c1183-844x390-after.png). A simulated arch hit preserved the seven-second countdown and score rows. The full advice stays on one line and Retry Mission stays in place.
- Regression: targeted 7/7, including Crossing Visual and both arch retry layouts. Latest exact native 107/107 at 22:12:21 SGT (cycle 1182). No gameplay mechanics changed.

### Cycle 1184 (Dec 19) - name both jump controls after a Mission frost low-block hit (088d3c2f)
- What: The Mission frost-crossing result now names the JUMP button and Space after a low-block collision. It still shows the crossing time left, and swipe mode retains its swipe-up cue.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1184-320x568-before.png) / [after](sprint-shots/c1184-320x568-after.png), [portrait before](sprint-shots/c1184-390x844-before.png) / [after](sprint-shots/c1184-390x844-after.png), and [landscape swipe before](sprint-shots/c1184-844x390-before.png) / [after](sprint-shots/c1184-844x390-after.png). A simulated collision just before the phase ended preserved the one-second countdown and score rows. The new control cue fits on the same line without moving Retry Mission.
- Regression: targeted 7/7, including Crossing Visual and both low-block retry layouts. Latest exact native 107/107 at 22:12:21 SGT (cycle 1182). No gameplay mechanics changed.

### Cycle 1185 (Dec 19) - name both jump controls on the Mission mochi retry card (83c72fbf)
- What: A retry during the Mission mochi gather now names JUMP and Space in button mode, on a line apart from the crossing requirement. Swipe mode keeps its swipe-up cue.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1185-320x568-before.png) / [after](sprint-shots/c1185-320x568-after.png), [portrait before](sprint-shots/c1185-390x844-before.png) / [after](sprint-shots/c1185-390x844-after.png), and [landscape swipe before](sprint-shots/c1185-844x390-before.png) / [after](sprint-shots/c1185-844x390-after.png). The simulated hit still shows one mochi short. Both portrait cards add the control line without moving Retry Mission or covering another row. The landscape swipe result is unchanged.
- Regression: targeted 7/7, including empty, nearly complete and complete gather progress in the result test. Latest exact native 107/107 at 22:12:21 SGT (cycle 1182). No gameplay mechanics changed.

### Cycle 1186 (Dec 19) - keep Mission advice tied to the frost arch at the Guardian transition (364c72b2)
- What: If a frost arch hits as the Mission Guardian wakes, the retry card now explains how to slide under that arch instead of telling players to fire. It still shows the Guardian's remaining hits. Button mode names SLIDE and Down; swipe mode says to swipe down.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1186-320x568-before.png) / [after](sprint-shots/c1186-320x568-after.png), [portrait before](sprint-shots/c1186-390x844-before.png) / [after](sprint-shots/c1186-390x844-after.png), and [landscape swipe before](sprint-shots/c1186-844x390-before.png) / [after](sprint-shots/c1186-844x390-after.png). The simulated arch collision happened on the update that advanced the phase and preserved the four-hit goal. Neither portrait moved Retry Mission. Landscape adds one line and keeps the full menu in view.
- Regression: targeted 7/7, including both control layouts for the carryover arch and the unchanged generic Guardian advice. Latest exact native 107/107 at 22:12:21 SGT (cycle 1182). No gameplay mechanics changed.

### Cycle 1187 (Dec 19) - name the controls for a low-block hit at the Guardian transition (f50c4f6e)
- What: When a frost low block hits during the Mission Guardian phase, the retry result now names JUMP and Space or the swipe-up gesture. Both layouts label the Guardian hit count separately.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1187-320x568-before.png) / [after](sprint-shots/c1187-320x568-after.png), [portrait before](sprint-shots/c1187-390x844-before.png) / [after](sprint-shots/c1187-390x844-after.png), and [landscape swipe before](sprint-shots/c1187-844x390-before.png) / [after](sprint-shots/c1187-844x390-after.png). A simulated collision on the phase transition left the four-hit goal and score visible. The extra line leaves the portrait retry button in place; the full menu stays visible in landscape.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match exact root test inventory), verified at 23:02:32 SGT, before the 23:12:21 checkpoint. No gameplay mechanics changed.

### Cycle 1188 (Dec 19) - clarify swipe movement on the Mission bolt retry (72421953)
- What: The Mission bolt retry now tells swipe players to move to a new lane at lock-on and labels the remaining Guardian hits separately. The buttons cue stays unchanged.
- Verdict: improved. Inspected [320px Light Mode swipe before](sprint-shots/c1188-320x568-before.png) / [after](sprint-shots/c1188-320x568-after.png), [portrait buttons before](sprint-shots/c1188-390x844-before.png) / [after](sprint-shots/c1188-390x844-after.png), and [landscape swipe before](sprint-shots/c1188-844x390-before.png) / [after](sprint-shots/c1188-844x390-after.png). The simulated bolt collision preserved Guardian progress and the score rows. The swipe cue fits on one line in both sizes. The extra row leaves Retry Mission in place on the narrow screen and leaves the full menu visible in landscape.
- Regression: targeted 7/7, including Shadow Bolt and both button and swipe retries. Latest exact native 107/107 at 23:02:32 SGT (cycle 1187). No gameplay mechanics changed.

### Cycle 1189 (Dec 19) - show the low-block controls while the Mission mochi gather is paused (e04325b2)
- What: Pause during the Mission mochi gather now names the exact jump controls before the player resumes. It shows JUMP or Space in button mode, or swipe up or Space in swipe mode.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1189-320x568-before.png) / [after](sprint-shots/c1189-320x568-after.png), [portrait before](sprint-shots/c1189-390x844-before.png) / [after](sprint-shots/c1189-390x844-after.png), and [landscape swipe before](sprint-shots/c1189-844x390-before.png) / [after](sprint-shots/c1189-844x390-after.png). The five-line summary keeps the mochi count, hearts, points and elapsed time in place. Resume Run has the same position in all three sizes.
- Regression: targeted 7/7, including Pause Guard for both control modes and resume preserving the run. Latest exact native 107/107 at 23:02:32 SGT (cycle 1187). No gameplay mechanics changed.

### Cycle 1190 (Dec 19) - teach how both hits and treats affect the Chase shadow (b3a2ab6c)
- What: The Chase opening explains that hits draw the shadow in and treats push it away. It keeps the arch controls for buttons and swipe players.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1190-320x568-before.png) / [after](sprint-shots/c1190-320x568-after.png), [portrait before](sprint-shots/c1190-390x844-before.png) / [after](sprint-shots/c1190-390x844-after.png), and [landscape swipe before](sprint-shots/c1190-844x390-before.png) / [after](sprint-shots/c1190-844x390-after.png). Reworked an initial three-line draft that overlapped the gold goal. The final two-line banner fits in all three sizes without covering the goal or changing the arch row.
- Regression: targeted 7/7 on the revised banner, including Shadow Creep and exact text in both control modes. Latest exact native 107/107 at 23:02:32 SGT (cycle 1187). No gameplay mechanics changed.

### Cycle 1191 (Dec 19) - teach the hay-bale jump controls before the Meadow run (de740397)
- What: The Meadow opening now names JUMP/Space for hay bales in button mode and swipe up in swipe mode. It keeps the six-dew objective and the existing bee dodge instructions.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1191-320x568-before.png) / [after](sprint-shots/c1191-320x568-after.png), [portrait before](sprint-shots/c1191-390x844-before.png) / [after](sprint-shots/c1191-390x844-after.png), and [landscape swipe before](sprint-shots/c1191-844x390-before.png) / [after](sprint-shots/c1191-844x390-after.png). The banner keeps the first-chapter title, two hint lines and visible dew tracker in all three views.
- Regression: targeted 7/7, including the opening under both control modes and the Meadow bale suite. Latest exact native 107/107 at 23:02:32 SGT (cycle 1187). No gameplay mechanics changed.

### Cycle 1192 (Dec 19) - teach crater jump controls in the Silver Dunes opening (d13294ea)
- What: The Silver Dunes opening now names JUMP or Space for craters, or swipe up in swipe mode, instead of referring to long hops without telling players which input to use. It retains the tall-block dodge cue.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1192-320x568-before.png) / [after](sprint-shots/c1192-320x568-after.png), [portrait before](sprint-shots/c1192-390x844-before.png) / [after](sprint-shots/c1192-390x844-after.png), and [landscape swipe before](sprint-shots/c1192-844x390-before.png) / [after](sprint-shots/c1192-844x390-after.png). The text fits the existing two hint lines without pushing out the chapter heading or lantern tracker.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match exact root test inventory), verified at 23:52:43 SGT. No gameplay mechanics changed.

### Cycle 1193 (Dec 19) - teach ice-patch jump controls in the Cinnamon Grove opening (ed705d6f)
- What: The Cinnamon Grove opening now names the ice patches and the JUMP/Space or swipe-up controls for them. It keeps the branch slide cue and the firefly objective.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1193-320x568-before.png) / [after](sprint-shots/c1193-320x568-after.png), [portrait before](sprint-shots/c1193-390x844-before.png) / [after](sprint-shots/c1193-390x844-after.png), and [landscape swipe before](sprint-shots/c1193-844x390-before.png) / [after](sprint-shots/c1193-844x390-after.png). Both hazard controls fit without adding banner lines or covering the Cinnamon Blossom progress.
- Regression: targeted 7/7, including Grove Hazards and both opening control layouts. Latest exact native 107/107 at 23:52:43 SGT (cycle 1192). No gameplay mechanics changed.

### Cycle 1194 (Dec 20) - teach whirlpool jump controls in the Storm Sea opening (2a7adba3)
- What: The Storm Sea opening now names the whirlpool hazard and shows JUMP or Space, or swipe up. The warning and controls for lightning arches stay the same.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1194-320x568-before.png) / [after](sprint-shots/c1194-320x568-after.png), [portrait before](sprint-shots/c1194-390x844-before.png) / [after](sprint-shots/c1194-390x844-after.png), and [landscape swipe before](sprint-shots/c1194-844x390-before.png) / [after](sprint-shots/c1194-844x390-after.png). The two hazard instructions stay within the original two-line space, leaving the Tide Pearl progress visible.
- Regression: targeted 7/7, including Sea Hazards and both opening control layouts. Latest exact native 107/107 at 23:52:43 SGT Dec 19 (cycle 1192). No gameplay mechanics changed.

### Cycle 1195 (Dec 20) - teach bridge-gap controls in the Shadow Comet opening (cbe36766)
- What: The Shadow Comet opening condenses its shadow warning onto one line and uses the second to teach JUMP or Space, or swipe up, for the bridge gap.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1195-320x568-before.png) / [after](sprint-shots/c1195-320x568-after.png), [portrait before](sprint-shots/c1195-390x844-before.png) / [after](sprint-shots/c1195-390x844-after.png), and [landscape swipe before](sprint-shots/c1195-844x390-before.png) / [after](sprint-shots/c1195-844x390-after.png). Both shadow effects are still shown. The new instructions fit without more lines or loss of the Eclipse Key tracker.
- Regression: targeted 7/7 including Comet Bridge, Shadow Creep and both opening control layouts. Latest exact native 107/107 at 23:52:43 SGT Dec 19 (cycle 1192). No gameplay mechanics changed.

### Cycle 1196 (Dec 20) - name the firing inputs in the Palace opening (f343c6ee)
- What: The Palace opening now names the FIRE button and F key at the shield opening, while keeping the lane alignment cue and the Eclipse Key explanation.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1196-320x568-before.png) / [after](sprint-shots/c1196-320x568-after.png), [portrait before](sprint-shots/c1196-390x844-before.png) / [after](sprint-shots/c1196-390x844-after.png), and [landscape swipe before](sprint-shots/c1196-844x390-before.png) / [after](sprint-shots/c1196-844x390-after.png). The firing cue stays on one line, the live shield status remains distinct, and the swipe layout retains the FIRE button.
- Regression: targeted 7/7, including the Eclipse Key, Guardian Aim and Gesture Fire suites. Latest exact native 107/107 at 23:52:43 SGT Dec 19 (cycle 1192). No gameplay mechanics changed.

### Cycle 1197 (Dec 20) - name the low-block jump controls in standard and Daily openings (c64d3d46)
- What: The shared opening in Chill, Classic, Rush and Daily names JUMP/Space or swipe up for a low block, while retaining the tall-block dodge input.
- Verdict: improved. Inspected Classic in [320px Light Mode before](sprint-shots/c1197-320x568-before-normal.png) / [after](sprint-shots/c1197-320x568-after-normal.png), [portrait before](sprint-shots/c1197-390x844-before-normal.png) / [after](sprint-shots/c1197-390x844-after-normal.png), and [landscape swipe before](sprint-shots/c1197-844x390-before-normal.png) / [after](sprint-shots/c1197-844x390-after-normal.png). Inspected Daily in [320px Light Mode before](sprint-shots/c1197-320x568-before-daily.png) / [after](sprint-shots/c1197-320x568-after-daily.png), [portrait before](sprint-shots/c1197-390x844-before-daily.png) / [after](sprint-shots/c1197-390x844-after-daily.png), and [landscape swipe before](sprint-shots/c1197-844x390-before-daily.png) / [after](sprint-shots/c1197-844x390-after-daily.png). The input cue stays on one line, leaving the gold or 300m tracker in place. The Classic magnet hint and Daily goal text stay the same.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match exact root test inventory), verified at 00:43:56 SGT. No gameplay mechanics changed.

### Cycle 1198 (Dec 20) - give the Mission opening an explicit gather objective (99c83278)
- What: The Mission opening now tells players to gather 6 mochi to open the Frost Crossing, matching the action and numeral on its live counter. The low-block input still follows the chosen controls.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1198-320x568-before.png) / [after](sprint-shots/c1198-320x568-after.png), [portrait before](sprint-shots/c1198-390x844-before.png) / [after](sprint-shots/c1198-390x844-after.png), and [landscape swipe before](sprint-shots/c1198-844x390-before.png) / [after](sprint-shots/c1198-844x390-after.png). The imperative and target fit on the first line; the low-block cue and live counter remain on separate lines.
- Regression: targeted 7/7, including both Mission opening control layouts and their unchanged banner duration. Latest exact native 107/107 at 00:43:56 SGT (cycle 1197). No gameplay mechanics changed.

### Cycle 1199 (Dec 20) - keep Frost Crossing controls visible (292fc22e)
- What: After the four-second Mission Frost Crossing banner, the persistent button-mode line now names SLIDE/Down for arches and JUMP/Space for low blocks. The opening banner and the existing swipe guidance stay the same.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1199-320x568-before.png) / [after](sprint-shots/c1199-320x568-after.png), [portrait before](sprint-shots/c1199-390x844-before.png) / [after](sprint-shots/c1199-390x844-after.png), and [landscape buttons before](sprint-shots/c1199-844x390-before.png) / [after](sprint-shots/c1199-844x390-after.png). Both inputs fit one line in all views. The survival countdown and bar remain visible beneath it.
- Regression: targeted 7/7, including banner expiry, control-mode switching, countdown and phase advance. Latest exact native 107/107 at 00:43:56 SGT (cycle 1197). No gameplay mechanics changed.

### Cycle 1200 (Dec 20) - name the inputs on the incoming Mission ring cue (17649478)
- What: The incoming Mission eclipse ring now names JUMP/Space or swipe up in the live cue. Both layouts retain the all-lane warning and tell the player to act as the ring nears, not on launch.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1200-320x568-before.png) / [after](sprint-shots/c1200-320x568-after.png), [portrait before](sprint-shots/c1200-390x844-before.png) / [after](sprint-shots/c1200-390x844-after.png), and [landscape swipe before](sprint-shots/c1200-844x390-before.png) / [after](sprint-shots/c1200-844x390-after.png) at actual ring launch. The cue fits one line and the Guardian opening instructions stay intact.
- Regression: targeted 7/7, including an actual Mission ring launch and both cue variants. Latest exact native 107/107 at 00:43:56 SGT (cycle 1197). No gameplay mechanics changed.

### Cycle 1201 (Dec 20) - name the active jump inputs on the Palace ring warning (4ffc8380)
- What: The live Palace ring warning names JUMP/Space or swipe up as the ring nears. The separate all-lanes line still tells players that moving sideways will not avoid it.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1201-320x568-before.png) / [after](sprint-shots/c1201-320x568-after.png), [portrait before](sprint-shots/c1201-390x844-before.png) / [after](sprint-shots/c1201-390x844-after.png), and [landscape swipe before](sprint-shots/c1201-844x390-before.png) / [after](sprint-shots/c1201-844x390-after.png) at real launch. The active input remains on one line; the separate hazard coverage label and the Guardian HUD stay in place.
- Regression: targeted 7/7, including Palace and Mission ring launches and both control variants. Latest exact native 107/107 at 00:43:56 SGT (cycle 1197). No gameplay mechanics changed.

### Cycle 1202 (Dec 20) - give swipe players an explicit Palace bolt jump cue (356737af)
- What: For Palace players in swipe mode, the live Guardian bolt jump cue now says to swipe up as the bolt nears. It stays tied to the shield state, and button-mode advice and lane safety cues are unchanged.
- Verdict: improved. Inspected actual opening aim warning in [320px Light Mode before](sprint-shots/c1202-320x568-before.png) / [after](sprint-shots/c1202-320x568-after.png), [portrait before](sprint-shots/c1202-390x844-before.png) / [after](sprint-shots/c1202-390x844-after.png), and [landscape before](sprint-shots/c1202-844x390-before.png) / [after](sprint-shots/c1202-844x390-after.png), all in swipe mode. The input and shield state fit on one line, separately from the aim lane.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match the exact root inventory), verified at 01:34:25 SGT. Covers both shield states and no changes to firing or collisions.

### Cycle 1203 (Dec 20) - show the active eclipse ring jump input while paused (15ae7f5f)
- What: Pausing with a ring in flight now names JUMP/Space or swipe up. The summary keeps the all-lanes warning and the instruction to wait until the ring nears. It does not change the charging cue or freeze logic.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1203-320x568-before.png) / [after](sprint-shots/c1203-320x568-after.png), [portrait before](sprint-shots/c1203-390x844-before.png) / [after](sprint-shots/c1203-390x844-after.png), and [landscape swipe before](sprint-shots/c1203-844x390-before.png) / [after](sprint-shots/c1203-844x390-after.png) with an actual ring paused. The advice stays on one line without moving the resume options.
- Regression: targeted 7/7, including both pause cue variants and the ring position freeze. Latest full native suite 107/107 at 01:34:25 SGT (cycle 1202). No gameplay mechanics changed.

### Cycle 1204 (Dec 20) - name safe swipe directions in the paused Guardian bolt advice (c3b59947)
- What: Pausing in the Guardian bolt lane now tells swipe players to swipe sideways from center, right from left, or left from right, or to swipe up as the bolt nears. It still names the target lane. Button-mode and off-lane advice are unchanged.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1204-320x568-before.png) / [after](sprint-shots/c1204-320x568-after.png), [portrait before](sprint-shots/c1204-390x844-before.png) / [after](sprint-shots/c1204-390x844-after.png), and [landscape swipe before](sprint-shots/c1204-844x390-before.png) / [after](sprint-shots/c1204-844x390-after.png). The target and swipe instruction have their own lines, without splitting a sentence or moving the resume menu.
- Regression: targeted 7/7, including aim and in-flight cues, both edge swipes, button-mode text, and pause freeze. Latest full native suite 107/107 at 01:34:25 SGT (cycle 1202). No gameplay mechanics changed.

### Cycle 1205 (Dec 20) - name both firing inputs in the lined-up Guardian pause cue (05dc6f07)
- What: When paused while lined up during a Guardian opening, the recap now says to tap FIRE or press F. It still marks a final hit and does not change advice when a bolt is in the way or another opening is required.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1205-320x568-before.png) / [after](sprint-shots/c1205-320x568-after.png), [portrait before](sprint-shots/c1205-390x844-before.png) / [after](sprint-shots/c1205-390x844-after.png), and [landscape final hit before](sprint-shots/c1205-844x390-before.png) / [after](sprint-shots/c1205-844x390-after.png). Both inputs fit on one line beside the shield or final-hit state, with no movement of the resume controls.
- Regression: targeted 7/7, including paused Palace and Mission opening cues, the final hit, and the touch FIRE control. Latest full native suite 107/107 at 01:34:25 SGT (cycle 1202). No gameplay mechanics changed.

### Cycle 1206 (Dec 20) - keep the earned gold goal named in the live HUD (ec49eaee)
- What: The live HUD keeps the name of the goal once players earn gold, instead of falling back to a generic completion label. Chase still labels the shadow gap once its gold tracker becomes a live shadow meter.
- Verdict: improved. Inspected after the unlock banner clears: [320px Classic Light Mode before](sprint-shots/c1206-320x568-before.png) / [after](sprint-shots/c1206-320x568-after.png), [Classic portrait before](sprint-shots/c1206-390x844-before.png) / [after](sprint-shots/c1206-390x844-after.png), and [landscape Chase before](sprint-shots/c1206-844x390-before.png) / [after](sprint-shots/c1206-844x390-after.png). The gold receipt and Chase shadow meter remain distinct, with the meter in its same place.
- Regression: targeted 7/7, including the real gold unlock threshold and Chase switching between shadow and magnet meters. Latest full native suite 107/107 at 01:34:25 SGT (cycle 1202). No gameplay mechanics changed.

### Cycle 1207 (Dec 20) - count down the last 25 metres of a Daily run (bee23bfa)
- What: In the last 25m of a Daily attempt, the tracker now shows how many metres remain instead of making the player subtract from 300. It retains the date and progress bar and cannot show zero before the finish.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1207-320x568-before.png) / [after](sprint-shots/c1207-320x568-after.png), [portrait before](sprint-shots/c1207-390x844-before.png) / [after](sprint-shots/c1207-390x844-after.png), and [landscape before](sprint-shots/c1207-844x390-before.png) / [after](sprint-shots/c1207-844x390-after.png). The 8m and 1m labels stay on one line above the unchanged progress bar.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match the exact root inventory), verified at 02:23:39 SGT. Tests cover both sides of the display change and the last fraction of a metre; the end distance and streak logic did not change.

### Cycle 1208 (Dec 20) - correct the Daily countdown on replays (not counted)
- What: C1207 gave first clears and replays the same countdown verb. This follow-up changes a replay to show metres to finish, so it no longer suggests that an already cleared day needs another clear. First attempts still show metres to clear.
- Verdict: fixed the replay wording without counting the same countdown as another improvement. Inspected [320px Light Mode before](sprint-shots/c1208-320x568-before.png) / [after](sprint-shots/c1208-320x568-after.png), [portrait before](sprint-shots/c1208-390x844-before.png) / [after](sprint-shots/c1208-390x844-after.png), and [landscape before](sprint-shots/c1208-844x390-before.png) / [after](sprint-shots/c1208-844x390-after.png). The live HUD and countdown now agree and the progress bar has not moved.
- Regression: targeted 7/7 with the distinction between first clear and replay checked at less than a metre from the finish. Latest exact native 107/107 at 02:23:39 SGT (cycle 1207). No gameplay mechanics changed.

### Cycle 1209 (Dec 20) - count down the last five seconds of timed Story chapters (28e5370d)
- What: For the last five seconds in Silver Dunes, Cinnamon Grove, Storm Sea and Shadow Comet, the Story tracker says how long to survive and keeps the reward name. The rest of each route retains the percentage and the progress bar remains visible through both states.
- Verdict: improved. Inspected [320px Silver Dunes Light Mode before](sprint-shots/c1209-320x568-before.png) / [after](sprint-shots/c1209-320x568-after.png), [Cinnamon Grove portrait before](sprint-shots/c1209-390x844-before.png) / [after](sprint-shots/c1209-390x844-after.png), and [Shadow Comet landscape before](sprint-shots/c1209-844x390-before.png) / [after](sprint-shots/c1209-844x390-after.png). The countdown and reward fit on one line; the bar is still directly below.
- Regression: targeted 7/7, including all four chapters on both sides of the display change and the last fraction of a second. Latest exact native 107/107 at 02:23:39 SGT (cycle 1207). Chapter lengths and advance rules did not change.

### Cycle 1210 (Dec 20) - show the last dew drops needed for the launch pad (370a0338)
- What: For the last two Meadow dew drops, the objective line names the remaining count, using singular or plural as needed. It still names the launch pad and keeps the total collected in the upper HUD.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1210-320x568-before.png) / [after](sprint-shots/c1210-320x568-after.png), [portrait before](sprint-shots/c1210-390x844-before.png) / [after](sprint-shots/c1210-390x844-after.png), and [landscape swipe before](sprint-shots/c1210-844x390-before.png) / [after](sprint-shots/c1210-844x390-after.png). Both forms fit on one line, with the same progress bar beneath it.
- Regression: targeted 7/7, including the original three-of-six count, both near-finish variants and the existing Meadow transition. Latest exact native 107/107 at 02:23:39 SGT (cycle 1207). No pickup threshold or gameplay changed.

### Cycle 1211 (Dec 20) - show the last mochi needed to open the Mission crossing (e1460ea3)
- What: The Mission objective keeps the remaining one or two mochi and the crossing reward visible after the brief pickup cues expire. The collected count remains in the upper HUD and the main tracker still uses the full count early in the phase.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1211-320x568-before.png) / [after](sprint-shots/c1211-320x568-after.png), [portrait before](sprint-shots/c1211-390x844-before.png) / [after](sprint-shots/c1211-390x844-after.png), and [landscape swipe before](sprint-shots/c1211-844x390-before.png) / [after](sprint-shots/c1211-844x390-after.png). The objective fits one line above the existing bar in both near-finish states.
- Regression: targeted 7/7, including both remaining counts, pickup notices and the six-mochi phase switch. Latest exact native 107/107 at 02:23:39 SGT (cycle 1207). No pickup threshold or gameplay changed.

### Cycle 1212 (Dec 20) - show seconds to the Story reward in the pause recap (2782461d)
- What: The paused recap in timed Story chapters now names how many seconds remain to the named piece, rather than asking players to translate a percentage. The elapsed time and the other chapter-specific details stay visible.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1212-320x568-before.png) / [after](sprint-shots/c1212-320x568-after.png), [portrait before](sprint-shots/c1212-390x844-before.png) / [after](sprint-shots/c1212-390x844-after.png), and [landscape before](sprint-shots/c1212-844x390-before.png) / [after](sprint-shots/c1212-844x390-after.png). The reward and seconds fit on the existing line, including the last second on Shadow Comet, with no loss of shadow or resume information.
- Regression: fresh exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match the exact root inventory), verified at 03:15:49 SGT. This covers the pause freeze and the last-second cue. No gameplay mechanics changed.

### Cycle 1213 (Dec 20) - show active inputs in the calm-water crossing pause recap (64685ae5)
- What: Pausing the playable Storm Sea exit now shows the active controls for waves and arches. Button and keyboard users see JUMP/Space and SLIDE/Down, and swipe users see swipe up and swipe down. Scripted crossings still say no movement is needed.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1213-320x568-before.png) / [after](sprint-shots/c1213-320x568-after.png), [portrait before](sprint-shots/c1213-390x844-before.png) / [after](sprint-shots/c1213-390x844-after.png), and [landscape swipe before](sprint-shots/c1213-844x390-before.png) / [after](sprint-shots/c1213-844x390-after.png). The active inputs fit on one line without moving the crossing percentage, destination, hearts, or resume menu.
- Regression: targeted 7/7, including both controls, playable-crossing pause freeze and the scripted crossing branch. Latest exact native 107/107 at 03:15:49 SGT (cycle 1212). No gameplay mechanics changed.

### Cycle 1214 (Dec 20) - point players to the clear lane on the calm-water crossing (b8bedcac)
- What: The live Storm Sea exit tells players the center lane is clear instead of just telling them to cross the water. It keeps the Tide Pearl and calming-storm context.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1214-320x568-before.png) / [after](sprint-shots/c1214-320x568-after.png), [portrait before](sprint-shots/c1214-390x844-before.png) / [after](sprint-shots/c1214-390x844-after.png), and [landscape swipe before](sprint-shots/c1214-844x390-before.png) / [after](sprint-shots/c1214-844x390-after.png). The direction gets a dedicated line without increasing the text block or covering the crossing progress.
- Regression: targeted 7/7, including both authored hazards being outside center, the safe center completion, and real damage on the side hazards. Latest exact native 107/107 at 03:15:49 SGT (cycle 1212). No gameplay mechanics changed.

### Cycle 1215 (Dec 20) - distinguish automatic bridge crossings in the live tracker (efba392f)
- What: Scripted Story bridges now label themselves as auto crossings while retaining their percentage and bar. This tells players they can watch rather than trying to steer. The playable Storm Sea crossing is not labeled automatic.
- Verdict: improved. Inspected [320px Meadow Light Mode before](sprint-shots/c1215-320x568-before.png) / [after](sprint-shots/c1215-320x568-after.png), [Cinnamon Grove portrait before](sprint-shots/c1215-390x844-before.png) / [after](sprint-shots/c1215-390x844-after.png), and [Shadow Comet landscape before](sprint-shots/c1215-844x390-before.png) / [after](sprint-shots/c1215-844x390-after.png). The existing story text, percentage and bar stay visible at the same positions.
- Regression: targeted 7/7, including the exact midpoint and exclusion of the playable Storm Sea exit. Latest exact native 107/107 at 03:15:49 SGT (cycle 1212). No crossing timing or input changed.

### Cycle 1216 (Dec 20) - give players a live recovery hint when the shadow closes in (ed2407a1)
- What: A too-close shadow now gets a live treat reminder in Chase and Shadow Comet when the status strip is free. The live warning says what to do to recover without replacing the gap number, power-ups, pickup notices or Story lines.
- Verdict: improved. Inspected [320px Chase Light Mode before](sprint-shots/c1216-320x568-before.png) / [after](sprint-shots/c1216-320x568-after.png), [Chase portrait before](sprint-shots/c1216-390x844-before.png) / [after](sprint-shots/c1216-390x844-after.png), and [Shadow Comet landscape before](sprint-shots/c1216-844x390-before.png) / [after](sprint-shots/c1216-844x390-after.png). The hint sits on its own line, with the danger readout and objective still visible.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match the exact root inventory), verified at 04:06:38 SGT. Checks the danger threshold and power-up priority. No gap, balance or motion behavior changed.

### Cycle 1217 (Dec 20) - say how many hits a ready shield blocks in the live HUD (7afbef28)
- What: A held shield now says it blocks one hit when it has the status line to itself. Magnet and chain timers, and the messages after a shield is spent, still have their old text and priority.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1217-320x568-before.png) / [after](sprint-shots/c1217-320x568-after.png), [Classic portrait before](sprint-shots/c1217-390x844-before.png) / [after](sprint-shots/c1217-390x844-after.png), and [landscape Daily before](sprint-shots/c1217-844x390-before.png) / [after](sprint-shots/c1217-844x390-after.png). The one-hit cue fits on the original line and leaves the Gold and Daily objectives visible.
- Regression: targeted 7/7, including the standalone shield cue, shield combined with magnet or chain, and consumption by an actual hit, bolt or ring. Latest exact native 107/107 at 04:06:38 SGT (cycle 1216). No damage rules changed.

### Cycle 1218 (Dec 20) - name the magnet reward one treat before a chain completes (b54442e6)
- What: At two treats, the chain counter now tells players that one more treat activates a magnet. It keeps the time remaining and still names a held shield. The first link retains the original count.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1218-320x568-before.png) / [after](sprint-shots/c1218-320x568-after.png), [Classic portrait before](sprint-shots/c1218-390x844-before.png) / [after](sprint-shots/c1218-390x844-after.png), and [landscape Daily with shield before](sprint-shots/c1218-844x390-before.png) / [after](sprint-shots/c1218-844x390-after.png). The reward fits on the same line and the timers and run objectives remain visible.
- Regression: targeted 7/7, including both shield states, the first link, and the existing chain completion. Latest exact native 107/107 at 04:06:38 SGT (cycle 1216). No chain window, count, or reward changed.

### Cycle 1219 (Dec 20) - keep the held shield visible when the magnet expires (fd5753d4)
- What: The magnet expiry notice now includes SHIELD READY when a shield is still held, so the disappearing magnet does not hide continuing protection. With no shield, the original notice remains.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1219-320x568-before.png) / [after](sprint-shots/c1219-320x568-after.png), [Classic portrait before](sprint-shots/c1219-390x844-before.png) / [after](sprint-shots/c1219-390x844-after.png), and [landscape Daily before](sprint-shots/c1219-844x390-before.png) / [after](sprint-shots/c1219-844x390-after.png) after actual expiration. Both power-up states fit the same line without obscuring the objective.
- Regression: targeted 7/7, including real expiration with and without a shield. Latest exact native 107/107 at 04:06:38 SGT (cycle 1216). No magnet or shield behavior changed.

### Cycle 1220 (Dec 20) - show the one-treat magnet opportunity while paused (e9d47d1f)
- What: The Classic-family and Chase pause recap tells players when one more treat would activate a magnet. Players can plan the next pickup before resuming, and the remaining frozen time and shield state are still shown.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1220-320x568-before.png) / [after](sprint-shots/c1220-320x568-after.png), [Classic portrait before](sprint-shots/c1220-390x844-before.png) / [after](sprint-shots/c1220-390x844-after.png), and [landscape Chase with shield before](sprint-shots/c1220-844x390-before.png) / [after](sprint-shots/c1220-844x390-after.png). The new cue keeps the same number of lines and leaves the resume menu and other run information in place.
- Regression: targeted 7/7, including two actual Classic pickups, freeze during pause, successful third pickup on resume, and Chase shadow and chain status. Latest exact native 107/107 at 04:06:38 SGT (cycle 1216). No reward or timer changed.

### Cycle 1221 (Dec 20) - show active power-up timers in the Daily pause recap (77b24117)
- What: A paused Daily run now shows a held magnet timer or an in-progress chain timer. It keeps the distance, shield, streak and replay details, so players know what will still be active when they resume.
- Verdict: improved. Inspected [320px replay Light Mode before](sprint-shots/c1221-320x568-before.png) / [after](sprint-shots/c1221-320x568-after.png), [first-clear portrait before](sprint-shots/c1221-390x844-before.png) / [after](sprint-shots/c1221-390x844-after.png), and [landscape replay before](sprint-shots/c1221-844x390-before.png) / [after](sprint-shots/c1221-844x390-after.png). Active power-ups fit one line; the compact menu moves down to clear the longer recap and its full set of choices remains visible.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match the exact root inventory), verified at 04:57:07 SGT. Checks active magnet and chain states across pause without advancing their timers. No Daily scoring, streak, or power-up mechanics changed.

### Cycle 1222 (Dec 20) - give the magnet final-second warning a text cue (5726379e)
- What: The final second of a magnet shows MAGNET ENDING as well as the precise timer. It keeps any held shield named and makes the same existing warning readable without relying on bar color, motion, or sound.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1222-320x568-before.png) / [after](sprint-shots/c1222-320x568-after.png), [Classic portrait before](sprint-shots/c1222-390x844-before.png) / [after](sprint-shots/c1222-390x844-after.png), and [landscape Daily with shield before](sprint-shots/c1222-844x390-before.png) / [after](sprint-shots/c1222-844x390-after.png). The text fits on the original line and preserves the timer bar and objectives.
- Regression: targeted 7/7, including the one-second display boundary with and without a held shield, and real magnet expiration. Latest exact native 107/107 at 04:57:07 SGT (cycle 1221). No animation, timing or gameplay changed.

### Cycle 1223 (Dec 20) - explain the cause and shortfall when a chain expires (3e91c5be)
- What: When the timer ends at two treats, the status says the chain expired one treat short, instead of saying only that it was lost. The existing pop and timing are unchanged.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1223-320x568-before.png) / [after](sprint-shots/c1223-320x568-after.png), [Classic portrait before](sprint-shots/c1223-390x844-before.png) / [after](sprint-shots/c1223-390x844-after.png), and [landscape Daily before](sprint-shots/c1223-844x390-before.png) / [after](sprint-shots/c1223-844x390-after.png) after real timer expiry. The cause and shortfall fit on one line, separate from the run objective.
- Regression: targeted 7/7, including an actual two-treat expiry with reset and no magnet award. Latest exact native 107/107 at 04:57:07 SGT (cycle 1221). No gameplay mechanics changed.

### Cycle 1224 (Dec 20) - show both remaining gold requirements near the finish (05e41a90)
- What: When both legs of an endless gold goal are almost complete, the tracker shows distance and treats still needed instead of two fractions. The earlier and single-leg trackers stay the same.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1224-320x568-before.png) / [after](sprint-shots/c1224-320x568-after.png), [Classic portrait before](sprint-shots/c1224-390x844-before.png) / [after](sprint-shots/c1224-390x844-after.png), and [landscape Chase before](sprint-shots/c1224-844x390-before.png) / [after](sprint-shots/c1224-844x390-after.png). Shorter, direct requirements fit the same line with the same objective bar.
- Regression: targeted 7/7, including the display boundary, singular and plural treats, each solo leg and the actual gold award. Latest exact native 107/107 at 04:57:07 SGT (cycle 1221). The gold requirement and its reward did not change.

### Cycle 1225 (Dec 20) - show points needed to beat a nearby endless score record (1dcaa0e1)
- What: With 25 or fewer points needed for a new endless score record, the live best row shows the exact shortfall. A displayed tie still needs one point, and the live record announcement and distance records retain priority. Daily keeps its own tracker.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1225-320x568-before.png) / [after](sprint-shots/c1225-320x568-after.png), [Classic portrait before](sprint-shots/c1225-390x844-before.png) / [after](sprint-shots/c1225-390x844-after.png), and [landscape Chase tie before](sprint-shots/c1225-844x390-before.png) / [after](sprint-shots/c1225-844x390-after.png). The upper HUD names the remaining points on one line without moving surrounding run information.
- Regression: targeted 7/7, including 26 versus 25 points needed, the fractional tie, and existing score and distance record precedence. Latest exact native 107/107 at 04:57:07 SGT (cycle 1221). No scoring or record rules changed.

### Cycle 1226 (Dec 20) - show a nearby score record target during a Daily replay (bdbfb814)
- What: Within 25 points of beating the Daily score record during a replay, the upper HUD shows the points needed and still says the day is cleared. A displayed tie needs one more point, and a beaten score still gets the existing confirmation.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1226-320x568-before.png) / [after](sprint-shots/c1226-320x568-after.png), [portrait before](sprint-shots/c1226-390x844-before.png) / [after](sprint-shots/c1226-390x844-after.png), and [landscape tie before](sprint-shots/c1226-844x390-before.png) / [after](sprint-shots/c1226-844x390-after.png). The replay state and shortfall fit the same row, separate from the Daily distance tracker.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match the exact root inventory), verified at 05:44:25 SGT. Covers the near-record boundary, fractional tie and beaten scores without changing saved scores or streaks.

### Cycle 1227 (Dec 20) - spell out live distance records (37bb2d8a)
- What: The live HUD names a new distance record in plain words instead of using PB. It keeps the saved best score in the same line, without changing record precedence.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1227-320x568-before.png) / [after](sprint-shots/c1227-320x568-after.png), [portrait before](sprint-shots/c1227-390x844-before.png) / [after](sprint-shots/c1227-390x844-after.png), and [landscape Chase before](sprint-shots/c1227-844x390-before.png) / [after](sprint-shots/c1227-844x390-after.png). With a six-digit stored best, the line and Pause stay separate in [320px Light Mode](sprint-shots/c1227-320x568-stress.png) and [390px portrait](sprint-shots/c1227-390x844-stress.png).
- Regression: targeted 7/7, including a distance record with a higher saved score and tie precedence. Latest exact native 107/107 at 05:44:25 SGT (cycle 1226). No scoring, UI layout, or gameplay mechanics changed.

### Cycle 1228 (Dec 20) - name two live records without repeating the live numbers (acfa501f)
- What: When the live run beats both saved records, the HUD names score and distance separately instead of repeating the numbers already above. Tying the displayed distance still says only that the score record was beaten.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1228-320x568-before.png) / [after](sprint-shots/c1228-320x568-after.png), [Classic portrait before](sprint-shots/c1228-390x844-before.png) / [after](sprint-shots/c1228-390x844-after.png), and [landscape Chase before](sprint-shots/c1228-844x390-before.png) / [after](sprint-shots/c1228-844x390-after.png). Both live numbers stay visible, the named records fit, and Pause stays clear.
- Regression: targeted 7/7, including two broken records, a shorter score record and a fractional distance tie. Latest exact native 107/107 at 05:44:25 SGT (cycle 1226). No score saving or gameplay mechanics changed.

### Cycle 1229 (Dec 20) - show one treat consistently during a run (44ede324)
- What: The live counter and the Classic, Chill, Rush and Chase pause totals now say "1 treat" instead of "1 treats". Zero and larger counts still use the plural. The Daily pause already used the singular.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1229-320x568-before.png) / [after](sprint-shots/c1229-320x568-after.png), [Daily portrait before](sprint-shots/c1229-390x844-before.png) / [after](sprint-shots/c1229-390x844-after.png), and [landscape Chase before](sprint-shots/c1229-844x390-before.png) / [after](sprint-shots/c1229-844x390-after.png). The shorter counter stays on the same line. The [Classic pause before](sprint-shots/c1229-320x568-before-pause.png) / [after](sprint-shots/c1229-320x568-after-pause.png) and [Chase pause before](sprint-shots/c1229-844x390-before-pause.png) / [after](sprint-shots/c1229-844x390-after-pause.png) preserve the full goal and totals.
- Regression: targeted 7/7, including zero, one and two treats in both counters. Latest exact native 107/107 at 05:44:25 SGT (cycle 1226). Treat totals and pickup rules did not change.

### Cycle 1230 (Dec 20) - keep the last heart visible in Story and Mission (6ea31d61)
- What: The live Story and Mission HUD says "Last heart" when down to one, so the warning remains after the hit and works with sound off. The safe finale, health totals and all existing damage cues are unchanged.
- Verdict: improved. Inspected [320px Silver Dunes in Light Mode before](sprint-shots/c1230-320x568-before.png) / [after](sprint-shots/c1230-320x568-after.png), [portrait Shadow Comet before](sprint-shots/c1230-390x844-before.png) / [after](sprint-shots/c1230-390x844-after.png), and [landscape Mission before](sprint-shots/c1230-844x390-before.png) / [after](sprint-shots/c1230-844x390-after.png). It fits in the current row with the bridge or mochi count and does not move the shadow distance.
- Regression: exact native 107/107 (20/20, 26/26, 31/31 and 30/30; logs match the exact root inventory) at 06:25:25 SGT. Includes Story's transition from two hearts to one and both Mission counter layouts. No damage or difficulty changes.

### Cycle 1231 (Dec 20) - call out the last heart in Chase (4c3ecb0f)
- What: Chase now names the last heart beside the score. The lower row still gives the shadow gap and its separate danger warning, so the player can distinguish health from how close the shadow is.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1231-320x568-before.png) / [after](sprint-shots/c1231-320x568-after.png), [portrait before](sprint-shots/c1231-390x844-before.png) / [after](sprint-shots/c1231-390x844-after.png), and [landscape before](sprint-shots/c1231-844x390-before.png) / [after](sprint-shots/c1231-844x390-after.png). At 9,910 points with a 5.7m gap, both warnings fit in their original rows and the panel stays clear of Pause.
- Regression: targeted 7/7, covering the safe three-heart and close one-heart cases. Latest exact native 107/107 at 06:25:25 SGT (cycle 1230). No damage, pursuit, score, or warning thresholds changed.

### Cycle 1232 (Dec 20) - name the remaining dew on Meadow's pause card (754ddbd2)
- What: The pause card names one or two dew drops left for the launch pad instead of making the player subtract from six. Earlier in the run, it still shows the collected total and target. The live counter already names the shortfall near the end.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1232-320x568-before.png) / [after](sprint-shots/c1232-320x568-after.png), [portrait before](sprint-shots/c1232-390x844-before.png) / [after](sprint-shots/c1232-390x844-after.png), and [landscape swipe before](sprint-shots/c1232-844x390-before.png) / [after](sprint-shots/c1232-844x390-after.png). One and two drops each fit in one line with time, and Resume stays clear.
- Regression: targeted 7/7, verifying the earlier fraction, singular and plural shortfalls, and unchanged progress after resuming. Latest exact native 107/107 at 06:25:25 SGT (cycle 1230). No pickup or launch pad rules changed.

### Cycle 1233 (Dec 20) - confirm when a shield is spent on an ordinary hit (b9accd1d)
- What: The normal shield save now says "HIT BLOCKED · SHIELD USED" so the player knows both why the hit did not hurt and that the next hit is no longer covered. The ring and bolt keep their existing specific names.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1233-320x568-before.png) / [after](sprint-shots/c1233-320x568-after.png), [Daily portrait before](sprint-shots/c1233-390x844-before.png) / [after](sprint-shots/c1233-390x844-after.png), and [landscape Chase before](sprint-shots/c1233-844x390-before.png) / [after](sprint-shots/c1233-844x390-after.png) after calling the regular hit path with a shield. Both versions consumed the shield and left hearts unchanged; the new line fits without displacing the objective.
- Regression: targeted 7/7, including ordinary shield saves, Guardian bolts and eclipse rings. Latest exact native 107/107 at 06:25:25 SGT (cycle 1230). No timing, damage, protection, or audio changed.

### Cycle 1234 (Dec 20) - explain the magnet goal from the first treat (8b7a3d86)
- What: With one treat collected in the active chain, the live and paused status name the two treats still needed for a magnet instead of showing only a fraction. The timer, shield text and one-treat-left cue stay in place.
- Verdict: improved. Inspected [320px Classic Light Mode before](sprint-shots/c1234-320x568-before.png) / [after](sprint-shots/c1234-320x568-after.png), [shielded Classic portrait before](sprint-shots/c1234-390x844-before.png) / [after](sprint-shots/c1234-390x844-after.png) and [shielded landscape Chase before](sprint-shots/c1234-844x390-before.png) / [after](sprint-shots/c1234-844x390-after.png). The live line stays above the timer bar and the goal below. The [Classic pause before](sprint-shots/c1234-320x568-before-pause.png) / [after](sprint-shots/c1234-320x568-after-pause.png) and [Chase pause before](sprint-shots/c1234-844x390-before-pause.png) / [after](sprint-shots/c1234-844x390-after-pause.png) keep the same rows.
- Regression: targeted 7/7 including the shielded first link, matching pause wording and unchanged last link. Latest exact native 107/107 at 06:25:25 SGT (cycle 1230). No pickup, chain, magnet or countdown rules changed.

### Cycle 1235 (Dec 20) - give automatic bridge crossings a time remaining (5afd776f)
- What: Automatic bridge crossings show rounded-up seconds remaining in play and on Pause instead of an abstract percent. The progress bar, named next chapter and no-input advice remain. The playable Sea crossing is still distinct and keeps its regular progress label.
- Verdict: improved. Inspected [320px Meadow Light Mode before](sprint-shots/c1235-320x568-before.png) / [after](sprint-shots/c1235-320x568-after.png), [Meadow portrait before](sprint-shots/c1235-390x844-before.png) / [after](sprint-shots/c1235-390x844-after.png), and [landscape Grove before](sprint-shots/c1235-844x390-before.png) / [after](sprint-shots/c1235-844x390-after.png). The countdown fits over the same bar. On the [Meadow pause before](sprint-shots/c1235-320x568-before-pause.png) / [after](sprint-shots/c1235-320x568-after-pause.png) and [Grove pause before](sprint-shots/c1235-844x390-before-pause.png) / [after](sprint-shots/c1235-844x390-after-pause.png), the chapter and Resume advice remain clear.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match every root suite) at 07:15:39 SGT. The bridge suite checks halfway and final-second labels, pause freeze and the unchanged Sea label. No duration, input, story advancement or reward rules changed.

### Cycle 1236 (Dec 20) - restore bridge guidance when a run resumes (c7893ca1)
- What: Resuming an automatic Story crossing restores its original bridge-piece explanation instead of leaving the banner empty. The playable Sea crossing restores the shorter, actionable reminder that the center lane is clear.
- Verdict: improved. Inspected [320px Meadow Light Mode before](sprint-shots/c1236-320x568-before.png) / [after](sprint-shots/c1236-320x568-after.png), [Grove portrait before](sprint-shots/c1236-390x844-before.png) / [after](sprint-shots/c1236-390x844-after.png), and [landscape Sea before](sprint-shots/c1236-844x390-before.png) / [after](sprint-shots/c1236-844x390-after.png) one frame after Pause and Resume. The original countdown or progress bar remains visible, and the shorter Sea hint leaves the approaching arch cue clear.
- Regression: targeted 7/7, including restored Meadow and Sea text and unchanged paused hazards, inputs and crossing completion. Latest exact native 107/107 at 07:15:39 SGT (cycle 1235). No movement, hazards or crossing timing changed.

### Cycle 1237 (Dec 20) - keep the finished pickup goal off the automatic crossing (0e5ec28f)
- What: A quick last dew pickup could leave "ONE MORE DEW!" throughout the already-started crossing. Automatic Story crossings now show their existing story quote instead of stale pre-crossing pickup text. The playable Sea crossing keeps ordinary hazard and pickup feedback.
- Verdict: improved. Inspected [320px Meadow Light Mode before](sprint-shots/c1237-320x568-before.png) / [after](sprint-shots/c1237-320x568-after.png), [portrait before](sprint-shots/c1237-390x844-before.png) / [after](sprint-shots/c1237-390x844-after.png), and [landscape before](sprint-shots/c1237-844x390-before.png) / [after](sprint-shots/c1237-844x390-after.png). The story text, launch pad explanation and countdown fit in separate rows rather than showing contradictory instructions.
- Regression: targeted 7/7, including accepting the Meadow item with old pickup feedback still active. Latest exact native 107/107 at 07:15:39 SGT (cycle 1235). No pickups, crossing timings or control rules changed.

### Cycle 1238 (Dec 20) - show the first Daily streak opportunity (e06ef692)
- What: After a first clear yesterday, the opening and live Daily HUD name the two-day streak the player can earn by clearing 300m today. A gap, a clear already earned today, and longer streaks keep their existing behavior.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1238-320x568-before.png) / [after](sprint-shots/c1238-320x568-after.png), [portrait before](sprint-shots/c1238-390x844-before.png) / [after](sprint-shots/c1238-390x844-after.png), and [landscape swipe before](sprint-shots/c1238-844x390-before.png) / [after](sprint-shots/c1238-844x390-after.png). The distance is still explicit, and both opening control tips and the dated distance bar stay in place.
- Regression: targeted 7/7, including the one-day setup, a missed day, a seven-day streak and saved state retention. Latest exact native 107/107 at 07:15:39 SGT (cycle 1235). No reset, scoring, streak or route rules changed.

### Cycle 1239 (Dec 20) - confirm a completed Daily replay keeps the streak (624abf0a)
- What: The completed replay tells players that today's clear and their existing streak were kept. The score comparison is on its own line rather than implying the replay added another streak day. A first clear and one-day replay keep their existing wording.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1239-320x568-before.png) / [after](sprint-shots/c1239-320x568-after.png), [portrait before](sprint-shots/c1239-390x844-before.png) / [after](sprint-shots/c1239-390x844-after.png), and [landscape matched best before](sprint-shots/c1239-844x390-before.png) / [after](sprint-shots/c1239-844x390-after.png). The shorter score line and streak outcome fit on separate lines above Replay Daily.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match every root suite) at 08:05:23 SGT, including a real five-day replay clear that leaves the stored score and streak unchanged. No recording or streak rules changed.

### Cycle 1240 (Dec 20) - show a first Daily streak is still possible after a miss (c1fd64d1)
- What: If yesterday was the first clear, missing today's goal now says the two-day streak is still possible on a retry. The result keeps the distance shortfall and the route's midnight note. A missed calendar day does not get the streak prompt.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1240-320x568-before.png) / [after](sprint-shots/c1240-320x568-after.png), [portrait before](sprint-shots/c1240-390x844-before.png) / [after](sprint-shots/c1240-390x844-after.png), and [landscape swipe before](sprint-shots/c1240-844x390-before.png) / [after](sprint-shots/c1240-844x390-after.png) after the normal low-block hurt path. The streak cue fits on one line without moving Retry Daily or the dodge advice.
- Regression: targeted 7/7, including yesterday versus two days ago and unchanged saved streak and date after a miss. Latest exact native 107/107 at 08:05:23 SGT (cycle 1239). No scoring, persistence or streak rules changed.

### Cycle 1241 (Dec 20) - explain the actual magnet countdown in How to Play (663c246c)
- What: The guide no longer tells players to look for an old CHAIN label. It says the HUD shows the treats left and the time to catch the next one, then explains the active magnet timer and how another chain awards bonus points.
- Verdict: improved. Inspected the scrolled guide in [320px Light Mode before](sprint-shots/c1241-320x568-before.png) / [after](sprint-shots/c1241-320x568-after.png), [portrait before](sprint-shots/c1241-390x844-before.png) / [after](sprint-shots/c1241-390x844-after.png), and [landscape before](sprint-shots/c1241-844x390-before.png) / [after](sprint-shots/c1241-844x390-after.png). The whole instruction is readable in the same section, with the shield explanation below it.
- Regression: targeted 7/7, including guide copy, focus and scroll viewport, plus the live magnet status. Latest exact native 107/107 at 08:05:23 SGT (cycle 1239). Guide text only.

### Cycle 1242 (Dec 20) - explain the clear center lane in the Storm Sea guide (4253d436)
- What: How to Play now says the center lane is clear after the Tide Pearl. The advice to jump waves and slide under arches applies to the side lanes rather than implying everyone has to dodge on the crossing.
- Verdict: improved. Inspected the Story section in [320px Light Mode before](sprint-shots/c1242-320x568-before.png) / [after](sprint-shots/c1242-320x568-after.png), [portrait before](sprint-shots/c1242-390x844-before.png) / [after](sprint-shots/c1242-390x844-after.png), and [landscape before](sprint-shots/c1242-844x390-before.png) / [after](sprint-shots/c1242-844x390-after.png). The paragraph uses one extra line and remains clear of the following Story Saves heading.
- Regression: targeted 7/7, including the guide and the playable Pearl crossing's authored lane placement, successful crossing and fallible side lanes. Latest exact native 107/107 at 08:05:23 SGT (cycle 1239). Guide text only.

### Cycle 1243 (Dec 20) - keep the last-heart HUD legible through its red pulse (6fcca1e4)
- What: The full-motion red pulse keeps a lighter floor so the timer, score and goals remain legible in Story, Mission and Chase while the last-heart warning is visible. The pulse period and peak are unchanged. The static Light Mode and reduced-motion tint stay the same.
- Verdict: improved. Inspected [320px Light Mode control before](sprint-shots/c1243-320x568-before.png) / [after](sprint-shots/c1243-320x568-after.png), [Shadow Comet portrait before](sprint-shots/c1243-390x844-before.png) / [after](sprint-shots/c1243-390x844-after.png), and [landscape Mission before](sprint-shots/c1243-844x390-before.png) / [after](sprint-shots/c1243-844x390-after.png) at the darkest pulse point. Sampling the brightest glyph pixel against the lower-third luminance pixel within the same rectangular HUD patch measured 5.26:1 to 8.37:1 in portrait and 5.07:1 to 8.03:1 in landscape. This is a comparison of the staged frames, not a conformance result.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match every root suite) at 08:56:49 SGT. Feel tests check the tint floor, unchanged peak and static reduced-motion tint. No health or damage rules changed.

### Cycle 1244 (Dec 20) - clear the damage warning during safe starlight (d8cae185)
- What: Story and Mission stop tinting the HUD red at one heart after the Guardian is calmed. The actual heart total remains visible. The warning stays during the fight, but no longer suggests the harmless bonus round is dangerous.
- Verdict: improved. Inspected [320px Palace Light Mode before](sprint-shots/c1244-320x568-before.png) / [after](sprint-shots/c1244-320x568-after.png), [Palace portrait before](sprint-shots/c1244-390x844-before.png) / [after](sprint-shots/c1244-390x844-after.png), and [landscape Mission before](sprint-shots/c1244-844x390-before.png) / [after](sprint-shots/c1244-844x390-after.png). With one heart, the same bonus instruction and counters remain and the HUD returns to its normal color.
- Regression: targeted 7/7 including the real Story finale, no damage from missing stars, and the live fight warning. Latest exact native 107/107 at 08:56:49 SGT (cycle 1243). No attack, health, star or scoring rules changed.

### Cycle 1245 (Dec 20) - say that missing stars in the finale is safe (ac356862)
- What: In the live finale, the first cue now says that missing stars is safe and still tells players how to catch them. The tally and bonus points take over after a catch as before.
- Verdict: improved. Inspected [320px Palace Light Mode before](sprint-shots/c1245-320x568-before.png) / [after](sprint-shots/c1245-320x568-after.png), [Palace portrait before](sprint-shots/c1245-390x844-before.png) / [after](sprint-shots/c1245-390x844-after.png), and [landscape Mission before](sprint-shots/c1245-844x390-before.png) / [after](sprint-shots/c1245-844x390-after.png). The clarification fits the same single line above the falling stars, without adding a banner or moving controls.
- Regression: targeted 7/7 including both finale entry labels, the catch tally and a safe miss. Latest exact native 107/107 at 08:56:49 SGT (cycle 1243). No star timing, hit rules or bonus points changed.

### Cycle 1246 (Dec 20) - list where the HUD already uses smaller text (d74b1cb4)
- What: Settings and How to Play now explain why toggling smaller run stats may not change the HUD in Chase, Shadow Comet or Guardian fights. These scenes already use the smaller font. The counters themselves don't change.
- Verdict: improved. Inspected Settings in [320px Light Mode before](sprint-shots/c1246-320x568-before.png) / [after](sprint-shots/c1246-320x568-after.png), [portrait before](sprint-shots/c1246-390x844-before.png) / [after](sprint-shots/c1246-390x844-after.png), and [landscape before](sprint-shots/c1246-844x390-before.png) / [after](sprint-shots/c1246-844x390-after.png), plus the matching [Light Mode](sprint-shots/c1246-320x568-after-help.png), [portrait](sprint-shots/c1246-390x844-after-help.png) and [landscape](sprint-shots/c1246-844x390-after-help.png) guide views. Both notes fit in their current sections without moving the toggles.
- Regression: targeted 7/7 for help, comfort, portrait, pause, Shadow and Guardian HUD behavior. Latest exact native 107/107 at 08:56:49 SGT (cycle 1243). Font sizes and settings behavior unchanged.

### Cycle 1247 (Dec 20) - keep dense HUDs compact when applying settings (78ef5fb0)
- What: Applying a setting while a run was open could enlarge a dense HUD from 14 to 17 before the next live update. Settings now use the same dense-layout decision as the live HUD. Ordinary modes still honor the smaller-font switch.
- Verdict: improved. Inspected [320px Chase Light Mode before](sprint-shots/c1247-320x568-before.png) / [after](sprint-shots/c1247-320x568-after.png), [Shadow Comet portrait before](sprint-shots/c1247-390x844-before.png) / [after](sprint-shots/c1247-390x844-after.png), and [landscape Mission before](sprint-shots/c1247-844x390-before.png) / [after](sprint-shots/c1247-844x390-after.png), immediately after applying a change to the opening-hints option. The font now stays at 14 and the Shadow line no longer touches the story feedback. All counters and Pause remain visible.
- Regression: targeted 7/7, with telemetry covering dense and ordinary HUDs after options are applied at four window sizes. Latest exact native 107/107 at 08:56:49 SGT (cycle 1243). Setting behavior and gameplay unchanged.

### Cycle 1248 (Dec 20) - restore regular-size run stats in the finale (0edc7169)
- What: After the Guardian health row goes away, Story and Mission return the remaining stats to the ordinary 17px size. Players who selected Smaller run stats text still get 14px. The denser four-row combat HUD remains compact.
- Verdict: improved. Inspected [320px Palace Light Mode before](sprint-shots/c1248-320x568-before.png) / [after](sprint-shots/c1248-320x568-after.png), [Palace portrait before](sprint-shots/c1248-390x844-before.png) / [after](sprint-shots/c1248-390x844-after.png), and [landscape Mission before](sprint-shots/c1248-844x390-before.png) / [after](sprint-shots/c1248-844x390-after.png). The same three rows are easier to read at the normal size, with room for Pause and the star-catching cue.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; logs match every root suite) at 09:46:40 SGT. The finale test checks both text sizes, HUD telemetry checks the combat size, and no finale mechanics changed.

### Cycle 1249 (Dec 20) - keep stale damage notices out of the safe finale (f63dc222)
- What: If a bolt or ring just hit, the damage notice no longer carries into the safe star round after the final Guardian hit. Combat feedback still shows during the fight, the heart loss is still in the HUD, and a live record or star catch keeps its own feedback.
- Verdict: improved. Inspected [320px Palace Light Mode before](sprint-shots/c1249-320x568-before.png) / [after](sprint-shots/c1249-320x568-after.png), [Palace portrait before](sprint-shots/c1249-390x844-before.png) / [after](sprint-shots/c1249-390x844-after.png), and [landscape Mission before](sprint-shots/c1249-844x390-before.png) / [after](sprint-shots/c1249-844x390-after.png) after real bolt/ring damage followed by the final transition. The safe catch cue and undisturbed remaining heart now agree.
- Regression: targeted 7/7 including a real Story fight won with live bolt damage feedback, star scoring and the original in-fight attack labels. Latest exact native 107/107 at 09:46:40 SGT (cycle 1248). No health, damage or scoring rules changed.

### Cycle 1250 (Dec 20) - name both safe lane moves for a center bolt (9cbd8dee)
- What: If the Guardian targets the lane the player occupies in the center, the warning says left/right or jump instead of a generic "move." The outer lanes still name only the valid direction, and a player already out of the path still sees "stay clear."
- Verdict: improved. Inspected [320px Palace Light Mode before](sprint-shots/c1250-320x568-before.png) / [after](sprint-shots/c1250-320x568-after.png), [Palace portrait before](sprint-shots/c1250-390x844-before.png) / [after](sprint-shots/c1250-390x844-after.png), and [landscape swipe in flight before](sprint-shots/c1250-844x390-before.png) / [after](sprint-shots/c1250-844x390-after.png). The directions fit on the same line. [Button pause before](sprint-shots/c1250-320x568-before-pause.png) / [after](sprint-shots/c1250-320x568-after-pause.png) now names the same choices; [swipe pause](sprint-shots/c1250-844x390-after-pause.png) retains the specific gesture.
- Regression: targeted 7/7 for aiming, released bolts, outer lanes, paused controls and rings. Latest exact native 107/107 at 09:46:40 SGT (cycle 1248). No attack timing, inputs or damage changed.

### Cycle 1251 (Dec 20) - name the Guardian lane between Palace attacks (dcc174ac)
- What: In the quiet part of a closed shield window, the Palace HUD now names the lane to line up in, or confirms that the player is lined up. Live bolt and ring warnings still take priority. Mission already had the directional cue.
- Verdict: improved. Inspected [320px Light Mode, Guardian left, before](sprint-shots/c1251-320x568-before.png) / [after](sprint-shots/c1251-320x568-after.png), [portrait aligned before](sprint-shots/c1251-390x844-before.png) / [after](sprint-shots/c1251-390x844-after.png), and [landscape Guardian right before](sprint-shots/c1251-844x390-before.png) / [after](sprint-shots/c1251-844x390-after.png). In all three staged closed windows, the cue fits on its original line and still says the shield is closed.
- Regression: targeted 7/7 covering off-lane and aligned text, real aimed bolts, open shield and ring behavior. Latest exact native 107/107 at 09:46:40 SGT (cycle 1248). No movement, attacks, damage or firing rules changed.

### Cycle 1252 (Dec 20) - name the safe firing lane during a passing Palace bolt (88734eca)
- Count correction (cycle 1258): exclude this tag from the validated Dec 20 count. The rendered center bolt was actually between the two outer lanes. The early prompt was not safe in the exact scenario used to validate it. Cycle 1258 repairs it while preserving the guidance on genuinely clear paths.
- What: If the shield is open and a passing bolt is in neither the player's lane nor the Guardian's lane, Palace now tells the player which way to move before firing. It keeps the separate bolt location warning and still prioritizes dodging or waiting when the bolt blocks either lane.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1252-320x568-before.png) / [after](sprint-shots/c1252-320x568-after.png), [final-hit portrait before](sprint-shots/c1252-390x844-before.png) / [after](sprint-shots/c1252-390x844-after.png), and [landscape swipe before](sprint-shots/c1252-844x390-before.png) / [after](sprint-shots/c1252-844x390-after.png) with a real in-flight center bolt and staged Guardian lanes. The firing direction fits on the same row at all three sizes. The bolt warning is unchanged.
- Regression: targeted 7/7, including an actual released bolt, the last-hit cue, dodge priority, the two-hit cap and unaffected Mission guidance. Latest exact native 107/107 at 09:46:40 SGT (cycle 1248). No movement, attack, hit or firing rules changed.

### Cycle 1253 (Dec 20) - keep the safe firing cue visible when pausing mid-bolt (edfe4367)
- Evidence correction (cycle 1258): the two portrait move cues crossed the center bolt, so they do not prove safer guidance. The landscape lined-up firing cue was valid and remains. Cycle 1258 corrects the crossing cases.
- What: When a bolt in a different lane is out of the player's path and the shield is open, Pause now keeps both the bolt notice and the safe next action. That can be moving to a named lane or firing now. A bolt in the player's lane or in the firing lane keeps the original dodge/wait cues, and the added cue stays off when the two-hit limit is reached.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1253-320x568-before.png) / [after](sprint-shots/c1253-320x568-after.png), [final-hit portrait before](sprint-shots/c1253-390x844-before.png) / [after](sprint-shots/c1253-390x844-after.png), and [landscape swipe before](sprint-shots/c1253-844x390-before.png) / [after](sprint-shots/c1253-844x390-after.png) with a real in-flight center bolt. The extra cue fits above Resume without moving the buttons.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; PASS logs match every root suite) at 10:36:36 SGT. Includes real flight with an off-lane final hit and a lined-up shot. No movement, attack, hit or firing rules changed.

### Cycle 1254 (Dec 20) - name the swipe gesture before the eclipse ring launches (75bff256)
- What: While an eclipse ring charges, Story and Mission now tell swipe players to wait, then swipe up. Button players still see jump. Pause gives the same advice, and How to Play describes both control choices while keeping the timing and all-lanes warning.
- Verdict: improved. Inspected [320px swipe Story before](sprint-shots/c1254-320x568-before.png) / [after](sprint-shots/c1254-320x568-after.png), [portrait button control before](sprint-shots/c1254-390x844-before.png) / [after](sprint-shots/c1254-390x844-after.png), and [landscape swipe Mission before](sprint-shots/c1254-844x390-before.png) / [after](sprint-shots/c1254-844x390-after.png), plus [Pause](sprint-shots/c1254-320x568-after-pause.png) and [Help](sprint-shots/c1254-320x568-after-help.png) at all three sizes. Live swipe text fits on its current row and the paused line fits above Resume.
- Regression: targeted 7/7, including both input modes during ring charge and approach, pause freeze, help, jump clears and ring collisions. Latest exact native 107/107 at 10:36:36 SGT (cycle 1253). No ring timing, damage or inputs changed.

### Cycle 1255 (Dec 20) - explain the Guardian shield cues in both fights (d2796684)
- What: The How to Play guide now says LINE UP names the lane during both Guardian fights. It pairs FIRE NOW with the actual key and button and explains what to do when WAIT FOR OPENING appears after two hits.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1255-320x568-before.png) / [after](sprint-shots/c1255-320x568-after.png), [portrait before](sprint-shots/c1255-390x844-before.png) / [after](sprint-shots/c1255-390x844-after.png), and [landscape before](sprint-shots/c1255-844x390-before.png) / [after](sprint-shots/c1255-844x390-after.png). The paragraph takes the same number of lines at all three sizes. The rest of the guide is unchanged.
- Regression: targeted 5/5 for guide layout, Guardian guidance and ring behavior; guide test now checks the displayed wording instead of the stale wording. Latest exact native 107/107 at 10:36:36 SGT (cycle 1253). No fight rules changed.

### Cycle 1256 (Dec 20) - say where to line up after missing the Guardian (44a268f4)
- What: A missed shot during an open shield now names the lane to line up in, or says the player is lined up now if they moved before the shot reached the Guardian. It no longer contradicts FIRE NOW after a player has corrected their position. Closed-shield and two-hit feedback keep their own messages.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1256-320x568-before.png) / [after](sprint-shots/c1256-320x568-after.png), [portrait with a lane move before impact](sprint-shots/c1256-390x844-before.png) / [after](sprint-shots/c1256-390x844-after.png), and [landscape Mission before](sprint-shots/c1256-844x390-before.png) / [after](sprint-shots/c1256-844x390-after.png). In each rendered miss, the shot was consumed normally, the Guardian lost no health, and the explanation fits on the original line.
- Regression: targeted 5/5 including real misses before and after lane correction, no hit or health changes on those misses, the two-hit limit and a successful finale. Latest exact native 107/107 at 10:36:36 SGT (cycle 1253). No shot, health or timing rules changed.

### Cycle 1257 (Dec 20) - keep closed-shield alignment cues around a passing bolt (942a1a8b)
- What: When a closed-shield bolt is already passing in a different lane, Palace names the safe lane to line up in or confirms alignment. It still says to wait if lining up would enter or cross the bolt's lane, and keeps the dodge cue if the player is already in the bolt's lane.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1257-320x568-before.png) / [after](sprint-shots/c1257-320x568-after.png), [aligned portrait before](sprint-shots/c1257-390x844-before.png) / [after](sprint-shots/c1257-390x844-after.png), and [blocked landscape control before](sprint-shots/c1257-844x390-before.png) / [after](sprint-shots/c1257-844x390-after.png) with real released bolts. The alignment cue fits on the same line without hiding the bolt's location or the closed shield.
- Regression: targeted 5/5 including dodging, both safe directions, alignment and waiting on a blocked lane or crossing. Latest exact native 107/107 at 10:36:36 SGT (cycle 1253). No attack, movement, shield or timing rules changed.

### Cycle 1258 (Dec 20) - wait when a passing bolt blocks the firing route (d16b2ef5)
- What: An open shield no longer prompts a move through a live bolt lane. Story says to line up after the bolt in play and on Pause; the miss explanation also waits rather than giving a conflicting move cue. If the bolt is in neither the required lane nor the route to it, the immediate firing guidance stays.
- Verdict: improved. Inspected [320px blocked before](sprint-shots/c1258-320x568-before.png) / [after](sprint-shots/c1258-320x568-after.png), [portrait final hit before](sprint-shots/c1258-390x844-before.png) / [after](sprint-shots/c1258-390x844-after.png), and [landscape clear route before](sprint-shots/c1258-844x390-before.png) / [after](sprint-shots/c1258-844x390-after.png), plus their matching Pause renders. The crossing instruction is replaced by a wait cue with the bolt location preserved. The clear control is unchanged.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; PASS logs match every root suite) at 11:27:32 SGT. The missed-shot test uses a shot staged at its real endpoint while the bolt is still live, so the simultaneous state is checked rather than letting the bolt pass first. No movement, attack, shield or hit rules changed.

### Cycle 1259 (Dec 20) - show the time left in the paused starlight round (074b004f)
- What: The starlight Pause card now shows the seconds of bonus play left instead of repeating the elapsed run time already on the HUD. The star tally and reminder that misses are safe stay the same. Nothing counts down while paused.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1259-320x568-before.png) / [after](sprint-shots/c1259-320x568-after.png), [Palace portrait before](sprint-shots/c1259-390x844-before.png) / [after](sprint-shots/c1259-390x844-after.png), and [landscape Mission before](sprint-shots/c1259-844x390-before.png) / [after](sprint-shots/c1259-844x390-after.png). The seeded pairs show 5, 4 and 2 seconds left with matching catches in each pair and no extra line.
- Regression: targeted 5/5 for the actual finale, timer and text freeze on Pause, catch points and the harmless miss. Latest exact native 107/107 at 11:27:32 SGT (cycle 1258). No spawn, bonus, or duration rules changed.

### Cycle 1260 (Dec 20) - offer a replay after a Mission clear (2aea5169)
- What: A completed Mission says REPLAY MISSION, even with no bonus stars. A failed Mission still says RETRY MISSION. The button still starts from the mochi phase and does not rewrite the just-recorded clear.
- Verdict: improved. Inspected [320px Light Mode clear before](sprint-shots/c1260-320x568-before.png) / [after](sprint-shots/c1260-320x568-after.png), [portrait failure control before](sprint-shots/c1260-390x844-before.png) / [after](sprint-shots/c1260-390x844-after.png), and [landscape clear with bonus stars before](sprint-shots/c1260-844x390-before.png) / [after](sprint-shots/c1260-844x390-after.png). The new label fits the same button and the failure control is unchanged.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; PASS logs match every root suite) at 11:53:01 SGT. The matrix previously used RETRY as a proxy for success even though the same label showed after a defeat; it now checks the actual result of each pinned run, including one delayed-profile failure. The starlight suite presses REPLAY and checks phase reset and unchanged history. No success criteria, score or run behavior changed.

### Cycle 1261 (Dec 20) - explain where Mission replay and retry both start (aefa7c2e)
- What: How to Play explains that a clear gives REPLAY MISSION, a defeat gives RETRY MISSION, and both take the player back to the mochi phase. That removes the implication that a replay takes them back to the Guardian or the bonus round.
- Verdict: improved. Inspected [320px Light Mode before](sprint-shots/c1261-320x568-before.png) / [after](sprint-shots/c1261-320x568-after.png), [portrait before](sprint-shots/c1261-390x844-before.png) / [after](sprint-shots/c1261-390x844-after.png), and [landscape before](sprint-shots/c1261-844x390-before.png) / [after](sprint-shots/c1261-844x390-after.png). The new lines fit inside the scrollable help at all three sizes.
- Regression: targeted 5/5 for Help layout and text, real Mission results, the replay action and the failure control. Latest exact native 107/107 at 11:53:01 SGT (cycle 1260). No game or restart rules changed.

### Cycle 1262 (Dec 20) - say how far short a failed frost crossing ended (89a8d8d3)
- What: When a Mission ends on the Frost Moon, the results name the crossing and how many seconds short the player was. The tip for the specific obstacle is on its own line. The old "seconds left" sat beside the tip without saying what the time referred to.
- Verdict: improved. Inspected [320px Light Mode arch before](sprint-shots/c1262-320x568-before.png) / [after](sprint-shots/c1262-320x568-after.png), [portrait low block before](sprint-shots/c1262-390x844-before.png) / [after](sprint-shots/c1262-390x844-after.png), and [landscape swipe arch before](sprint-shots/c1262-844x390-before.png) / [after](sprint-shots/c1262-844x390-after.png). The added line leaves the visible results and Retry button readable at all three sizes. The stage times and real failure branch were exercised in controlled fixtures.
- Regression: targeted 5/5, including 1s, 7s and 18s crossing results, both control modes, and unchanged retry and stored outcomes. Latest exact native 107/107 at 11:53:01 SGT (cycle 1260). No timing, scoring or health rules changed.

### Cycle 1263 (Dec 20) - confirm the final mochi and next phase when paused (23d03731)
- What: Pausing directly after collecting the sixth mochi now confirms all six were found and says the Frost Crossing starts on resume. The old panel still told the player to gather mochi and showed zero left. Pausing even one pickup short keeps the current goal and hazard tip.
- Verdict: improved. Inspected [320px Light Mode final pickup before](sprint-shots/c1263-320x568-before.png) / [after](sprint-shots/c1263-320x568-after.png), [portrait one-short control before](sprint-shots/c1263-390x844-before.png) / [after](sprint-shots/c1263-390x844-after.png), and [landscape swipe final pickup before](sprint-shots/c1263-844x390-before.png) / [after](sprint-shots/c1263-844x390-after.png). All use a collected orb. The new card is one line shorter and leaves Resume visible.
- Regression: targeted 5/5 including live sixth pickup, paused time and phase staying frozen, the normal phase change after Resume, and unchanged one-short guidance and discard. Latest exact native 107/107 at 11:53:01 SGT (cycle 1260). No collectible, pause or phase rules changed.

### Cycle 1264 (Dec 20) - name the current Mission phase in the HUD (f43b4c55)
- What: The HUD names Mochi, Frost or Guardian beside the phase number, then switches to Starlight for the safe bonus round. The same counter rows stay below it. Players no longer need to remember what the phase number means after opening hints disappear.
- Verdict: improved. Inspected before/after frames of all four states at all three sizes, including [320px Light Mode Frost before](sprint-shots/c1264-320x568-before-frost.png) / [after](sprint-shots/c1264-320x568-after-frost.png), [portrait Starlight before](sprint-shots/c1264-390x844-before-starlight.png) / [after](sprint-shots/c1264-390x844-after-starlight.png), and [landscape Guardian before](sprint-shots/c1264-844x390-before-guardian.png) / [after](sprint-shots/c1264-844x390-after-guardian.png). Each name fits on a single line, with a measured minimum HUD-to-Pause horizontal gap of 44 viewport units in the captured states.
- Regression: targeted 5/5 for the rendered HUD states, real Frost and Guardian transitions, starlight, and Pause and portrait layout. Latest exact native 107/107 at 11:53:01 SGT (cycle 1260). No phase, scoring or timing rules changed.

### Cycle 1265 (Dec 20) - warn when the Guardian will wake just after resuming (05a33a07)
- What: Pause in the final three seconds of the Frost Crossing now says the Guardian wakes after that much resumed play. The earlier survival goal and the control tips stay in place.
- Verdict: improved. Inspected [320px Light Mode at 2s before](sprint-shots/c1265-320x568-before.png) / [after](sprint-shots/c1265-320x568-after.png), [portrait at 7s before](sprint-shots/c1265-390x844-before.png) / [after](sprint-shots/c1265-390x844-after.png) and [landscape swipe at 1s before](sprint-shots/c1265-844x390-before.png) / [after](sprint-shots/c1265-844x390-after.png). The near-wake warning fits on the same line, and the 7s control is unchanged.
- Regression: exact native 107/107 (20/20, 26/26, 31/31, 30/30; PASS verdicts and fresh log filenames match every root suite) at 12:38:00 SGT. Pause coverage checks the 4s versus 3s boundary, both control styles, and frozen game time. No timer, movement or fight rules changed.
