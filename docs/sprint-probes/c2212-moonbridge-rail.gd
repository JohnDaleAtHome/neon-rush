extends SceneTree
# Matched seeded endless-run frame: user args are <png> <mode> <frames>.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.mode = args[1]
 g.start_level()
 g.stop_audio()
 g.rng.seed = 104729
 for i in range(int(args[2])): g._process(1.0 / 60.0)
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("RAIL mode=%s distance=%.1f running=%s draws=%d" % [g.mode, g.distance, g.running, Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)])
 quit(0)
