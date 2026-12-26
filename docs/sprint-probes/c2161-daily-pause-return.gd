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
 g.options.light = true
 g.mode = "daily"
 g.stats["daily_streak"] = 7
 g.stats["daily_last_date"] = g.daily_date()
 g.start_level()
 g.elapsed = 44.0
 g.distance = 282.0
 g.score = 810.0
 g.collected = 5
 g.update_hud()
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
 assert(g.paused and "Daily replay: 18m to finish" in g.message.text)
 # Stage the calendar and seed relationship that a midnight would produce.
 g.stats["daily_last_date"] = g.date_days_ago(1)
 var old_seed := hash(g.date_days_ago(1)) & 0x7fffffff
 g.rng.seed = old_seed
 var records: Dictionary = g.stats.duplicate(true)
 g._process(0.4)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 for i in range(6): await process_frame
 assert(g.running and g.paused and g.action.text == "RESUME RUN" and g.action.has_focus())
 assert(g.distance == 282.0 and g.elapsed == 44.0 and g.rng.seed == old_seed and g.stats == records)
 assert(("Goal: reach 300m" if after else "Cleared") in g.hud.text)
 assert(("Prior route: 18m to today's clear" if after else "Daily replay: 18m to finish") in g.message.text)
 assert(("Today's clear and 7-day streak are kept." in g.message.text) != after)
 print("Daily pause return: ", g.message.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2161-daily-pause-return-%s-%s.png" % [args[0], args[1]]) == OK)
 g.request_discard("restart")
 var pending: String = g.message.text
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.discard_pending == "restart" and g.message.text == pending and g.action.text == "KEEP RUN")
 quit()
