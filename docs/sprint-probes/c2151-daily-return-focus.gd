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
 var index: int = g.mode_names.find("daily")
 g.mode_select.select(index)
 g.stats["daily"] = {"best": 3450, "runs": 7}
 g.stats["daily_streak"] = 7
 g.stats["daily_last_date"] = g.daily_date()
 g.refresh_mode_bests()
 g.return_menu()
 for i in range(6): await process_frame
 assert(g.action.text == "REPLAY DAILY" and "7-day streak safe" in g.message.text)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
 # Stage the date relationship the open game would see after a midnight.
 g.stats["daily_last_date"] = g.date_days_ago(1)
 var saved: Dictionary = g.stats.duplicate(true)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 for i in range(6): await process_frame
 assert(g.action.text == ("START DAILY" if after else "REPLAY DAILY"))
 assert(("8 days in a row" in g.message.text) == after)
 assert(("Day 8 goal" in g.mode_select.get_item_text(index)) == after)
 assert(g.action.has_focus() and g.stats == saved and not g.running)
 print("Daily focus: ", g.action.text, " / ", g.mode_select.get_item_text(index), " / ", g.message.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2151-daily-return-focus-%s-%s.png" % [args[0], args[1]]) == OK)
 g.on_action()
 assert(g.running and g.rng.seed == g.daily_seed() and g.stats == saved)
 quit()
