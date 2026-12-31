extends SceneTree
# C2400cd: every button a player can see should be a finger-sized target that
# sits inside the canvas. Walks each screen at three sizes and reports any
# visible Button under 40px in either direction, or reaching outside the frame.
# usage: godot --headless --path godot --script res://tools/c2400cd-touch-targets.gd
var g
func _init(): call_deferred("run")
func scrolled(node: Node) -> bool:
	# A button inside a ScrollContainer is clipped by it and scrolls into reach,
	# so its raw position is not an overflow. Only the scroll frame itself counts.
	var parent := node.get_parent()
	while parent != null:
		if parent is ScrollContainer: return true
		parent = parent.get_parent()
	return false
func walk(node: Node, out: Array) -> void:
	for child in node.get_children():
		if child is Button and child.is_visible_in_tree():
			var r: Rect2 = child.get_global_rect()
			if r.size.x >= 1.0 and r.size.y >= 1.0:
				out.append([child.text if "text" in child else "", r, scrolled(child)])
		walk(child, out)
func audit(label: String, canvas: Vector2) -> void:
	var found: Array = []
	walk(root, found)
	var small := 0
	var outside := 0
	for item in found:
		var text: String = item[0]
		var r: Rect2 = item[1]
		var in_scroll: bool = item[2]
		if r.size.x < 40.0 or r.size.y < 40.0:
			small += 1
			print("SMALL %-28s %-34s %.0fx%.0f at (%.0f,%.0f)" % [label, text.substr(0, 34), r.size.x, r.size.y, r.position.x, r.position.y])
		if not in_scroll and not Rect2(Vector2.ZERO, canvas).encloses(r):
			outside += 1
			print("OUTSIDE %-26s %-32s %.0fx%.0f at (%.0f,%.0f) canvas %s" % [label, text.substr(0, 32), r.size.x, r.size.y, r.position.x, r.position.y, canvas])
	print("AUDIT %-28s buttons %2d small %d outside %d canvas %s" % [label, found.size(), small, outside, canvas])
func clear_popups() -> void:
	for p in g.popup_stack.duplicate():
		if is_instance_valid(p): p.queue_free()
	g.popup_stack.clear()
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	for dim in [Vector2i(390, 844), Vector2i(320, 568), Vector2i(844, 390)]:
		root.size = dim
		for i in range(6): await process_frame
		var canvas: Vector2 = root.get_visible_rect().size
		audit("menu %s" % dim, canvas)
		g.open_settings(); await process_frame; await process_frame
		audit("settings %s" % dim, canvas)
		clear_popups(); await process_frame
		g.open_stats(); await process_frame; await process_frame
		audit("stats %s" % dim, canvas)
		clear_popups(); await process_frame
		load("res://scripts/visuals/how_to_play.gd").open(g); await process_frame; await process_frame
		audit("guide %s" % dim, canvas)
		clear_popups(); await process_frame
		g.mode = "chase"; g.start_level(); g.stop_audio()
		for i in range(4): await process_frame
		# The live run is where the pads and PAUSE exist at all.
		audit("run %s" % dim, canvas)
		g.toggle_pause(); await process_frame; await process_frame
		audit("pause %s" % dim, canvas)
		g.toggle_pause()
		for i in range(2): await process_frame
		# The results card: the screen every run ends on.
		g.score = 412.0; g.distance = 138.0; g.collected = 7; g.elapsed = 42.0
		g.finish_run("collision")
		for i in range(4): await process_frame
		audit("results %s" % dim, canvas)
		g.running = false
		for i in range(3): await process_frame
	g.queue_free()
	await process_frame
	quit(0)
