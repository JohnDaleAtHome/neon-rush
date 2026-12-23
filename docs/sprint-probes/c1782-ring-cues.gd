extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.options.buttons = args[0].contains("320x568")
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.stop_audio()
 g.boss_clock = 9.62
 g._process(0.02)
 for i in range(6): g._process(1.0/60)
 assert(g.eclipse_ring_event == "telegraph" and g.status_label.text == "ECLIPSE RING CHARGING")
 assert(g.message.text == "NO SAFE LANE")
 for i in range(100): g._process(1.0/60)
 assert(g.eclipse_ring_event == "incoming" and g.message.text == "ECLIPSE RING - ALL LANES")
 assert(g.progress_label.text == ("JUMP/SPACE AT THE SHADOW BAR" if g.options.buttons else "SWIPE UP/SPACE AT THE SHADOW BAR"))
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 assert(("Stay grounded at ECLIPSE RING CHARGING" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y) + 170)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Palace ring shows ECLIPSE RING CHARGING, then ECLIPSE RING - ALL LANES and the shadow bar jump cue")
 quit()
