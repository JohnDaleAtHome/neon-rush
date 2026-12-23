extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func gap_hit(g, shielded: bool) -> void:
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 g.guard = 0
 g.shield = shielded
 var gap = g.box(Vector3(5.6, 0.14, 1.6), Vector3(0, 0.07, -5.9), Color.WHITE)
 g.decorate_hazard(gap, "bridge")
 gap.set_meta("kind", "bridge")
 gap.set_meta("lane", 1)
 gap.set_meta("collapsed", false)
 gap.set_meta("warned", false)
 g.entities.append(gap)
 var hearts: int = g.hearts
 for i in range(30): g._process(1.0 / 60)
 assert(g.running and not g.shield and g.last_hit_kind == "bridge")
 if shielded:
  assert(g.hearts == hearts and g.status_label.text == "GAP HIT BLOCKED · SHIELD USED")
 else:
  assert(g.hearts == hearts - 1 and g.status_label.text == "GAP HIT: -1 HEART (2 LEFT)")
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
 g.mode = "chase"
 gap_hit(g, false)
 gap_hit(g, true)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("GAP HIT BLOCKED means the shield took the hit" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 250)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED collapsed bridge spends the shield with hearts unchanged, or costs one heart if unshielded")
 quit()
