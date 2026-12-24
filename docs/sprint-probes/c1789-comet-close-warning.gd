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
 g.level = 4
 g.pieces = g.PIECES.slice(0, 4)
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.shield = true
 g.pickup_feedback_time = 0.0
 g.shadow_gap = 5.9
 g.update_hud()
 assert(g.status_label.text == "TREATS REPEL SHADOW · SHIELD WON'T")
 assert("TOO CLOSE!" in g.hud.text)
 var treat = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.65), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.016)
 assert(g.running and g.shield and g.shadow_gap >= 6.0 and not "TOO CLOSE!" in g.hud.text)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("At TOO CLOSE!, grab treats to push Shadow back" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 425)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Shadow Comet warning clears after a treat increases the gap")
 quit()
