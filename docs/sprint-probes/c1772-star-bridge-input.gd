extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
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
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 g.options.buttons = args[0].contains("320x568")
 var gap = g.box(Vector3(5.6, 0.14, 1.6), Vector3(0, 0.07, -13.5), Color.WHITE)
 g.decorate_hazard(gap, "bridge")
 gap.set_meta("kind", "bridge")
 gap.set_meta("lane", 1)
 gap.set_meta("collapsed", false)
 gap.set_meta("warned", false)
 g.entities.append(gap)
 var hearts: int = g.hearts
 g._process(1.0 / 60)
 assert(gap.get_meta("warned") and not gap.get_meta("collapsed") and g.height == 0.0)
 for i in range(80):
  g._process(1.0 / 60)
  if gap.get_meta("collapsed"): break
 assert(gap.get_meta("collapsed") and g.height == 0.0)
 g.input_action(0)
 for i in range(34): g._process(1.0 / 60)
 assert(g.running and g.hearts == hearts and g.last_hit_kind != "bridge")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("When it falls, tap JUMP, press Space or swipe up" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 165)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED resting at bridge warning and using jump action at collapse avoids heart loss")
 quit()
