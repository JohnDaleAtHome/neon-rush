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
 g.mode = "chase"
 g.stats["chase"] = {"best": 640, "distance": 180, "treats": 9, "seconds": 50, "runs": 4}
 g.start_level()
 print("BANNER=", g.message.text.replace("\n"," | "))
 g.toggle_pause()
 g.toggle_pause()
 print("AFTER_RESUME=", g.message.text.replace("\n"," | "))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(5): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
  g.set_process(false)
 g.banner_time = 0.2
 g.set_process(true)
 for i in range(30): await process_frame
 print("AFTER_EXPIRY_empty=", g.message.text == "")
 g.toggle_pause(); g.toggle_pause()
 print("AFTER_LATE_RESUME_empty=", g.message.text == "")
 quit()
