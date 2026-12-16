extends SceneTree
# W26 cycle 715: the slide release - before, the Duck clip handed back to
# Run with no spring; after, a small stretch sells the rise. Captured at the
# stretch peak, T+0.70 after the slide input.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.input_action(2)
 for t in range(42): g._process(1.0/60.0)
 print("RELEASE-SHOT: action=", g.current_action, " scale=", g.player.scale, " squash_t=", "%.2f" % g.squash_t, " slide_t=", "%.2f" % g.slide_time)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
