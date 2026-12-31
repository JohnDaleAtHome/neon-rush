extends SceneTree
# C2400ca: THIS BROWSER STATS in landscape, where the card has 390 pixels of
# height, with a full run history behind it.
# usage: xvfb-run ... -s tools/c2400ca-stats-landscape.gd -- <top.png> <bottom.png>
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.set_process(false)
	g.options.sound = false
	# A full history and every mode's record, so the panel is at its longest.
	var hist := []
	for i in range(20):
		hist.append({"mode": ["normal", "easy", "daily", "chase"][i % 4], "score": 100 + i * 7, "distance": 40 + i * 3, "treats": i % 9, "seconds": 30 + i, "completed_at": "2026-12-%02dT10:00:00" % (10 + i % 20), "outcome": "CLEAR" if i % 3 else "RUN OVER"})
	g.history = hist
	g.stats["daily_last_date"] = g.daily_date()
	g.stats["daily_streak"] = 4
	for key in ["easy", "normal", "hard", "chase", "mission"]:
		g.stats[key] = {"best": 1200 + randi() % 500, "distance": 300, "treats": 40, "seconds": 90, "runs": 12, "completions": 3, "golds": 2}
	g.open_stats()
	await process_frame
	await process_frame
	var top = g.popup_stack.back()
	print("stats popup %s" % top.get_rect())
	root.get_viewport().get_texture().get_image().save_png(args[0])
	# Scroll the page to its end.
	for c in top.get_children():
		if c is ScrollContainer:
			c.scroll_vertical = 100000
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[1])
	quit(0)
