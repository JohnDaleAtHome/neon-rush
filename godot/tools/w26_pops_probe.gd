extends SceneTree
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 0):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = m; g.level = lvl; g.pieces = []
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false; g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.hearts = 99
func hazard(kind, lane, z):
 var h = g.box(Vector3(1.1, 0.8, 0.7), Vector3(g.LANES[lane], 0.4, z), g.hazard_color(kind))
 h.set_meta("kind", kind)
 h.set_meta("lane", lane)
 g.entities.append(h)
 return h
func orb(lane, z):
 var o = MeshInstance3D.new()
 var mesh = SphereMesh.new(); mesh.radius = 0.23; mesh.height = 0.35
 o.mesh = mesh
 o.position = Vector3(g.LANES[lane], 1.0, z)
 o.set_meta("kind", "orb")
 g.add_child(o)
 g.entities.append(o)
 return o
func _init(): call_deferred("run")
func run():
 var dt = 1.0/60.0
 # jump clear
 await boot("story", 0)
 hazard("low", 1, -3.0)
 g.velocity = 8.0; g.height = 0.1
 for i in range(40): g._process(dt)
 check("S1 jump clear +20 with pop", g.jump_bonus >= 20 and g.score_pops.size() >= 1)
 # near miss (pays only in endless/chase modes)
 await boot("easy", 1)
 var nm = hazard("tall", 0, -2.0)
 nm.position.x = g.LANES[0] + 0.7  # dx 1.5: inside the 1.0-1.8 near-miss band
 for i in range(40): g._process(dt)
 check("S2 near miss +15 with pop", g.risk_bonus >= 15 and g.score_pops.size() >= 1)
 # starlight
 await boot("story", 0)
 var st = MeshInstance3D.new()
 var sm = SphereMesh.new(); sm.radius = 0.3; sm.height = 0.45
 st.mesh = sm
 st.position = Vector3(g.LANES[1], 1.2, -1.2)
 st.set_meta("kind", "star")
 g.add_child(st); g.entities.append(st)
 for i in range(10): g._process(dt)
 check("S3 starlight +10 with pop", g.finale_stars == 1 and g.score_pops.size() >= 1)
 # chain bonus
 await boot("easy", 1)
 orb(1, -2.0); orb(1, -3.2); orb(1, -4.4)
 for i in range(50): g._process(dt)
 check("S4 chain +25 with pop", g.chain_bonus >= 25 and g.score_pops.size() >= 1)
 # ring clear
 await boot("story", 0)
 var rg = MeshInstance3D.new()
 var rm = SphereMesh.new(); rm.radius = 0.5; rm.height = 0.8
 rg.mesh = rm
 rg.position = Vector3(g.LANES[1], 1.0, -3.0)
 rg.set_meta("kind", "ring")
 g.add_child(rg); g.entities.append(rg)
 g.velocity = 8.0; g.height = 0.1
 for i in range(30): g._process(dt)
 check("S5 ring clear +20 with pop", g.jump_bonus >= 20 and g.score_pops.size() >= 1)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
