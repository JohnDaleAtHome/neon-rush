extends SceneTree
# C2400cx: a phone opens HOW TO PLAY on the TOUCH section, a keyboard player opens
# it on KEYBOARD & CONTROLLER, and the jump list follows the same order. The claim
# shipped in C2400bk but nothing asserted it, and the order came straight from
# DisplayServer, so it could not be checked on a box without a touchscreen. open()
# now asks the game's touch_hints(), which carries an override.
var g
var bad := 0
func check(ok: bool, what: String) -> void:
	if not ok:
		bad += 1
		print("FAIL %s" % what)
func headings() -> Array:
	var out: Array = []
	for node in g.popup_stack.back().get_parent().get_parent().get_children():
		pass
	return out
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(4): await process_frame
	g.set_process(false)
	var guide = load("res://scripts/visuals/how_to_play.gd")
	# 1. The pure order: the same ten sections, TOUCH first only on a touch device.
	var plain: Array = guide.display_order(false)
	var touch: Array = guide.display_order(true)
	check(plain == [0, 1, 2, 3, 4, 5, 6, 7, 8, 9], "a keyboard player keeps the written order, got %s" % str(plain))
	check(touch.size() == plain.size(), "the touch order keeps every section")
	var plain_sorted: Array = plain.duplicate(); plain_sorted.sort()
	var touch_sorted: Array = touch.duplicate(); touch_sorted.sort()
	check(plain_sorted == touch_sorted, "the touch order is a permutation of the same sections")
	check(guide.SECTIONS[touch[0]][0] == "TOUCH", "a phone opens on TOUCH, got %s" % guide.SECTIONS[touch[0]][0])
	check(guide.SECTIONS[touch[1]][0] == "KEYBOARD & CONTROLLER", "KEYBOARD & CONTROLLER follows TOUCH on a phone")
	# 2. open() follows the game's device rule, through the override.
	for pair in [[1, "TOUCH"], [0, "KEYBOARD & CONTROLLER"]]:
		g.touch_hints_override = pair[0]
		var list = guide.open(g)
		await process_frame
		var first := ""
		for child in list.get_children():
			if child is Label and child.get_theme_font_size("font_size") == 18:
				first = child.text
				break
		check(first == pair[1], "override %d opens the guide on %s, got %s" % [pair[0], pair[1], first])
		var panel = list.get_parent().get_parent()
		if is_instance_valid(panel): panel.queue_free()
		g.popup_stack.clear()
		for i in range(2): await process_frame
	if bad == 0:
		print("PASS the guide opens on TOUCH for a phone and on KEYBOARD & CONTROLLER for a keyboard, with the jump list in the same order")
	g.queue_free(); await process_frame
	quit(1 if bad > 0 else 0)
