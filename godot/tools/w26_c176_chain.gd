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
 g.chain = 2
 g.chain_time = 0.01
 await process_frame
 await process_frame
 print("CHAIN_FB=", g.pickup_feedback, " CHAIN=", g.chain)
 quit(0)
