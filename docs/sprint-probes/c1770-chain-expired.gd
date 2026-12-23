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
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 for i in range(2): treat(g)
 assert(g.chain == 2 and g.magnet_time == 0.0)
 for i in range(401): g._process(0.01)
 assert(g.chain == 0 and g.status_label.text == "CHAIN EXPIRED · 1 TREAT SHORT")
 treat(g)
 assert(g.chain == 1 and g.collected == 3 and g.magnet_time == 0.0)
 treat(g)
 treat(g)
 assert(g.collected == 5 and g.magnet_time == 3.0 and g.chain_bonus == 25)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 assert(("CHAIN EXPIRED means start a new chain of three" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int((list.get_child(10) as Label).position.y) - 5)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED expired chain needs three fresh catches to activate magnet")
 quit()
