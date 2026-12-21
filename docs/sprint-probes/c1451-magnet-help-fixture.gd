extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func treat(g) -> void:
 var orb = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.65), Color.WHITE)
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 g._process(0.01)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.mode = args[1]
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 for i in range(3): treat(g)
 assert(g.collected == 3 and g.magnet_time == 3.0 and g.chain_bonus == 25)
 g._process(1.25)
 treat(g)
 g._process(0.1)
 treat(g)
 g._process(0.12)
 var hint: String = g.status_label.text.get_slice(" · ", 1)
 assert(hint == "1 TREAT TO +25", g.status_label.text)
 var help = load("res://scripts/visuals/how_to_play.gd").SECTIONS[4][1]
 assert(hint in help)
 for i in range(4): await process_frame
 shot(args[0] + "-bonus-ready.png")
 var before: float = g.magnet_time
 treat(g)
 assert(g.collected == 6 and g.chain_bonus == 50 and g.magnet_time < before)
 g._process(0.12)
 assert("+25 CHAIN" in g.status_label.text, g.status_label.text)
 for i in range(4): await process_frame
 shot(args[0] + "-bonus-paid.png")
 print("LIVE ", g.mode, " | ", hint, " | chain bonus 25 -> ",g.chain_bonus," | magnet ", before, " -> ", g.magnet_time)
 quit()
