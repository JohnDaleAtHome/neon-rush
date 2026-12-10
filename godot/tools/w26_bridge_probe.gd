extends SceneTree
# Step 102 probe: comet bridge warn/collapse flow (chase and story L4).
# Warn at z >= -(1.1 + 1.1*speed) (~1.1s out), collapse at z >= -(1.1 + 0.45*speed)
# (~0.45s out). Collapsed bridge catches any grounded runner (height < 0.65)
# at |z| < 1.1, full width. Chase speed 14: warn -16.5, collapse -7.4.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "chase", lvl = 4):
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
func drop_bridge(z):
 var b = MeshInstance3D.new()
 var mesh = BoxMesh.new()
 mesh.size = Vector3(5.6, 0.14, 1.6)
 b.mesh = mesh
 b.position = Vector3(0, 0.07, z)
 g.add_child(b)
 b.set_meta("kind", "bridge")
 b.set_meta("lane", 1)
 b.set_meta("collapsed", false)
 b.set_meta("warned", false)
 g.entities.append(b)
 return b
func _init(): call_deferred("run")
func run():
 # S1: far bridge is quiet
 await boot("chase")
 var b1 = drop_bridge(-30.0)
 g._process(0.05)
 check("S1 far bridge quiet", not b1.get_meta("warned") and not b1.get_meta("collapsed"))
 # S2: warn threshold at speed 14 (-16.5)
 await boot("chase")
 var b2 = drop_bridge(-17.2)
 g._process(0.05) # -16.5 exactly
 check("S2 warn at threshold", b2.get_meta("warned") and not b2.get_meta("collapsed"))
 # S3: collapse threshold (-7.4), warn already set stays
 await boot("chase")
 var b3 = drop_bridge(-8.1)
 g._process(0.05) # float landing may fall either side of -7.4
 g._process(0.05)
 check("S3 collapse at threshold", b3.get_meta("collapsed"))
 # S4: grounded runner caught by the collapsed bridge
 await boot("story", 4)
 var b4 = drop_bridge(-1.5)
 b4.set_meta("collapsed", true)
 g._process(0.05)
 check("S4 grounded caught", g.hearts == 98)
 # S5: airborne runner clears it
 await boot("story", 4)
 var b5 = drop_bridge(-1.5)
 b5.set_meta("collapsed", true)
 g.height = 0.5; g.velocity = 9.0
 g._process(0.05)
 check("S5 airborne clears", g.hearts == 99)
 # S6: collapse threshold also scales with speed (hard start 19: -(1.1+8.55) = -9.65)
 await boot("hard", 1)
 var b6 = drop_bridge(-10.5)
 g._process(0.05) # moves 0.95 -> -9.55 >= -9.65
 check("S6 collapse scales with speed", b6.get_meta("collapsed"))
 # S7: thresholds scale with speed (hard speed 19 start: warn -(1.1+20.9) = -22.0)
 await boot("hard", 1)
 var b7 = drop_bridge(-22.7)
 g._process(0.05) # speed 19: moves 0.95 -> -21.75 >= -22.0 warned
 check("S7 warn scales with speed", b7.get_meta("warned"))
 # S8: spawn pools - easy never rolls bridge; story L4 does (seeded)
 await boot("easy")
 g.rng.seed = 42
 var bridge_in_easy = false
 for i in range(40):
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   if e.get_meta("kind") == "bridge": bridge_in_easy = true
 check("S8 easy pool has no bridge", not bridge_in_easy)
 await boot("story", 4)
 g.rng.seed = 42
 var bridge_in_l4 = false
 for i in range(40):
  g.entities.clear()
  g.spawn_wave()
  for e in g.entities:
   if e.get_meta("kind") == "bridge": bridge_in_l4 = true
 check("S8 story L4 pool has bridge", bridge_in_l4)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
