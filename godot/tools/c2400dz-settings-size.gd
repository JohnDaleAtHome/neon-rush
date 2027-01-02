extends SceneTree
# C2400dz: the Settings panel at a size the sweeps have not read end to end.
# usage: xvfb-run -s "-screen 0 WxHx24" godot --path . --resolution WxH --script res://tools/c2400dz-settings-size.gd -- <out.png>
var g
func _init(): call_deferred("run")
func find_scroll(node: Node) -> ScrollContainer:
	if node is ScrollContainer: return node
	for child in node.get_children():
		var hit := find_scroll(child)
		if hit != null: return hit
	return null
func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	for i in range(8): await process_frame
	g.open_settings()
	for i in range(40): await process_frame
	var scroll := find_scroll(g.popup_stack.back())
	print("canvas %s scroll rect %s scrollable %s" % [str(root.get_visible_rect().size), str(scroll.get_global_rect()), str(scroll.get_v_scroll_bar().max_value > scroll.size.y)])
	root.get_viewport().get_texture().get_image().save_png(args[0])
	print("shot %s" % args[0])
	g.queue_free(); await process_frame
	quit(0)
