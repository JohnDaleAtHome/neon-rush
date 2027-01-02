extends SceneTree
# C2400dy: the Settings panel's section jump lands the same way the guide's does
# (C2400dj). Flush against the scroll frame's top edge the chosen heading reads as
# clipped, and it is the only thing telling the player the jump worked.
var g
var bad := 0

func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)

func find_scroll(node: Node) -> ScrollContainer:
	if node is ScrollContainer: return node
	for child in node.get_children():
		var hit := find_scroll(child)
		if hit != null: return hit
	return null

func collect(node: Node, jump: Array, headings: Array) -> void:
	if node is OptionButton and (node as OptionButton).get_item_text(0) == "JUMP TO A SECTION": jump.append(node)
	if node is Label and node.get_theme_font_size("font_size") == 18: headings.append(node)
	for child in node.get_children(): collect(child, jump, headings)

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
		g.open_settings()
		for i in range(3): await process_frame
		var popup: Node = g.popup_stack.back()
		var scroll := find_scroll(popup)
		check(scroll != null, "%s: settings scroll found" % dim)
		if scroll == null: continue
		var jump: Array = []
		var headings: Array = []
		collect(scroll, jump, headings)
		check(jump.size() == 1, "%s: one section picker, got %d" % [dim, jump.size()])
		check(headings.size() >= 6, "%s: at least six section headings, got %d" % [dim, headings.size()])
		if jump.is_empty(): continue
		var picker: OptionButton = jump[0]
		for section in range(1, headings.size() + 1):
			picker.item_selected.emit(section)
			for i in range(3): await process_frame
			var gap: float = headings[section - 1].get_global_rect().position.y - scroll.get_global_rect().position.y
			# The last section can be too short to scroll to the top: there the list
			# end is the clamp, and the heading only has to be fully visible.
			var bar: VScrollBar = scroll.get_v_scroll_bar()
			var at_end: bool = scroll.scroll_vertical >= int(bar.max_value - scroll.size.y) - 1
			check(gap >= 4.0 and (gap <= 14.0 or at_end), "%s section %d \"%s\" lands %.1fpx below the frame edge (list end %s)" % [dim, section, headings[section - 1].text, gap, str(at_end)])
		popup.queue_free()
		g.popup_stack.clear()
		for i in range(2): await process_frame
	g.queue_free(); await process_frame
	if bad == 0:
		print("SETTINGS_JUMP_LANDING_PASS every Settings section jump lands 4-14px inside the frame at three sizes")
	else:
		print("SETTINGS_JUMP_LANDING_FAIL %d case(s)" % bad)
	quit(0 if bad == 0 else 1)
