extends SceneTree
# C2400eb: does a finger drag scroll a popup? The card summary sets scroll_deadzone
# so touch dragging works there; the guide and Settings scrolls are built in
# popup_frame. Sends a real drag inside each and reports the scroll offset before
# and after.
# usage: godot --headless --path . --script res://tools/c2400eb-popup-drag.gd
var g
func _init(): call_deferred("run")
func find_scroll(node: Node) -> ScrollContainer:
	if node is ScrollContainer: return node
	for child in node.get_children():
		var hit := find_scroll(child)
		if hit != null: return hit
	return null
func drag(scroll: ScrollContainer) -> int:
	var r: Rect2 = scroll.get_global_rect()
	var start := r.position + Vector2(r.size.x * 0.5, r.size.y * 0.75)
	var finish := start - Vector2(0, r.size.y * 0.5)
	var down := InputEventScreenTouch.new(); down.index = 0; down.position = start; down.pressed = true
	Input.parse_input_event(down)
	await process_frame
	for i in range(1, 9):
		var d := InputEventScreenDrag.new(); d.index = 0
		d.position = start.lerp(finish, float(i) / 8.0)
		d.relative = (finish - start) / 8.0
		Input.parse_input_event(d)
		await process_frame
	var up := InputEventScreenTouch.new(); up.index = 0; up.position = finish; up.pressed = false
	Input.parse_input_event(up)
	for i in range(6): await process_frame
	return scroll.scroll_vertical
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.touch_hints_override = 1
	root.size = Vector2i(390, 844)
	for i in range(8): await process_frame
	# Settings
	g.open_settings()
	for i in range(6): await process_frame
	var s1 := find_scroll(g.popup_stack.back())
	var before1 := s1.scroll_vertical
	var after1: int = await drag(s1)
	print("SETTINGS as shipped: scroll %d -> %d (deadzone %d, max %.0f)" % [before1, after1, s1.scroll_deadzone, s1.get_v_scroll_bar().max_value])
	# A/B on the same object: the card summary sets 12, popups leave it at 0.
	s1.scroll_deadzone = 12
	s1.scroll_vertical = 0
	for i in range(4): await process_frame
	var after1b: int = await drag(s1)
	print("SETTINGS with deadzone 12: scroll 0 -> %d" % after1b)
	g.popup_stack.back().queue_free(); g.popup_stack.clear()
	for i in range(4): await process_frame
	# Guide
	var list = load("res://scripts/visuals/how_to_play.gd").open(g)
	for i in range(6): await process_frame
	var s2: ScrollContainer = list.get_parent()
	var before2 := s2.scroll_vertical
	var after2: int = await drag(s2)
	print("GUIDE as shipped: scroll %d -> %d (deadzone %d, max %.0f)" % [before2, after2, s2.scroll_deadzone, s2.get_v_scroll_bar().max_value])
	s2.scroll_deadzone = 12
	s2.scroll_vertical = 0
	for i in range(4): await process_frame
	var after2b: int = await drag(s2)
	print("GUIDE with deadzone 12: scroll 0 -> %d" % after2b)
	g.queue_free(); await process_frame
	quit(0)
