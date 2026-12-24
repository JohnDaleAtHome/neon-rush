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
 for mode in ["chase", "story"]:
  g.mode = mode
  g.level = 4
  g.pieces = g.PIECES.slice(0, 4)
  g.start_level()
  g.stop_audio()
  g.spawn_time = 999
  g.lane = 0
  g.player.position.x = -2.2
  g.height = 0.0
  g.velocity = 0.0
  for held in [true, false]:
   g.shield = held
   g.guard = 0.0
   g.hearts = 3
   var gap = g.box(Vector3(5.6, 0.14, 1.6), Vector3(0, 0.07, -0.05), Color.WHITE)
   g.decorate_hazard(gap, "bridge")
   gap.set_meta("kind", "bridge")
   gap.set_meta("lane", 1)
   gap.set_meta("collapsed", true)
   gap.set_meta("warned", true)
   g.entities.append(gap)
   g._process(1.0 / 60.0)
   assert(g.last_hit_kind == "bridge" and g.running and not g.shield)
   assert(g.hearts == (3 if held else 2))
   assert(g.status_label.text == ("GAP HIT BLOCKED · SHIELD USED" if held else "GAP HIT: -1 HEART (2 LEFT)"))
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("GAP HIT: -1 HEART means you lost a heart" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 425)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED bridge notices distinguish a spent shield from a lost heart in both modes")
 quit()
