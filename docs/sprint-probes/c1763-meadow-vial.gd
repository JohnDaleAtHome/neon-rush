extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 for index in range(6):
  var orb = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
  orb.set_meta("kind", "orb")
  g.entities.append(orb)
  g._process(0.01)
  assert(g.dew == index + 1 and not g.pending_advance)
 g._process(0.01)
 var choice: String = g.action.text
 assert(g.pending_advance and not g.unlock and not g.running and choice == "TAKE MOON DEW VIAL")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(7) as Label
 assert(list.get_child(6).text == "STORY")
 var step := body.text.split("\n")[0]
 assert((choice in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y - 37.0))
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.on_action()
 assert(g.running and g.unlock and not g.pending_advance and g.level == 0)
 print("VERIFIED six dew drops reveal ", choice, " and selecting it starts the crossing")
 quit()
