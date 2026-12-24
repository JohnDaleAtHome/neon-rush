extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g.stats["normal"] = {"best": 9000, "distance": 900, "treats": 400, "seconds": 300}
 g.score = 820; g.distance = 240.0; g.collected = 7; g.elapsed = 52.0
 g.near_miss_total = 6; g.best_near_miss_streak = 3
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 print("CARD=", g.message.text.replace("\n"," | "))
 print("LINES=", g.message.text.split("\n").size())
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
