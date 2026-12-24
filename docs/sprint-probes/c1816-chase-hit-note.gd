extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "chase"
 g.stats["chase"] = {"best": 520, "distance": 160, "treats": 8, "seconds": 44, "runs": 3}
 g.start_level()
 g.spawn_time = 999.0
 g.score = 430; g.distance = 128.0; g.collected = 7; g.elapsed = 47.0
 g.hearts = 1; g.shield = false; g.guard = 0.0
 g.last_hit_kind = "tall"
 g.hurt()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("TITLE=", g.message.text.split("\n")[0], " ACTION=", g.action.text)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
