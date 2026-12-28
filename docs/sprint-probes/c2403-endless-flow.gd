extends SceneTree
# C2403: endless-mode state transitions - start, pause, caught, retry.
# usage: -s tools/c2403-endless-flow.gd -- <png> <mode>
func _init(): call_deferred("run")
func snap(g) -> String:
	return "d=%.1f v=%.1f hearts=%d lane=%d fb='%s' fb_t=%.2f running=%s paused=%s score=%d" % [g.distance, g.velocity, g.hearts, g.lane, str(g.pickup_feedback), g.pickup_feedback_time, str(g.running), str(g.paused), g.score]
func run():
	var args := OS.get_cmdline_user_args()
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
	g.running = true
	for i in range(90): g._process(1.0 / 60.0)
	print("C2403 [%s] after start: %s" % [args[1], snap(g)])
	g.toggle_pause()
	print("C2403 [%s] paused: %s" % [args[1], snap(g)])
	g.toggle_pause()
	for i in range(30): g._process(1.0 / 60.0)
	print("C2403 [%s] resumed: %s" % [args[1], snap(g)])
	g.finish_run("caught")
	await process_frame
	print("C2403 [%s] caught: %s" % [args[1], snap(g)])
	g.start_level()
	g.running = true
	for i in range(60): g._process(1.0 / 60.0)
	print("C2403 [%s] after retry: %s" % [args[1], snap(g)])
	g.set_process(false)
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[0])
	quit(0)
