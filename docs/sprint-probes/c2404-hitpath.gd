extends SceneTree
# C2404: why a hit does or does not land in each mode.
# usage: -s tools/c2404-hitpath.gd -- <mode>
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.light = false
	g.mode = args[0]
	g.start_level()
	g.stop_audio()
	g.rng.seed = 104729
	g.running = true
	for i in range(90): g._process(1.0 / 60.0)
	print("C2404 [%s] pre: guard=%.2f hearts=%d running=%s paused=%s shield=%s hits=%d" % [args[0], g.guard, g.hearts, str(g.running), str(g.paused), str(g.shield), g.run_hits])
	g.guard = 0.0
	g.last_hit_kind = "beam"
	g.hurt(0.0)
	print("C2404 [%s] post: guard=%.2f hearts=%d hits=%d running=%s fb='%s'" % [args[0], g.guard, g.hearts, g.run_hits, str(g.running), str(g.pickup_feedback)])
	print("C2404 [%s] chip='%s'" % [args[0], str(g.status_label.text).replace("\n", " | ")])
	quit(0)
