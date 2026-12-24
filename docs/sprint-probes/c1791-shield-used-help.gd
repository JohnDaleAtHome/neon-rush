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
 g.mode = "chase"
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 for hazard in [["low", "LOW BLOCK STOPPED"], ["tall", "TALL BLOCK STOPPED"], ["beam", "ARCH BLOCKED"]]:
  g.guard = 0.0
  g.shield = true
  var hearts: int = g.hearts
  g.last_hit_kind = hazard[0]
  g.hurt()
  g.update_hud()
  assert(g.running and not g.shield and g.hearts == hearts)
  assert(g.status_label.text == hazard[1] + " · SHIELD USED")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("LOW BLOCK STOPPED and ARCH BLOCKED in Chase" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 580)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED three Chase hazards spend a shield, preserve hearts, and share the SHIELD USED suffix")
 quit()
