extends SceneTree
# C2400dj: a section jump in HOW TO PLAY lands with the heading just inside the
# scroll frame. Flush against the top edge (the old behaviour) the gold heading
# reads as clipped, and it is the only sign the jump worked.
var g
var bad := 0
func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.set_process(false)
	if g.get("touch_hints_override") != null: g.touch_hints_override = 0
	for dim in [Vector2i(390, 844), Vector2i(320, 568), Vector2i(844, 390)]:
		root.size = dim
		for i in range(4): await process_frame
		var list = load("res://scripts/visuals/how_to_play.gd").open(g)
		await process_frame; await process_frame
		var scroll: ScrollContainer = list.get_parent()
		var jump: OptionButton = null
		for child in list.get_children():
			if child is OptionButton: jump = child
		var headings: Array = []
		for child in list.get_children():
			if child is Label and child.get_theme_font_size("font_size") == 18: headings.append(child)
		check(headings.size() == 10, "%s: ten section headings, got %d" % [dim, headings.size()])
		for section in range(1, headings.size() + 1):
			jump.item_selected.emit(section)
			for i in range(3): await process_frame
			var gap: float = headings[section - 1].get_global_rect().position.y - scroll.get_global_rect().position.y
			check(gap >= 4.0 and gap <= 14.0, "%s section %d \"%s\" lands %.1fpx below the frame edge" % [dim, section, headings[section - 1].text, gap])
		var panel = list.get_parent().get_parent()
		if is_instance_valid(panel): panel.queue_free()
		g.popup_stack.clear()
		for i in range(2): await process_frame
	if bad == 0:
		print("PASS every section jump lands with the heading just inside the frame, at three sizes")
	g.queue_free(); await process_frame
	quit(1 if bad > 0 else 0)
