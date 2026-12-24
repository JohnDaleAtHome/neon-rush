extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["normal"] = {"best": 1240, "distance": 380, "treats": 0, "seconds": 0, "runs": 3, "golds": 2}
 g.stats["mission"] = {"best": 980, "distance": 0, "treats": 0, "seconds": 0, "runs": 2, "completions": 1}
 g.stats["daily"] = {"best": 3450, "distance": 320, "treats": 0, "seconds": 0, "runs": 4}
 g.refresh_mode_bests()
 for i in range(g.mode_select.item_count):
  print("ITEM", i, "=", g.mode_select.get_item_text(i))
 print("HAS_PTS=", g.mode_select.get_item_text(2).contains("pts"))
 print("MISSION_PTS=", g.mode_select.get_item_text(5).contains("980 pts"))
 print("WIDTH=", g.mode_select.size.x, " SCREEN=", root.get_visible_rect().size.x)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(6): await process_frame
  print("WIDTH2=", g.mode_select.size.x)
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
