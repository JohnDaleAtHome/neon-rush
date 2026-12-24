extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["normal"] = {"best": 1234, "distance": 312, "treats": 40, "seconds": 600, "runs": 5}
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g._process(0.01)
 print("HUD=", g.hud.text.replace("\n"," | "))
 print("HAS_UNIT=", g.hud.text.contains("Best 1,234 pts - 312m"))
 print("OLD_QUIET=", not g.hud.text.contains("Best 1,234 - 312m"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
