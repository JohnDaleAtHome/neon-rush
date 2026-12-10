extends SceneTree
# Step 104 probe: spawn wave composition per level/mode.
# Pools: easy/normal/hard/daily {tall,low}; story L1 {tall,low}; L2/L3 and
# mission phase 1 {beam,low}; chase and story L4 {low,tall,beam,bridge}.
# Orbs always land in the safe lane (never the hazard lane), 2 per wave.
# Cadence: 1.3s easy/normal/hard, 1.7s chase/L4, 2.5s others.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy", lvl = 1):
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
 g.hearts = 99; g.spawn_time = 9999
func pool(m, lvl, draws = 60):
 await boot(m, lvl)
 g.rng.seed = 7
 var kinds = {}
 for i in range(draws):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   var k = e.get_meta("kind")
   if k != "orb": kinds[k] = kinds.get(k, 0) + 1
 return kinds
func _init(): call_deferred("run")
func run():
 # S1: easy pool
 var k1 = await pool("easy", 1)
 check("S1 easy pool", not k1.has("beam") and not k1.has("bridge") and k1.has("tall") and k1.has("low"))
 # S2: story L1 pool
 var k2 = await pool("story", 1)
 check("S2 story L1 pool", not k2.has("beam") and not k2.has("bridge") and k2.has("tall") and k2.has("low"))
 # S3: story L2 and mission phase 1 pools
 var k3 = await pool("story", 2)
 check("S3 story L2 pool", k3.has("beam") and k3.has("low") and not k3.has("tall") and not k3.has("bridge"))
 await boot("mission", 1)
 g.mission_phase = 1
 g.rng.seed = 7
 var mk = {}
 for i in range(60):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   var k = e.get_meta("kind")
   if k != "orb": mk[k] = mk.get(k, 0) + 1
 check("S3 mission phase 1 pool", mk.has("beam") and mk.has("low") and not mk.has("tall") and not mk.has("bridge"))
 # S4: story L4 pool includes bridge
 var k4 = await pool("story", 4)
 check("S4 story L4 pool", k4.has("bridge") and k4.has("low") and k4.has("tall") and k4.has("beam"))
 # S5: story L0 before 4s is always low; after 4s joins the tall pool
 await boot("story", 0)
 g.rng.seed = 7
 g.elapsed = 1.0
 var early = {}
 for i in range(30):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   var k = e.get_meta("kind")
   if k != "orb": early[k] = early.get(k, 0) + 1
 check("S5 L0 early only low", early.has("low") and not early.has("tall"))
 g.elapsed = 10.0
 var late = {}
 for i in range(60):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   var k = e.get_meta("kind")
   if k != "orb": late[k] = late.get(k, 0) + 1
 check("S5 L0 late has tall", late.has("tall") and late.has("low"))
 # S6: orbs land in a safe lane that is never the hazard lane
 await boot("easy")
 g.rng.seed = 99
 var ok = true
 for i in range(40):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  var hlanes = []
  var orbs = []
  for e in g.entities:
   if e.get_meta("kind") == "orb": orbs.append(e)
   else: hlanes.append(e.get_meta("lane"))
  if orbs.size() != 2: ok = false
  for o in orbs:
   if o.get_meta("lane", -1) in hlanes: ok = false
   var in_safe = false
   for hl in hlanes:
    if absf(o.position.x - g.LANES[hl]) < 0.01: in_safe = true
   if in_safe: ok = false
 check("S6 orbs safe lane, 2 per wave", ok)
 # S7: cadence per mode over 10s
 for cfg in [["chase", 1, 1.7], ["easy", 1, 1.3], ["story", 1, 2.5]]:
  await boot(cfg[0], cfg[1])
  g.spawn_time = 0.01
  var seen = {}
  var spawns = 0
  for i in range(200):
   g._process(0.05)
   if g.mode == "chase": g.shadow_gap = 28
   for e in g.entities:
    var id = e.get_instance_id()
    if not seen.has(id) and e.get_meta("kind") in ["low","tall","beam","bridge"]:
     seen[id] = true
     spawns += 1
  var expected = int(10.0 / cfg[2])
  check("S7 %s cadence ~%d in 10s" % [cfg[0], expected], spawns >= expected - 1 and spawns <= expected + 1)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
