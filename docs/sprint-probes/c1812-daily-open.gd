extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.banners = true
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "daily"
 g.stats.erase("daily"); g.stats.erase("daily_last_date"); g.stats.erase("daily_streak")
 g.start_level()
 print("BANNER=", g.message.text.replace("\n"," | "))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(5): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
