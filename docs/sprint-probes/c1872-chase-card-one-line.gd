extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120
 g.distance = 512.0
 g.collected = 14
 g.elapsed = 241.0
 g.shadow_gap = 7.2
 g.closest_shadow_gap = 6.1
 g.shadow_reliefs = 5
 g.near_miss_total = 12
 g.best_near_miss_streak = 4
 g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 print("CARD=", g.message.text.replace("\n"," | "))
 print("LINES=", g.message.text.split("\n").size())
 print("MERGED=", g.message.text.contains("Closest Shadow 6.1m · breathing room earned 5 times"))
 print("VISUAL_LINES=", g.message.get_line_count())
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
