extends SceneTree
# C2400ag: how much of a run passes while the opening teaching card is still up.
# A player reads the card; the runner is already moving.
func _init(): call_deferred("run")
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(10): await process_frame
	g.options.sound = false
	g.options.motion = false
	for mode in ["daily", "normal"]:
		seed(77)
		g.rng.seed = 77
		g.mode = mode
		g.level = 0
		g.pieces = []
		g.start_level()
		g.stop_audio()
		var banner_last_frame := -1
		for n in range(600):
			g.hearts = 3
			g._process(1.0 / 60.0)
			var txt := String(g.message.text).strip_edges()
			if txt != "" and n % 15 == 0:
				print("!! %s f=%d t=%.1fs dist=%.0fm score=%d msg=%s" % [mode, n, n / 60.0, g.distance, int(g.score), txt.replace("\n", " / ").substr(0, 70)])
			if txt != "": banner_last_frame = n
			if n in [0, 60, 120, 180, 240, 300]:
				print("!! %s f=%d dist=%.0f banner=%s" % [mode, n, g.distance, "up" if txt != "" else "clear"])
			if not g.running: break
		print("!! %s last frame with a message = %d (%.1fs), distance then = %.0fm" % [mode, banner_last_frame, banner_last_frame / 60.0, g.distance])
	quit(0)
