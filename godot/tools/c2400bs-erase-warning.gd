extends SceneTree
# C2400bs: the erase-story-save warning on a phone, before and after its cancel
# line stops naming keys the device does not have.
# usage: xvfb-run ... -s tools/c2400bs-erase-warning.gd -- <desktop.png> <touch.png>
func _init(): call_deferred("run")
func _snap(g, path: String) -> void:
	g.panel.modulate.a = 1.0
	g.message.modulate.a = 1.0
	await process_frame
	await process_frame
	root.get_viewport().get_texture().get_image().save_png(path)
func _arm(g, touch: int) -> void:
	g.touch_hints_override = touch
	g.fresh_button.text = "NEW STORY JOURNEY"
	g.on_fresh_pressed()
func run():
	var args := OS.get_cmdline_user_args()
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(8): await process_frame
	g.set_process(false)
	g.options.sound = false
	g.options.buttons = true
	g.mode = "story"
	g.level = 2
	g.pieces = g.PIECES.slice(0, 2)
	g.running = false
	if is_instance_valid(g.opening_card): g.opening_card.show()
	g.message.text = g.illustrated_menu_text()
	_arm(g, 0)
	print("WARN DESKTOP: %s" % g.message.text.replace("\n", " | "))
	await _snap(g, args[0])
	_arm(g, 1)
	print("WARN TOUCH: %s" % g.message.text.replace("\n", " | "))
	await _snap(g, args[1])
	quit(0)
