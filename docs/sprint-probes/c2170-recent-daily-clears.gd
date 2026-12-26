extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.start_level()
 g.distance = 152.0
 g.score = 312.0
 g.elapsed = 22.0
 g.hearts = 1
 g.hurt()
 assert(not g.running and g.history.size() == 1 and g.stats.get("daily_streak", 0) == 0)
 for i in range(3):
  if i == 2: g.stats.daily_last_date = g.date_days_ago(1)
  g.start_level()
  if i == 2: g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
  g.spawn_time = 999.0
  g.distance = g.DAILY_GOAL - 0.05
  g.score = [540.0, 512.0, 592.0][i]
  g.elapsed = 44.0
  g._process(0.025)
  assert(not g.running and g.stats.daily_streak == (2 if i == 2 else 1))
 assert(g.history.size() == 4 and g.history[0].outcome == "Daily ritual cleared on the prior route")
 assert(g.history[1].outcome == "Daily replay finished - today's clear was already saved")
 assert(g.history[2].outcome == "Daily ritual cleared - a new seeded run arrives tomorrow")
 var csv_before: String = g.stats_csv()
 g.open_stats()
 for i in range(8): await process_frame
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var recent := list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0] as Label
 var rows := recent.text.split("\n")
 var clear_label := "DAILY\u00a0CLEAR  " if after else "DAILY  "
 assert(rows[1].begins_with(clear_label) and rows[3].begins_with(clear_label))
 assert(rows[2].begins_with("DAILY\u00a0REPLAY  ") and rows[4].begins_with("DAILY  "))
 assert(g.stats.daily_streak == 2 and g.stats_csv() == csv_before)
 print("Recent Daily clears: ", recent.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2170-recent-daily-clears-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
