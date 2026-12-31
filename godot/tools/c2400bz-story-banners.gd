extends SceneTree
# C2400bz: the story chapters' opening hints are the longest in the game (two
# lines of controls). This checks the banner against the progress line at the
# smallest phone size, for every chapter and both input layouts.
# usage: xvfb-run ... -s tools/c2400bz-story-banners.gd -- <worst.png>
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(4): await process_frame
	g.options.sound = false
	g.options.motion = false
	var bad := 0
	var worst := 9999.0
	var worst_level := -1
	for dim in [Vector2i(320, 568), Vector2i(390, 844), Vector2i(844, 390)]:
		root.size = dim
		for i in range(4): await process_frame
		for level in range(6):
			for buttons in [true, false]:
				g.options.buttons = buttons
				g.mode = "story"
				g.level = level
				g.pieces = g.PIECES.slice(0, level)
				g.start_level()
				for i in range(12): await process_frame
				if not g.running:
					print("SKIP level %d at %s (run did not start)" % [level, dim])
					continue
				var h: float = g.banner_text_height()
				var gap: float = g.progress_label.position.y - (g.message.position.y + h)
				if gap < 4.0:
					bad += 1
					print("TIGHT level %d buttons=%s at %s gap=%.1f banner=%s" % [level, buttons, dim, gap, g.message.text.replace("\n", " | ")])
				if gap < worst:
					worst = gap
					worst_level = level
				if dim == Vector2i(320, 568) and level == 3 and buttons:
					root.get_viewport().get_texture().get_image().save_png(args[0])
				g.running = false
				for i in range(3): await process_frame
	print("worst gap %.1f at level %d; violations %d" % [worst, worst_level, bad])
	quit(0)
