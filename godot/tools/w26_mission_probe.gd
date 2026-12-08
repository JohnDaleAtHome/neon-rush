extends SceneTree
# Step 77 probe: mission phase transitions (cores -> timed -> guardian).
# Mechanics under test (main.gd): phase 0 collects 6 mochi cores from orb pickups,
# then phase 1 (apply_world(1), mission_time reset), then phase 2 after 18s
# (guardian fight). Cores only count in phase 0. start_level zeroes phase/cores/time.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99
func bot_steer():
 var best = null; var bestz = -1000.0
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "orb" and item.position.z < -1.0 and item.position.z > bestz:
   bestz = item.position.z; best = item
 if best:
  var tl = clampi(int(round((best.position.x + 2.2) / 2.2)), 0, 2)
  var blocked = false
  for item in g.entities:
   if item.has_meta("kind") and item.get_meta("kind") in ["low","tall","beam"] and item.position.z >= -14.0 and item.position.z < 0.5 and clampi(int(round((item.position.x + 2.2) / 2.2)), 0, 2) == tl:
    blocked = true
  if not blocked and tl != g.lane:
   g.input_action(1 if tl > g.lane else -1)
 # jump lows in lane
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "low" and item.position.z >= -3.0 and item.position.z <= -1.0 and clampi(int(round((item.position.x + 2.2) / 2.2)), 0, 2) == g.lane and g.height <= 0.01:
   g.input_action(0); return
func _init(): call_deferred("run")
func run():
 # S1: phase 0 -> 1 at exactly 6 cores via real orb pickups
 await boot("mission")
 var t = 0.0
 for i in range(60 * 60):
  bot_steer()
  g._process(1.0/60.0)
  t += 1.0/60.0
  if g.mission_phase >= 1: break
 print("S1 transition at t=%.1f cores=%d phase=%d" % [t, g.mission_cores, g.mission_phase])
 check("S1 phase 1 reached via pickups", g.mission_phase == 1)
 check("S1 exactly 6 cores at transition", g.mission_cores == 6)
 check("S1 mission_time reset at transition", g.mission_time < 1.0)
 # S2: cores frozen in phase 1
 for i in range(60 * 5):
  bot_steer()
  g._process(1.0/60.0)
 check("S2 cores stay 6 in phase 1", g.mission_cores == 6)
 # S3: phase 1 -> 2 at 18s; hearts carried through
 var hearts_before = g.hearts
 for i in range(60 * 20):
  bot_steer()
  g._process(1.0/60.0)
  if g.mission_phase == 2: break
 check("S3 phase 2 reached", g.mission_phase == 2)
 check("S3 hearts carried across phases", g.hearts == hearts_before)
 check("S3 guardian active in phase 2", g.guardian_combat())
 # S4: restart mid-phase-2 zeroes phase/cores/time
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart")
 check("S4 restart zeroes mission state", g.mission_phase == 0 and g.mission_cores == 0 and g.mission_time == 0.0 and g.running)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
