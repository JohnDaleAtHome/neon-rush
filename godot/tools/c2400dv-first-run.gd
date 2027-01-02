extends SceneTree
# C2400dv: what a first-time player sees. Fresh save state, 390x844: the opening
# card over the menu, and the menu itself.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dv-first-run.gd -- <opening.png> <menu.png>
var g

func _init(): call_deferred("run")

func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	root.size = Vector2i(390, 844)
	for i in range(60): await process_frame
	print("opening card visible %s" % str(g.opening_card.visible if is_instance_valid(g.opening_card) else false))
	print("menu text: %s" % g.message.text.replace("\n", " | "))
	print("menu buttons: %s" % ", ".join(g.card_buttons().map(func(n): return n.text)))
	root.get_viewport().get_texture().get_image().save_png(args[0])
	# Dismiss the opening card and photograph the menu behind it.
	if is_instance_valid(g.opening_card) and g.opening_card.visible:
		g.opening_card.hide()
		g.message.text = g.illustrated_menu_text()
		g.adapt_layout()
	for i in range(60): await process_frame
	print("menu after dismiss: %s" % g.message.text.replace("\n", " | "))
	root.get_viewport().get_texture().get_image().save_png(args[1])
	g.queue_free(); await process_frame
	quit(0)
