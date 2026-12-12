extends SceneTree
# Treat-leg probe: 10th treat at 180m should name the meters left.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.distance = 180.0
 g.collected = 9
 var orb = MeshInstance3D.new()
 orb.mesh = SphereMesh.new()
 g.speed = 4.0
 orb.position = Vector3(g.player.position.x, 1.0, -0.6)
 orb.set_meta("kind", "orb")
 g.add_child(orb)
 g.entities.append(orb)
 await process_frame
 await process_frame
 print("COLLECTED=", g.collected, " FEEDBACK=", g.pickup_feedback, " T=", g.pickup_feedback_time, " GOAL=", g.run_goal)
 # Case 2: distance already past 250 -> no "TO GO" line, gold fires instead
 var g2 = load("res://scenes/main.tscn").instantiate()
 root.add_child(g2)
 for i in range(8): await process_frame
 g2.options.sound = false
 g2.mode = "normal"
 g2.start_level()
 g2.stop_audio()
 g2.distance = 260.0
 g2.collected = 9
 var orb2 = MeshInstance3D.new()
 orb2.mesh = SphereMesh.new()
 g2.speed = 4.0
 orb2.position = Vector3(g2.player.position.x, 1.0, -0.6)
 orb2.set_meta("kind", "orb")
 g2.add_child(orb2)
 g2.entities.append(orb2)
 await process_frame
 await process_frame
 print("CASE2 COLLECTED=", g2.collected, " FEEDBACK=", g2.pickup_feedback, " GOAL=", g2.run_goal)
 quit(0)
