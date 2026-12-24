extends SceneTree
func _init(): call_deferred("run")
func offscreen(g, label):
 var screen: float = root.get_visible_rect().size.y
 var bad := []
 for b in g.panel.get_children():
  if b is Control and b.visible and b.get_global_rect().end.y > screen:
   bad.append("%s end=%s" % [String(b.name), b.get_global_rect().end.y])
 print("CASE ", label, " panel_top=", g.panel.position.y, " scroll=", g.summary_scrolls(), " bad=", bad)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 root.size = Vector2i(1082, 500)
 await process_frame
 # Story 4 (Shadow Comet) pause with every line.
 g.stats["story"] = {"best": 900, "distance": 0, "treats": 0, "seconds": 0, "runs": 3}
 g.mode = "story"; g.level = 4; g.pieces = g.PIECES.slice(0, 4)
 g.start_level(); g.spawn_time = 999.0
 g.elapsed = 14.0; g.shadow_gap = 5.2; g.closest_shadow_gap = 4.1; g.shadow_reliefs = 3
 g.near_miss_total = 9; g.best_near_miss_streak = 3; g.hearts = 1
 g.score = 1840
 g.toggle_pause()
 for i in range(3): await process_frame
 offscreen(g, "story4 pause")
 g.toggle_pause()
 # Mission phase 1 pause.
 g.stats["mission"] = {"best": 900, "distance": 0, "treats": 0, "seconds": 0, "runs": 3, "completions": 0}
 g.mode = "mission"; g.start_level(); g.mission_cores = 3; g.hearts = 1; g.score = 640; g.elapsed = 42.0
 g.toggle_pause()
 for i in range(3): await process_frame
 offscreen(g, "mission1 pause")
 g.toggle_pause()
 # Mission guardian pause.
 g.mission_phase = 2; g.mission_cores = 6; g.boss_hp = 3; g.hearts = 1; g.score = 1240; g.elapsed = 96.0
 g.toggle_pause()
 for i in range(3): await process_frame
 offscreen(g, "mission2 pause")
 g.toggle_pause()
 # Daily pause mid-run with a streak.
 g.stats["daily"] = {"best": 3450, "distance": 320, "treats": 0, "seconds": 0, "runs": 4}
 g.mode = "daily"; g.start_level(); g.spawn_time = 999.0
 g.distance = 220.0; g.score = 2100; g.elapsed = 140.0; g.hearts = 2; g.collected = 7
 g.toggle_pause()
 for i in range(3): await process_frame
 offscreen(g, "daily pause")
 g.toggle_pause()
 # Endless results with gold + tape + near misses.
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "normal"; g.start_level(); g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 1
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(3): await process_frame
 offscreen(g, "endless results")
 # Daily results, uncleared with a streak.
 g.stats["daily"] = {"best": 3450, "distance": 320, "treats": 0, "seconds": 0, "runs": 4}
 g.stats["daily_streak"] = 6
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.mode = "daily"; g.start_level(); g.spawn_time = 999.0
 g.distance = 180.0; g.score = 1500; g.elapsed = 120.0; g.hearts = 1
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(3): await process_frame
 offscreen(g, "daily results")
 quit()
