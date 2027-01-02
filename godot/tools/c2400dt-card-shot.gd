extends SceneTree
# C2400dt: the mission guardian pause card on a device with no keyboard, rendered
# at 390x844 so the fire advice can be read on the card itself.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/c2400dt-card-shot.gd -- <out.png>
var g

func _init(): call_deferred("run")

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
	g.mission_phase = 2
	g.boss_hp = 3
	g.lane = 1
	g.boss_lane = 1
	g.last_open = true
	g.toggle_pause()
	for i in range(60): await process_frame
	print("guardian card: %s" % g.message.text.replace("\n", " | "))
	root.get_viewport().get_texture().get_image().save_png(args[0])
	print("shot %s" % args[0])
	g.queue_free(); await process_frame
	quit(0)
