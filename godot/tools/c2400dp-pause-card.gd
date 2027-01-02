extends SceneTree
# C2400dp: the pause card in both control schemes. C2400bm/bn fixed device
# wording on cards; this renders the Pause card in swipe mode and in button mode
# at 390x844 so every line can be read for a control the player does not have.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dp-pause-card.gd -- <swipe.png> <buttons.png>
var g

func _init(): call_deferred("run")

func shot(path: String) -> void:
	for i in range(70): await process_frame
	root.get_viewport().get_texture().get_image().save_png(path)
	print("shot %s" % path)

func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false
	g.options.motion = false
	root.size = Vector2i(390, 844)
	for i in range(8): await process_frame
	for scheme in [false, true]:
		g.options.buttons = scheme
		g.mode = "story"; g.level = 2; g.pieces = g.PIECES.slice(0, 2)
		g.start_level(); g.stop_audio()
		for i in range(40): await process_frame
		g.toggle_pause()
		var path: String = args[0] if not scheme else args[1]
		await shot(path)
		print("buttons %s card text: %s" % [str(scheme), g.message.text.replace("\n", " | ")])
		var names := []
		for node in g.card_buttons():
			if is_instance_valid(node) and node.visible: names.append(node.text)
		print("buttons %s card buttons: %s" % [str(scheme), ", ".join(names)])
		g.toggle_pause()
		g.running = false
		for i in range(6): await process_frame
	g.queue_free(); await process_frame
	quit(0)
