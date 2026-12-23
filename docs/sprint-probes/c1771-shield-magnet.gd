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
 var bubble = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.65), Color.WHITE)
 bubble.set_meta("kind", "shield")
 g.entities.append(bubble)
 g._process(0.01)
 assert(g.shield and g.status_label.text == "SHIELD UP · BLOCKS 1 HIT")
 for i in range(3): treat(g)
 for i in range(140): g._process(0.01)
 assert(g.shield and g.magnet_time > 0.0 and g.status_label.text.begins_with("SHIELD + MAGNET"))
 for i in range(161): g._process(0.01)
 assert(g.shield and g.magnet_time == 0.0 and g.status_label.text == "MAGNET FADED · SHIELD READY")
 for i in range(100): g._process(0.01)
 assert(g.status_label.text == "SHIELD READY · BLOCKS 1 HIT")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 assert(("SHIELD + MAGNET means both are active" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y) + 170)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED SHIELD + MAGNET after pickups and shield stays after magnet fades")
 quit()
