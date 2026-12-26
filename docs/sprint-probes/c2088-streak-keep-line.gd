extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats.daily = {"best":3450, "distance":300, "treats":15, "seconds":58, "runs":7}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 7
 g.start_level()
 g.set_process(false)
 g.distance = 241.8
 g.score = 1640
 g.elapsed = 30
 g.guard = 0
 g.last_hit_kind = "low"
 g.hurt()
 assert(g.stats.daily_streak == 7 and g.action.text == "RETRY DAILY")
 print("DAILY STREAK: ", g.message.text.replace("\n", " | "))
 g.set_process(true)
 for i in range(20): await process_frame
 var args := OS.get_cmdline_user_args()
 if args.size() > 1 and args[1] == "scroll" and g.summary_scroll:
  g.summary_scroll.scroll_vertical = 9999
  for i in range(4): await process_frame
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2088-streak-keep-line-%s.png" % "-".join(args)) == OK)
 quit()
