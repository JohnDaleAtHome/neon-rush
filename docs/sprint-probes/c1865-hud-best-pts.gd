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
 # A profile saved before distances were recorded: a score, no distance.
 g.stats["easy"] = {"best": 1240, "distance": 0, "treats": 0, "seconds": 0, "runs": 3}
 g.mode = "easy"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 120
 g.update_hud()
 print("HUD=", g.hud.text.replace("\n"," | "))
 print("HAS_PTS=", g.hud.text.contains("Best 1,240 pts"))
 print("BARE=", g.hud.text.contains("Best 1,240\n") or g.hud.text.contains("Best 1,240 -"))
 # Both records present still reads with its unit (C1855).
 g.stats["easy"] = {"best": 1240, "distance": 380, "treats": 0, "seconds": 0, "runs": 3}
 g.update_hud()
 print("BOTH=", g.hud.text.contains("Best 1,240 pts - 380m"))
 # A distance-only profile keeps its metre unit.
 g.stats["easy"] = {"best": 0, "distance": 380, "treats": 0, "seconds": 0, "runs": 1}
 g.update_hud()
 print("DIST_ONLY=", g.hud.text.contains("Best 380m"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.stats["easy"] = {"best": 1240, "distance": 0, "treats": 0, "seconds": 0, "runs": 3}
  g.mode = "easy"
  g.start_level()
  g.spawn_time = 999.0
  g.score = 120
  g.update_hud()
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
