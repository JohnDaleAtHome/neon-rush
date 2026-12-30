extends SceneTree
# C2400br: HOW TO PLAY at the smallest phone size with the touch-first order
# (C2400bk). The card is opened through the game, then the section jump is set to
# its first entry, which on a touch device is TOUCH.
# usage: xvfb-run ... -s tools/c2400br-guide-small.gd -- <touch_top> <touch_bottom>
func _init(): call_deferred("run")
func _snap(path: String) -> void:
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(path)
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	var help = load("res://scripts/visuals/how_to_play.gd")
	var list = help.open(g)
	await process_frame
	var jump: OptionButton = null
	for child in list.get_children():
		if child is OptionButton: jump = child
	print("jump items: %d, first: %s" % [jump.item_count, jump.get_item_text(0)])
	jump.selected = 2
	jump.item_selected.emit(2)
	await process_frame
	await _snap(args[0])
	var scroll := list.get_parent() as ScrollContainer
	print("scroll max %.0f page %.0f at %.0f" % [scroll.get_v_scroll_bar().max_value, scroll.get_v_scroll_bar().page, scroll.scroll_vertical])
	scroll.scroll_vertical = 100000
	await _snap(args[1])
	quit(0)
