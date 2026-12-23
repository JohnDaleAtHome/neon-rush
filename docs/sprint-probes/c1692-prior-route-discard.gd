extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 var restart := args[1] == "restart"
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date() if restart else g.date_days_ago(1)
 g.stats["daily_streak"] = 4 if restart else 1
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.distance = 45.0 if restart else 110.0
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 g.collected = 5
 g.score = 13.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.rng.seed != g.daily_seed() and g.distance == (45.0 if restart else 110.0) and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[2 if restart else 1] == args[2], g.message.text)
 assert(not restart or g.message.text.split("\n")[1] == "Restart at 0m on today's new route.")
 assert(g.message.text.ends_with("Today's clear and 4-day streak are kept." if restart else "Clear today for a 2-day streak."))
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
