extends SceneTree
# Step 92 probe: magnet pickup radius interplay.
# Normal orb pickup: |z| < 1.1 and |dx| < 1.0. With magnet_time > 0 the orb
# radii widen to 2.2 / 3.4. Magnet radii apply to orbs only (shield unchanged).
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy"):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func frames(n):
 for i in range(n): g._process(0.05)
func drop(dx, kind = "orb"):
 var item = MeshInstance3D.new()
 var shape = SphereMesh.new()
 shape.radius = 0.4; shape.height = 0.8
 item.mesh = shape
 item.position = Vector3(g.LANES[g.lane] + dx, 1.0, -3.0)
 g.add_child(item)
 item.set_meta("kind", kind)
 g.entities.append(item)
func _init(): call_deferred("run")
func run():
 # S1: without magnet an orb 1.5m off-lane is missed
 await boot("easy")
 drop(1.5)
 frames(25)
 check("S1 off-lane orb missed without magnet", g.collected == 0)
 # S2: with magnet the same orb is collected
 await boot("easy")
 g.magnet_time = 3.0
 drop(1.5)
 frames(25)
 check("S2 off-lane orb collected with magnet", g.collected == 1)
 # S3: magnet reach is bounded (3.4)
 await boot("easy")
 g.magnet_time = 3.0
 drop(3.6)
 frames(25)
 check("S3 orb beyond magnet reach missed", g.collected == 0)
 # S4: magnet widens orbs only, not shields
 await boot("easy")
 g.magnet_time = 3.0
 drop(1.5, "shield")
 frames(25)
 check("S4 shield radius unchanged by magnet", not g.shield)
 # S5: after magnet expiry the off-lane orb is missed again
 await boot("easy")
 g.magnet_time = 0.4
 frames(12) # 0.6s: magnet expires before the orb arrives
 g.magnet_time = 0.0
 drop(1.5)
 frames(25)
 check("S5 radius back to normal after expiry", g.collected == 0)
 # S6: same-lane control pickup works in every state
 await boot("easy")
 drop(0.0)
 frames(25)
 check("S6 same-lane orb collected without magnet", g.collected == 1)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
