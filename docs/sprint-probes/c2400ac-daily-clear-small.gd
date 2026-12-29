extends SceneTree
# C2400ac: the Daily CLEAR card on a small phone (320x568). Does the five-line
# body plus the breakdown and every button stay on screen?
func _init(): call_deferred("run")
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(12): await process_frame
	root.size = Vector2i(320, 568)
	for i in range(8): await process_frame
	g.options.sound = false
	g.mode = "daily"
	g.start_level()
	g.stop_audio()
	for i in range(3): g._process(1.0 / 60.0)
	g.distance = 299.4
	g.score = 900
	g.collected = 6
	g.elapsed = 20.6
	var cleared := false
	for i in range(240):
		g.hearts = 9
		g._process(1.0 / 60.0)
		if not g.running:
			cleared = true
			break
	for i in range(150): g._process(1.0 / 60.0)
	if is_instance_valid(g.panel): g.panel.modulate.a = 1.0
	for i in range(4): await process_frame
	root.get_viewport().get_texture().get_image().save_png("/tmp/c2400ac-daily-clear-320.png")
	print("!! cleared=%s viewport=%s" % [cleared, root.size])
	print("!! panel=%s message=%s lines=%d" % [g.panel.get_global_rect(), g.message.get_global_rect(), g.message.get_line_count()])
	var vp := float(root.size.y)
	for c in g.secondary_grid.get_children():
		var r: Rect2 = c.get_global_rect()
		var flag := " OVERFLOW" if r.position.y + r.size.y > vp else ""
		print("!! row '%s' y=%.0f..%.0f%s" % [c.text, r.position.y, r.position.y + r.size.y, flag])
	print("!! text: %s" % g.message.text.replace("\n", " | "))
	quit(0)
