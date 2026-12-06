extends SceneTree
# Step 67 probe: guardian aim telegraph accuracy (guardian_aim.gd unit + story L5 bolt lane/timing).
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func run():
 # ---- unit: guardian_aim.gd ----
 var A = preload("res://scripts/guardian_aim.gd").new()
 var e = A.step(0.016, true, 0, 1)
 check("u_warn_on_first_closed", e.event == "warn" and e.lane == 1)
 e = A.step(0.016, true, 0, 1)
 check("u_no_double_warn_same_window", e.event == "none")
 var t = 0.0
 var launched = -1
 while t < 1.2 and launched < 0:
  e = A.step(0.05, true, 0, 2) # player moved to lane 2 after warn
  if e.event == "launch": launched = e.lane
  t += 0.05
 check("u_launch_after_warning_seconds", absf(t - 0.05 - 1.0) < 0.051)
 check("u_lane_locked_at_warn", launched == 1)
 check("u_no_second_launch", A.step(0.016, true, 0, 1).event == "none")
 check("u_open_consumes_no_rearm", A.step(0.016, false, 0, 1).event == "none" and A.step(0.016, true, 0, 1).event == "none")
 e = A.step(0.016, true, 1, 0)
 check("u_new_window_rearms", e.event == "warn" and e.lane == 0)
 A.reset()
 check("u_open_mid_warning_cancels", A.step(0.016, true, 0, 1).event == "warn" and A.step(0.5, true, 0, 1).event == "none" and A.step(0.016, false, 0, 1).event == "none" and A.step(0.8, true, 0, 1).event == "none")
 var nan = 0.0 / 0.0
 check("u_invalid_inputs", A.step(nan, true, 3, 1).event == "invalid" and A.step(-0.1, true, 3, 1).event == "invalid" and A.step(0.016, true, 3, -1).event == "invalid" and A.step(0.016, true, 3, 3).event == "invalid")

 # ---- in-game: story L5 ----
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 5
 g.pieces = ["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl","Eclipse Key"]; g.options.sound = false
 g.start_level(); g.stop_audio(); g.rng.seed = 224
 g.hearts = 99; g.spawn_time = 9999
 print("START: boss=", g.boss != null, " lane=", g.lane, " speed=", g.speed)

 # phase A: stay in warned lane, verify bolt targets warn lane and hits
 var warns = 0
 var warn_clock = -1.0
 var warn_lane = -1
 var launch_clock = -1.0
 var bolt = null
 var tries = 0
 while (warn_clock < 0 or launch_clock < 0) and tries < 600:
  var before = g.guardian_aim_event
  frames(1)
  if g.guardian_aim_event == "warning" and before != "warning":
   warns += 1
   if warn_clock < 0:
    warn_clock = g.boss_clock; warn_lane = g.lane
  if g.guardian_aim_event == "released" and launch_clock < 0:
   launch_clock = g.boss_clock
   for it in g.entities:
    if it.get_meta("guardian_aim", false): bolt = it
  tries += 1
 check("g_warning_fired", warn_clock >= 0)
 check("g_warn_at_window_start", warn_clock < 0.2)
 check("g_one_warn_first_window", warns == 1)
 check("g_launch_after_1s", launch_clock > 0 and absf(launch_clock - warn_clock - 1.0) < 0.034)
 check("g_bolt_spawned", bolt != null)
 if bolt:
  check("g_bolt_kind_low", bolt.get_meta("kind") == "low")
  check("g_bolt_lane_matches_warn", bolt.get_meta("lane") == warn_lane and absf(bolt.position.x - g.LANES[warn_lane]) < 0.01)
 var hearts0 = g.hearts
 var hit_clock = -1.0
 tries = 0
 while hit_clock < 0 and tries < 600:
  frames(1)
  if g.hearts < hearts0: hit_clock = g.boss_clock
  tries += 1
 check("g_grounded_stay_gets_hit", hit_clock > 0 and g.hearts == hearts0 - 1)
 print("TIMING: warn=", warn_clock, " launch=", launch_clock, " hit=", hit_clock, " warn_to_hit=", hit_clock - warn_clock, " launch_to_hit=", hit_clock - launch_clock)

 # phase B: dodge after warn - bolt locked to old lane, no hit
 var dodge_warn = -1.0
 var dodge_lane = -1
 var bolt2 = null
 var tries2 = 0
 while dodge_warn < 0 and tries2 < 1200:
  var before2 = g.guardian_aim_event
  frames(1)
  if g.guardian_aim_event == "warning" and before2 != "warning":
   dodge_warn = g.boss_clock; dodge_lane = g.lane
   g.lane = 0 if dodge_lane != 0 else 2
  tries2 += 1
 check("g_second_warn", dodge_warn > 0)
 var hearts1 = g.hearts
 var bolt2_lane = -1
 var passed = false
 tries2 = 0
 while not passed and tries2 < 1200:
  frames(1)
  for it in g.entities:
   if it.get_meta("guardian_aim", false):
    bolt2 = it
    if bolt2_lane < 0: bolt2_lane = it.get_meta("lane")
  if bolt2 and bolt2.position.z > 1.1: passed = true
  if bolt2_lane >= 0 and bolt2 == null and dodge_warn > 0:
   # bolt seen earlier then erased after passing; entity loss with unchanged hearts counts as pass
   passed = true
  tries2 += 1
 check("g_dodge_no_hit", g.hearts == hearts1)
 check("g_dodge_bolt_lane_locked", bolt2_lane == dodge_lane)
 # ring window suppression: window 2 closed phase is boss_clock 9.6-12.0; no aim warning there, and an eclipse ring telegraphs instead
 var ring_warns = 0
 var saw_telegraph = false
 var saw_ring = false
 tries2 = 0
 while g.boss_clock < 12.0 and tries2 < 1200:
  var before3 = g.guardian_aim_event
  frames(1)
  if g.boss_clock >= 9.6 and g.boss_clock < 12.0:
   if g.guardian_aim_event == "warning" and before3 != "warning": ring_warns += 1
   if g.eclipse_ring_event == "telegraph": saw_telegraph = true
   for it in g.entities:
    if it.get_meta("eclipse_ring", false): saw_ring = true
  tries2 += 1
 check("g_ring_window_suppresses_aim", ring_warns == 0)
 check("g_ring_window_telegraphs_ring", saw_telegraph or saw_ring)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
func _init(): call_deferred("run")
