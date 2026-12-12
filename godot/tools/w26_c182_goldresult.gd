extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.run_goal = true
 g.score = 300
 g.distance = 260
 g.collected = 11
 g.elapsed = 42
 g.finish_run("Three hits ended this journey.")
 await process_frame
 print("BEAT=", g.message.text.replace("\n", " | "))
 root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0])
 quit(0)
