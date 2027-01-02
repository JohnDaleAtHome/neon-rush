extends SceneTree
# C2400dy: the Settings panel after a section jump, rendered so the landing can be
# read on the panel itself. Jumps to TOUCH LAYOUT.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dy-settings-jump.gd -- <out.png>
var g

func _init(): call_deferred("run")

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

func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	root.size = Vector2i(390, 844)
	for i in range(8): await process_frame
	g.open_settings()
	for i in range(6): await process_frame
	var scroll := find_scroll(g.popup_stack.back())
	var jump: Array = []
	var headings: Array = []
	collect(scroll, jump, headings)
	var picker: OptionButton = jump[0]
	# TOUCH LAYOUT is the fifth heading.
	picker.item_selected.emit(5)
	for i in range(60): await process_frame
	for h in headings:
		if h.text == "TOUCH LAYOUT":
			print("TOUCH LAYOUT gap %.1fpx" % (h.get_global_rect().position.y - scroll.get_global_rect().position.y))
	root.get_viewport().get_texture().get_image().save_png(args[0])
	print("shot %s" % args[0])
	g.queue_free(); await process_frame
	quit(0)
