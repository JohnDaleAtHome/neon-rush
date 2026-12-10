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
