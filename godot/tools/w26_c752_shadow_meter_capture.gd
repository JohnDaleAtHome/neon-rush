extends SceneTree
# Render the post-gold Chase meter with half the maximum shadow gap.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.rng.seed = 104729
 g.mode = "chase"
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.distance = 260.0
 g.collected = 10
 for t in range(55): g._process(1.0/60.0)
 g.run_goal = true
 g.pickup_feedback_time = 0.0
 g.shadow_gap = 14.0
 g.update_hud()
 await process_frame
 print("METER ", g.chain_bar.position, " width=", g.chain_bar.size.x, " caption=", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
