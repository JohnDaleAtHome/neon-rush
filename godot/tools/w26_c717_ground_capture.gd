extends SceneTree
# W26 cycle 717: the landing-spot shadow - before, nothing marked where a
# jump would set down; after, a soft shadow hugs the road under Mochi,
# spreading and fading with height. Captured mid-jump at height ~0.94.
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
 for t in range(60): g._process(1.0/60.0)
 var s = g.get("player_shadow")
 print("SHADOW-SHOT: height=", "%.2f" % g.height, " spread=", "%.2f" % s.scale.x if s != null else "none")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
