extends SceneTree
# Step 76 probe: star storm spawn bounds (L5 story finale and mission finale).
# Mechanics under test (star_storm.gd + main.gd update_star_storm): 5.0s window,
# spawn every 0.35s (~14 stars), star x within lane+-0.8, y=9, z=-25; stars fall
# 4/s and travel 12.5/s, caught for +10 when close and low, missing costs nothing;
# invalid dt rejected; end_finale at 5s -> story finish_story / mission finish_run.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(m, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = ["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: unit-level dt validation and reset
 var ss = load("res://scripts/star_storm.gd").new()
 var r = ss.step(-0.1)
 check("S1 negative dt rejected", r.get("event","") == "invalid" and ss.age == 0.0)
 r = ss.step(INF)
 check("S1 infinite dt rejected", r.get("event","") == "invalid" and ss.age == 0.0)
 ss.step(0.4); ss.reset()
 check("S1 reset zeroes clocks", ss.age == 0.0 and ss.spawn_clock == 0.0)
 # S2: story L5 finale - duration, spawn count, bounds, end
 await boot("story", 5)
 g.begin_finale()
 check("S2 finale begins", g.finale == true)
 var spawns = 0
 var bounds_ok = true
 var stars_seen = 0
 for i in range(60 * 6):
  var before = 0
  for item in g.entities:
   if item.has_meta("kind") and item.get_meta("kind") == "star": before += 1
  g._process(1.0/60.0)
  var after = 0
  for item in g.entities:
   if item.has_meta("kind") and item.get_meta("kind") == "star":
    after += 1
    stars_seen += 1
    var l = int(item.get_meta("lane"))
    if absf(item.position.x - [-2.2, 0.0, 2.2][l]) > 0.81: bounds_ok = false
    if item.position.y > 9.01 or item.position.z > -24.99 + 0.01 and item.position.z < -25.5: bounds_ok = false
  if after > before: spawns += after - before
  if not g.finale: break
 check("S2 storm lasts about 5s", not g.finale)
 print("S2 spawns=", spawns)
 check("S2 spawn count near 14 (5.0s / 0.35s)", spawns >= 13 and spawns <= 15)
 check("S2 star spawn x within lane+-0.8", bounds_ok)
 # S3: caught stars pay +10 and count; missed stars cost nothing
 await boot("story", 5)
 g.begin_finale()
 var score0 = g.score
 var hearts0 = g.hearts
 for i in range(60 * 6):
  # steer to nearest star lane
  var best = null; var bestz = -1000.0
  for item in g.entities:
   if item.has_meta("kind") and item.get_meta("kind") == "star" and item.position.z < 0 and item.position.z > bestz:
    bestz = item.position.z; best = item
  if best:
   var tl = int(best.get_meta("lane"))
   if tl != g.lane: g.input_action(1 if tl > g.lane else -1)
  g._process(1.0/60.0)
  if not g.finale: break
 print("S3 finale_stars=", g.finale_stars, " score_gain=", g.score - score0)
 # score also accrues with distance during the storm, so stars*10 is a floor
 check("S3 caught stars counted with +10 each", g.finale_stars >= 1 and int(g.score - score0) >= g.finale_stars * 10)
 check("S3 storm never hurts", g.hearts == hearts0)
 # S4: mission finale ends with finish_run
 await boot("mission")
 g.mission_phase = 2
 g.begin_finale()
 for i in range(60 * 6):
  g._process(1.0/60.0)
  if not g.finale: break
 check("S4 mission finale ends run", not g.finale and not g.running)
 # S5: stars still falling when the run ends are freed on the next start_level
 var stars_left = 0
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "star": stars_left += 1
 print("S5 stars still falling at run end=", stars_left)
 g.on_action() # RETRY RUN -> start_level
 var stars_after = 0
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "star": stars_after += 1
 check("S5 leftover stars freed on next start_level", stars_after == 0)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
