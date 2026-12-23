extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "daily"
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.stats.erase("daily")
 g.start_level()
 g.set_process(false)
 g.elapsed = 6.0
 g.distance = 283.1
 g.score = 210.0
 g.update_hud()
 var expected := "17m to day 1" if args[1] == "before" else "17m to start a streak"
 assert(expected in g.hud.text, g.hud.text)
 if args[2] == "pause":
  g.toggle_pause()
  assert(expected + " · No shield" in g.message.text, g.message.text)
 for i in range(8): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 assert(g.distance == 283.1 and not g.stats.has("daily_last_date"))
 print("VERIFIED ", expected, " on ", args[2], "; no clear recorded")
 quit()
