extends SceneTree
# Step 72 probe: shadow_gap catch-up math in chase mode and story L4.
# Mechanics under test (main.gd):
#   gap starts 20, decays 1.1/s in chase and story L4, catch at <= 2.5.
#   orb pickup +1.4 (cap 28); hazard hit -4.5 (chase/L4 only); story catch -> checkpoint retry resets gap to 20.
# Scenarios:
#   A: chase, no input -> time-to-catch and hits taken before the catch.
#   B: chase, orb-bot 120s -> min gap, catches, hits, orbs (is perfect play sustainable).
#   C: story L4, orb-bot 120s -> catches trigger RETRY CHECKPOINT; verify gap resets to 20 on retry.
#   D: chase, orb-bot, gap forced to 3.0 at t=5s -> does it recover; time to reach 10.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func lane_of(x):
 return clampi(int(round((x + 2.2) / 2.2)), 0, 2)
func boot(m, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = ["Moon Dew Vial","Silver Lantern"] # partial: no journey unlock
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99 # isolate gap math from heart-loss endings
func bot():
 # jump a collapsed bridge as it drops (drop happens 0.45s before it reaches the runner)
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "bridge" and item.get_meta("collapsed", false) and item.position.z >= -5.2 and item.position.z < 0.5 and g.height <= 0.01:
   g.input_action(0); return
 # jump low hazards in my lane
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "low" and item.position.z >= -3.0 and item.position.z <= -1.0 and lane_of(item.position.x) == g.lane and g.height <= 0.01:
   g.input_action(0); return
 # slide under beams in my lane
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "beam" and item.position.z >= -2.5 and item.position.z <= -0.5 and lane_of(item.position.x) == g.lane and g.height <= 0.01:
   g.input_action(2); return
 # steer toward nearest upcoming orb lane, unless a hazard already occupies it close by
 var best = null; var bestz = -1000.0
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "orb" and item.position.z < -1.0 and item.position.z > bestz:
   bestz = item.position.z; best = item
 if best:
  var tl = lane_of(best.position.x)
  var blocked = false
  for item in g.entities:
   if item.has_meta("kind") and item.get_meta("kind") in ["low","tall","beam"] and item.position.z >= -14.0 and item.position.z < 0.5 and lane_of(item.position.x) == tl:
    blocked = true
  if not blocked and tl != g.lane:
   g.input_action(1 if tl > g.lane else -1)
func sim(seconds, use_bot, force_gap_at = -1.0):
 var min_gap = 999.0; var catches = 0; var retries = 0; var recover_t = -1.0
 var start_collected = g.collected
 var hits = 0
 var last_hearts = g.hearts
 var first_catch_t = -1.0
 var t = 0.0
 var forced = false
 var steps = int(seconds * 60)
 for i in range(steps):
  if not g.running:
   # a beat is showing: catch (retry checkpoint / retry run) or hearts ending
   if g.shadow_gap <= 2.5:
    catches += 1
    if first_catch_t < 0: first_catch_t = t
   retries += 1
   if force_gap_at >= 0 and forced:
    break # recovery scenario: one catch ends the measurement
   g.on_action()
   last_hearts = g.hearts
   continue
  t += 1.0/60.0
  if force_gap_at >= 0 and not forced and g.elapsed > 3.0:
   # force only once, and only when an orb is 5-7m out (arrives in ~0.4-0.5s of
   # legal play; a starved run with no orb in flight is a design-intended catch)
   for item in g.entities:
    if item.has_meta("kind") and item.get_meta("kind") == "orb" and item.position.z < -5.0 and item.position.z > -7.0:
     g.shadow_gap = force_gap_at
     forced = true
  if use_bot: bot()
  g._process(1.0/60.0)
  if g.hearts < last_hearts: hits += last_hearts - g.hearts
  last_hearts = g.hearts
  if g.running:
   min_gap = minf(min_gap, g.shadow_gap)
   if force_gap_at >= 0 and forced and recover_t < 0 and g.shadow_gap >= 10.0:
    recover_t = t
 return {"min_gap": min_gap, "catches": catches, "retries": retries, "orbs": g.collected - start_collected, "hits": hits, "end_gap": g.shadow_gap, "elapsed": g.elapsed, "recover_t": recover_t, "running": g.running, "first_catch_t": first_catch_t, "t": t, "forced": forced}
func _init(): call_deferred("run")
func run():
 # A: no input, chase. Pure decay says catch at (20-2.5)/1.1 = 15.9s; hits only speed it up.
 await boot("chase")
 var a = sim(60, false)
 print("A chase no-input: first_catch_t=%.2f catches=%d hits=%d" % [a.first_catch_t, a.catches, a.hits])
 check("A catch happened", a.catches >= 1)
 check("A no-hit pure-decay would catch at 15.9s; hits only make it earlier", a.first_catch_t <= 16.5)
 # B: orb bot, chase, 120s. Orbs always spawn in the safe lane, 2 per 1.7s wave:
 # max gain 1.65/s vs decay 1.1/s -> sustainable; expect no catches, gap near cap.
 await boot("chase")
 var b = sim(120, true)
 print("B chase orb-bot 120s: min_gap=%.2f catches=%d hits=%d orbs=%d end_gap=%.2f" % [b.min_gap, b.catches, b.hits, b.orbs, b.end_gap])
 check("B no catches in 120s of orb play", b.catches == 0)
 check("B gap stayed above catch line with margin", b.min_gap > 2.5)
 # C: story L4, orb bot with NO orb collection skill (stay still): forces catches; retry must reset gap to 20.
 await boot("story", 4)
 var gap_after_retry = -1.0
 var c_catches = 0
 for i in range(int(120 * 60)):
  if not g.running:
   if g.shadow_gap <= 2.5: c_catches += 1
   g.on_action()
   gap_after_retry = g.shadow_gap
   if c_catches >= 2: break
   continue
  g._process(1.0/60.0)
 print("C story L4 no-input: catches=%d gap_after_retry=%.2f" % [c_catches, gap_after_retry])
 check("C catches occurred under no input", c_catches >= 1)
 check("C retry resets gap to 20", absf(gap_after_retry - 20.0) < 0.01)
 # D: point-of-no-return sweep. Force the gap to a set value while an orb is
 # 5-7m out (0.36-0.5s away at chase speed 14). Documents the recovery boundary:
 # below it a catch is sealed even with perfect orb play (tuning datum, not a defect).
 await boot("chase")
 var d30 = sim(60, true, 3.0)
 print("D forced 3.0 (orb 5-7m out): min_gap=%.2f caught=%d armed=%s" % [d30.min_gap, d30.catches, d30.forced])
 await boot("chase")
 var d35 = sim(60, true, 3.5)
 print("D forced 3.5 (orb 5-7m out): min_gap=%.2f caught=%d armed=%s" % [d35.min_gap, d35.catches, d35.forced])
 await boot("chase")
 var d40 = sim(60, true, 4.0)
 print("D forced 4.0 (orb 5-7m out): min_gap=%.2f caught=%d recover_t=%.2f armed=%s" % [d40.min_gap, d40.catches, d40.recover_t, d40.forced])
 await boot("chase")
 var d50 = sim(60, true, 5.0)
 print("D forced 5.0 (orb 5-7m out): min_gap=%.2f caught=%d recover_t=%.2f armed=%s" % [d50.min_gap, d50.catches, d50.recover_t, d50.forced])
 # Measured: with an orb 5-7m out (~0.4s), even a forced 3.0 recovers (dips to
 # ~2.56). The catch is only sealed when no orb is within ~(gap-2.5)/1.1 seconds
 # of flight, which a collecting player rarely reaches. Tuning datum, not a defect.
 check("D recovery from 3.0 with orb inbound (dips but stays above 2.5)", d30.catches == 0 and d30.min_gap > 2.5)
 check("D recovery from 5.0 regains 10m", d50.catches == 0 and d50.recover_t > 0)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
