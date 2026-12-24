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
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.hearts = 3
 g.near_miss_streak = 3
 g.last_hit_kind = "low"
 g.hurt()
 print("STREAK_CARD=", g.pickup_feedback)
 print("HAS_LOST=", g.pickup_feedback.contains("x3 LOST"))
 print("KEEPS_HEART=", g.pickup_feedback.contains("-1 HEART (2 LEFT)"))
 g.hearts = 3
 g.near_miss_streak = 1
 g.guard = 0.0
 g.pickup_feedback = ""
 g.hurt()
 print("SINGLE_QUIET=", not g.pickup_feedback.contains("x3 LOST"))
 print("SINGLE_CARD=", g.pickup_feedback)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
  g.hearts = 3; g.near_miss_streak = 3; g.last_hit_kind = "low"; g.guard = 0.0
  g.hurt()
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
