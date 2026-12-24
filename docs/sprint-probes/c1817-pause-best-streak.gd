extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "normal"
 g.stats["normal"] = {"best": 900, "distance": 240, "treats": 6, "seconds": 40, "runs": 3}
 g.start_level()
 g.set_process(false)
 g.score = 420; g.distance = 130.0; g.collected = 5; g.elapsed = 30.0
 g.best_near_miss_streak = 4
 g.near_miss_streak = 0
 g.near_miss_last = -99.0
 g.toggle_pause()
 print("BEST_ONLY=", g.message.text.replace("\n"," | "))
 g.toggle_pause()
 g.best_near_miss_streak = 4
 g.near_miss_streak = 2
 g.near_miss_last = 28.5
 g.toggle_pause()
 print("LIVE_PLUS_BEST=", g.message.text.replace("\n"," | "))
 g.toggle_pause()
 g.mode = "chase"
 g.stats["chase"] = {"best": 700, "distance": 200, "treats": 8, "seconds": 50, "runs": 2}
 g.start_level()
 g.set_process(false)
 g.score = 300; g.distance = 90.0; g.collected = 4; g.elapsed = 22.0
 g.shadow_gap = 12.0
 g.best_near_miss_streak = 3
 g.near_miss_streak = 0
 g.near_miss_last = -99.0
 g.toggle_pause()
 print("CHASE_BEST_ONLY=", g.message.text.replace("\n"," | "))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
