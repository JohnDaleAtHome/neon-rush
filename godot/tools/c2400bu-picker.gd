extends SceneTree
# C2400bu: the mode picker popup against the screen edge on a narrow phone.
# usage: xvfb-run ... -s tools/c2400bu-picker.gd -- <shot.png>
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.mode = "story"
	g.running = false
	if is_instance_valid(g.opening_card): g.opening_card.show()
	g.message.text = g.illustrated_menu_text()
	await process_frame
	var pop = g.mode_select.get_popup()
	g.mode_select.show_popup()
	await process_frame
	await process_frame
	var screen := Vector2(DisplayServer.window_get_size())
	var f: Font = pop.get_theme_font("font")
	var fs: int = pop.get_theme_font_size("font_size")
	for i in range(pop.item_count):
		print("  %2d w=%5.1f  %s" % [i, f.get_string_size(pop.get_item_text(i), HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x, pop.get_item_text(i)])
	print("window %s popup pos %s size %s" % [screen, pop.position, pop.size])
	root.get_viewport().get_texture().get_image().save_png(args[0])
	quit(0)
