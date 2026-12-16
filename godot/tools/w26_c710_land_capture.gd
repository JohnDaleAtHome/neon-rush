extends SceneTree
# W26 cycle 710: the jump landing - before, a hop snapped from the air pose
# straight back to Run; after, the shipped Jump_Land clip meets the ground.
# Captured at T+0.75 after the jump input, the first grounded beat.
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
 g.input_action(0)
 for t in range(45): g._process(1.0/60.0)
 print("LAND-SHOT: action=", g.current_action, " height=", "%.2f" % g.height, " land_t=", g.get("land_t"))
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
