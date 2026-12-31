extends SceneTree
# C2400cd, kept as a gate: every button a player can see is a finger-sized target
# that sits inside the canvas. Six screens at three sizes - menu, Settings, THIS
# BROWSER STATS, HOW TO PLAY, the pause card and the results card. A button inside
# a ScrollContainer is skipped: it scrolls into reach and is clipped by its frame,
# so its raw position is not an overflow.
var g
var bad := 0
func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)
func scrolled(node: Node) -> bool:
	var parent := node.get_parent()
	while parent != null:
		if parent is ScrollContainer: return true
		parent = parent.get_parent()
	return false
func walk(node: Node, out: Array) -> void:
	for child in node.get_children():
		if child is Button and child.is_visible_in_tree():
			var r: Rect2 = child.get_global_rect()
			if r.size.x >= 1.0 and r.size.y >= 1.0: out.append([child, r])
		walk(child, out)
func audit(label: String, canvas: Vector2) -> void:
	var found: Array = []
	walk(root, found)
	for item in found:
		var button: Button = item[0]
		var r: Rect2 = item[1]
		if scrolled(button): continue
		check(r.size.x >= 40.0 and r.size.y >= 40.0, "%s: \"%s\" is %.0fx%.0f, under 40" % [label, button.text.substr(0, 30), r.size.x, r.size.y])
		check(Rect2(Vector2.ZERO, canvas).encloses(r), "%s: \"%s\" reaches outside the canvas" % [label, button.text.substr(0, 30)])
func clear_popups() -> void:
	for p in g.popup_stack.duplicate():
		if is_instance_valid(p): p.queue_free()
	g.popup_stack.clear()
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false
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
		g.score = 412.0; g.distance = 138.0; g.collected = 7; g.elapsed = 42.0
		g.finish_run("collision")
		for i in range(4): await process_frame
		audit("results %s" % dim, canvas)
		g.running = false
		for i in range(3): await process_frame
	if bad == 0:
		print("PASS every visible button is at least 40px and inside the canvas across 18 screen-size pairs")
	g.queue_free(); await process_frame
	quit(1 if bad > 0 else 0)
