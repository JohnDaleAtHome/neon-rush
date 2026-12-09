extends SceneTree
# Step 93 probe: reduced_motion / feel gating.
# reduced_motion() = options.motion; feel_allowed() = not light and not motion.
# Orb spin (visual) and animator speed follow the gates.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot():
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "easy"
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func drop_orb():
 var orb = MeshInstance3D.new()
 var shape = SphereMesh.new()
 shape.radius = 0.4; shape.height = 0.8
 orb.mesh = shape
 orb.position = Vector3(g.LANES[g.lane] + 1.5, 1.0, -40.0) # off-lane so it is not collected
 g.add_child(orb)
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 return orb
func _init(): call_deferred("run")
func run():
 # S1: default gates
 await boot()
 check("S1 default reduced_motion false", not g.reduced_motion())
 check("S1 default feel allowed", g.feel_allowed())
 # S2: motion gate on
 g.options.motion = true
 check("S2 motion flag reads through", g.reduced_motion())
 check("S2 motion disables feel", not g.feel_allowed())
 # S3: light alone leaves reduced_motion false
 await boot()
 g.options.light = true
 check("S3 light is not reduced_motion", not g.reduced_motion() and not g.feel_allowed())
 # S4: orb spin is visual-only and gated
 await boot()
 var orb1 = drop_orb()
 for i in range(20): g._process(0.05)
 check("S4 orb spins with full motion", orb1.rotation.y > 0.5)
 await boot()
 g.options.motion = true
 var orb2 = drop_orb()
 for i in range(20): g._process(0.05)
 check("S4 orb still under reduced motion", abs(orb2.rotation.y) < 0.001)
 # S5: animator speed follows the gate in apply_options
 await boot()
 g.apply_options()
 check("S5 animator runs at full speed", abs(g.animator.speed_scale - 1.0) < 0.001)
 g.options.motion = true
 g.apply_options()
 check("S5 animator frozen under reduced motion", abs(g.animator.speed_scale) < 0.001)
 # S6: apply_system_motion is a no-op off the web build
 await boot()
 var before = g.options.motion
 g.apply_system_motion()
 check("S6 no web bridge, no change", g.options.motion == before)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
