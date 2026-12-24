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
 g.options.buttons = true
 g.stats["mission"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0, "completions": 0}
 g.mode = "mission"
 g.start_level()
 g.mission_cores = 4
 g.hearts = 2
 g.score = 245
 g.elapsed = 96.0
 g.update_hud()
 print("HUD=", g.hud.text.replace("\n"," | "))
 g.toggle_pause()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_COUNT=", g.message.text.contains("Mochi 4 / 6"))
 print("HAS_LEFT=", g.message.text.contains("2 left to open the crossing"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
