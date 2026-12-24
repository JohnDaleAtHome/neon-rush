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
 g.stats.erase("chase")
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 320; g.distance = 96.0; g.collected = 4; g.elapsed = 21.0
 g.shadow_gap = 7.5
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_UNIT=", g.message.text.contains("Best 320 pts - first record!"))
 # One point reads singular.
 g.stats.erase("chase"); g.stats["chase"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}
 g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
 g.score = 1; g.distance = 4.0; g.collected = 0; g.elapsed = 4.0
 g.shadow_gap = 7.5
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 print("ONE=", g.message.text.contains("Best 1 pt"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.stats.erase("chase"); g.stats["chase"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}
  g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
  g.score = 320; g.distance = 96.0; g.collected = 4; g.elapsed = 21.0
  g.shadow_gap = 7.5
  g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
