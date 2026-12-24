extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.stats["chase"] = {"best": 900, "distance": 200, "runs": 4}
 g.score = 480
 g.distance = 132.0
 g.collected = 5
 g.elapsed = 19.0
 g.hearts = 1
 g.last_hit_kind = "tall"
 g.finish_run("A tall block took your last heart.")
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_BEST=", g.message.text.contains("Best distance 200m"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
