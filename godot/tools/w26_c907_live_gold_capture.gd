extends SceneTree
# Render the live gold objective with only one requirement left.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.buttons = true
 g.mode = "normal" if OS.get_cmdline_user_args()[1] == "390x844" else "chase"
 g.start_level()
 g.stop_audio()
 g._process(0.5)
 g.running = true
 g.distance = 241.0 if g.mode == "normal" else 272.0
 g.hearts = 1
 g.score = 1284
 g.collected = 10 if g.mode == "normal" else 9
 g.elapsed = 16.0
 g.banner_time = 0.0
 g.message.text = ""
 g.pickup_feedback_time = 0.0
 g.update_hud()
 await process_frame
 await process_frame
 print("GOAL ", g.progress_label.text, " bar=", g.chain_bar.size.x)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
