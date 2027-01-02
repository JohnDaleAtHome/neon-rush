extends SceneTree
# C2400ds: the pause card after turning Movement buttons off from the card's own
# Settings, on a device with no keyboard. Rendered at 390x844 so the wording can
# be read on the card itself.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400ds-card-shot.gd -- <out.png>
var g

func _init(): call_deferred("run")

func find_check(node: Node, label: String) -> CheckButton:
	if node is CheckButton and node.text == label: return node
	for child in node.get_children():
		var hit := find_check(child, label)
		if hit != null: return hit
	return null

func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	g.options.buttons = true
	g.touch_hints_override = 1
	root.size = Vector2i(390, 844)
	for i in range(8): await process_frame
	g.mode = "mission"
	g.start_level()
	g.stop_audio()
	for i in range(30): await process_frame
	g.mission_phase = 0
	g.mission_cores = 2
	g.toggle_pause()
	for i in range(20): await process_frame
	print("card as it opens: %s" % g.message.text.replace("\n", " | "))
	g.open_settings()
	for i in range(10): await process_frame
	var toggle := find_check(g.popup_stack.back(), "Movement buttons")
	toggle.button_pressed = false
	for i in range(10): await process_frame
	print("after the toggle, popup open: %s" % g.message.text.replace("\n", " | "))
	for p in g.popup_stack.duplicate():
		if is_instance_valid(p): p.queue_free()
	g.popup_stack.clear()
	for i in range(60): await process_frame
	print("after closing Settings: %s" % g.message.text.replace("\n", " | "))
	root.get_viewport().get_texture().get_image().save_png(args[0])
	print("shot %s" % args[0])
	g.queue_free(); await process_frame
	quit(0)
