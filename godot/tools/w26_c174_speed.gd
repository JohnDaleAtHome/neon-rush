extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.speed = 19.9
 for i in range(40): await process_frame
 print("MARK FB=", g.pickup_feedback, " SPEED=", g.speed)
 # easy mode to cap
 var g2 = load("res://scenes/main.tscn").instantiate()
 root.add_child(g2)
 for i in range(8): await process_frame
 g2.options.sound = false
 g2.options.light = true
 g2.mode = "easy"
 g2.start_level()
 g2.stop_audio()
 g2.speed = 22.9
 for i in range(20): await process_frame
 print("CAP FB=", g2.pickup_feedback, " SPEED=", g2.speed, " ANNOUNCED=", g2.top_speed_announced)
 quit(0)
