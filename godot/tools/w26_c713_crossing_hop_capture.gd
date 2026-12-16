extends SceneTree
# W26 cycle 713: the launch-pad crossing hop - before, the scripted hop went
# straight to the air pose; after, the takeoff clip launches it. Captured at
# unlock_time ~1.55s, just after the 1.4s launch. Args: <output png>.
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
 g.begin_unlock()
 for t in range(93): g._process(1.0/60.0)
 print("HOP-SHOT: action=", g.current_action, " height=", "%.2f" % g.height, " takeoff_t=", "%.2f" % g.takeoff_t)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
