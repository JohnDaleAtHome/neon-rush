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
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 620; g.distance = 210.0; g.collected = 8; g.elapsed = 41.0
 # Five scattered close dodges that never chained: the card was silent.
 g.near_miss_total = 5
 g.best_near_miss_streak = 1
 g.near_miss_streak = 0
 g._process(0.01)
 g.toggle_pause()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_TOTAL=", g.message.text.contains("Near misses 5."))
 g.toggle_pause()
 # A live streak already speaks for itself.
 g.near_miss_streak = 3
 g.near_miss_last = g.elapsed
 g._process(0.01)
 g.toggle_pause()
 print("LIVE_QUIET=", not g.message.text.contains("Near misses 5."))
 g.toggle_pause()
 # A best streak line covers it too.
 g.near_miss_streak = 0
 g.best_near_miss_streak = 3
 g._process(0.01)
 g.toggle_pause()
 print("BEST_QUIET=", not g.message.text.contains("Near misses 5."))
 g.toggle_pause()
 # Daily never awards the bonus.
 g.mode = "daily"; g.start_level(); g.spawn_time = 999.0
 g.near_miss_total = 5; g.best_near_miss_streak = 1; g.near_miss_streak = 0
 g._process(0.01)
 g.toggle_pause()
 print("DAILY_QUIET=", not g.message.text.contains("Near misses"))
 g.toggle_pause()
 # Chase card carries it as well.
 g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
 g.score = 620; g.distance = 210.0; g.collected = 8; g.elapsed = 41.0
 g.near_miss_total = 4; g.best_near_miss_streak = 1; g.near_miss_streak = 0
 g._process(0.01)
 g.toggle_pause()
 print("CHASE_HAS=", g.message.text.contains("Near misses 4."))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.toggle_pause()
  g.mode = "normal"; g.start_level(); g.spawn_time = 999.0
  g.score = 620; g.distance = 210.0; g.collected = 8; g.elapsed = 41.0
  g.near_miss_total = 5; g.best_near_miss_streak = 1; g.near_miss_streak = 0
  g._process(0.01)
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
