extends SceneTree
# Render the Daily run clock before a clear and on a replay.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 g.mode = "daily"
 var replay := OS.get_cmdline_user_args()[1] == "844x390"
 g.stats.erase("daily_last_date")
 g.stats.erase("daily")
 g.start_level()
 if replay:
  g.spawn_time = 999.0
  g.distance = g.DAILY_GOAL - 0.05
  g.score = 1842
  g._process(0.025)
  assert(not g.running and g.stats.daily_last_date == g.daily_date() and g.stats.daily.best >= 1842)
  g.start_level()
 g.stop_audio()
 g.running = true
 g.distance = 299.8 if replay else 283.1
 g.shield = replay
 assert(g.hearts == 3)
 g.score = 1284
 g.collected = 7
 g.elapsed = 68.9 if replay else 16.9
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
