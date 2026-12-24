extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.start_level()
 g.pieces = []
 g.spawn_time = 999.0
 g.dew = 3
 g.hearts = 1
 g.last_hit_kind = "low"
 g.hurt()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_MEADOW=", g.message.text.contains("Neon Meadow restarts: 6 dew to the vial."))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
