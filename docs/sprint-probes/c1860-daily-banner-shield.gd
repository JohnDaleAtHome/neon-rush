extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.options.banners = true
 g.mode = "daily"
 g.start_level()
 for i in range(4): await process_frame
 print("BANNER=", g.message.text.replace("\n"," | "))
 print("HAS_SHIELD=", g.message.text.contains("A mint shield blocks 1 hit."))
 print("KEEPS_GOAL=", g.message.text.contains("local midnight") or g.message.text.contains("streak"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(3): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
