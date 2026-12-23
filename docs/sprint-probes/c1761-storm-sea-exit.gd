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
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.save_checkpoint()
 var before := FileAccess.get_file_as_string("user://journey.json")
 assert(not before.is_empty())
 g.start_level()
 g.set_process(false)
 g.begin_unlock()
 g.update_hud()
 assert(g.lane == 1 and "PEARL SAVES AT EXIT" in g.progress_label.text)
 assert(g.entities.size() == 2)
 for hazard in g.entities: assert(hazard.get_meta("lane") != 1)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(7) as Label
 assert(list.get_child(6).text == "STORY")
 var step := body.text.split("\n")[-1]
 assert(("The Tide Pearl saves there." in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y - sc.size.y + 22))
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 for tick in range(289): g._process(1.0 / 60.0)
 assert(g.level == 3 and g.pieces == g.PIECES.slice(0, 3) and FileAccess.get_file_as_string("user://journey.json") == before)
 var hearts: int = g.hearts
 for tick in range(15):
  if not g.unlock: break
  g._process(1.0 / 60.0)
 assert(g.level == 4 and g.pieces == g.PIECES.slice(0, 4))
 assert(g.hearts == hearts and FileAccess.get_file_as_string("user://journey.json") != before)
 print("VERIFIED the center stayed clear and Tide Pearl saved at exit")
 quit()
