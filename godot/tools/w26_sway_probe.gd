extends SceneTree
# Step 106 probe: swaying tall hazards.
# Sway meta is set only on tall hazards in story L0/L1/L3/L4. Motion:
# x = LANES[lane] + sin(elapsed*2 + id%9) * 0.8, z advances at speed.
# Fairness datum: amplitude 0.8 keeps the hazard inside the 1.0 contact
# half-width of its own lane and at least 1.4 from an adjacent lane center,
# so sway never changes hit outcomes - visual pressure only.
# Pausing freezes elapsed, so sway freezes too.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.pieces = []
 for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 g.hearts = 99
func make_sway(lane = 1):
 var h = g.box(Vector3(1.1, 2.6, 0.7), Vector3(g.LANES[lane], 1.3, -10), g.hazard_color("tall"))
 h.set_meta("kind", "tall")
 h.set_meta("lane", lane)
 h.set_meta("sway", true)
 g.entities.append(h)
 return h
func _init(): call_deferred("run")
func run():
 # S1: sway meta only on story L0/L1/L3/L4 tall hazards
 await boot("story", 1)
 g.rng.seed = 3
 var sway_tall = 0
 var still_tall = 0
 for i in range(60):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   if e.get_meta("kind") == "tall":
    if e.has_meta("sway"): sway_tall += 1
    else: still_tall += 1
 check("S1 story L1 tall all sway", sway_tall > 0 and still_tall == 0)
 await boot("easy")
 g.rng.seed = 3
 var easy_tall = 0
 var easy_sway = 0
 for i in range(60):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   if e.get_meta("kind") == "tall":
    easy_tall += 1
    if e.has_meta("sway"): easy_sway += 1
 check("S1 easy tall never sway", easy_tall > 0 and easy_sway == 0)
 await boot("chase")
 g.rng.seed = 3
 var chase_tall = 0
 var chase_sway = 0
 for i in range(60):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   if e.get_meta("kind") == "tall":
    chase_tall += 1
    if e.has_meta("sway"): chase_sway += 1
 check("S1 chase tall never sway", chase_tall > 0 and chase_sway == 0)
 # S2: motion matches sin formula and amplitude stays within 0.8
 await boot("story", 1)
 var h = await make_sway(0)  # lane 0: player stays in lane 1, no contact
 var phase = float(h.get_instance_id() % 9)
 var max_dev = 0.0
 var formula_ok = true
 for i in range(130):  # 6.5s > one full 3.14s period
  g._process(0.05)
  h.position.z = -10  # pin z so the hazard never reaches the player or despawns
  var expected = g.LANES[0] + sin(g.elapsed * 2 + phase) * 0.8
  if absf(h.position.x - expected) > 0.001: formula_ok = false
  max_dev = maxf(max_dev, absf(h.position.x - g.LANES[0]))
 check("S2 sway matches sin formula", formula_ok)
 check("S2 amplitude within 0.8", max_dev <= 0.8001 and max_dev > 0.7)
 # S3: fairness bands - sway can't change contact outcomes
 var same_lane_ok = true
 var cross_lane_ok = true
 var e = 0.0
 while e < 40.0:
  for lane in [0, 1, 2]:
   var x = g.LANES[lane] + sin(e * 2 + 1.0) * 0.8
   if absf(x - g.LANES[lane]) >= 1.0: same_lane_ok = false
   for other in [0, 1, 2]:
    if other != lane and absf(x - g.LANES[other]) < 1.0: cross_lane_ok = false
  e += 0.01
 check("S3 own-lane contact always possible", same_lane_ok)
 check("S3 no cross-lane contact", cross_lane_ok)
 # S4: z advances at speed while swaying
 await boot("story", 1)
 var h2 = await make_sway(2)
 var z0 = h2.position.z
 g._process(0.1)
 check("S4 z advances at speed", absf((h2.position.z - z0) - g.speed * 0.1) < 0.01)
 # S5: paused freeze - elapsed and sway position static
 await boot("story", 1)
 var h3 = await make_sway(0)
 g._process(0.05)
 var x0 = h3.position.x
 var el0 = g.elapsed
 g.toggle_pause()
 for i in range(20): g._process(0.05)
 check("S5 sway frozen while paused", absf(h3.position.x - x0) < 0.0001 and absf(g.elapsed - el0) < 0.0001)
 g.toggle_pause()
 g._process(0.05)
 check("S5 sway resumes after unpause", absf(h3.position.x - x0) > 0.0001 or absf(g.elapsed - el0) > 0.0001)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
