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
 g.best_tape_dist = 100
 g.distance = 99.0
 g.speed = 6.0
 for i in range(60): await process_frame
 print("TAPE_FB=", g.pickup_feedback, " DIST=", int(g.distance), " TAPE=", g.best_tape_dist)
 quit(0)
