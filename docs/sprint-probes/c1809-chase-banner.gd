extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.options.banners = true
 g.mode = "chase"
 g.stats["chase"] = {"best": 640, "distance": 180, "treats": 9, "seconds": 50, "runs": 4}
 g.start_level()
 var banner: String = g.message.text
 print("BANNER=", banner.replace("\n"," | "))
 print("FIRST_LINE_LEN=", banner.split("\n")[0].length())
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
