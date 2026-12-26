extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var destination := "restart" if args[1] == "portrait" else "menu"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 7
 g.stats["daily"] = {"best": 1234, "distance": 300, "treats": 8, "seconds": 31, "runs": 2}
 g.start_level()
 g.spawn_time = 999.0
 g.elapsed = 44.0
 g.distance = 282.0
 g.score = 810.0
 g.collected = 5
 g.update_hud()
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
 g.request_discard(destination)
 assert(g.action.text == "KEEP RUN" and "Today's clear and 7-day streak are kept." in g.message.text)
 var confirmation: String = g.message.text
 g.stats["daily_last_date"] = g.date_days_ago(1)
 var prior_seed := hash(g.date_days_ago(1)) & 0x7fffffff
 g.rng.seed = prior_seed
 var records: Dictionary = g.stats.duplicate(true)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 g._process(0.4) # Settle the visual fade only; the attempt remains frozen.
 for i in range(6): await process_frame
 assert(g.running and g.paused and g.discard_pending == destination and g.action.text == "KEEP RUN")
 assert(g.distance == 282.0 and g.elapsed == 44.0 and g.rng.seed == prior_seed and g.stats == records and g.score == 810.0)
 if after:
  assert(g.action.has_focus())
  assert("Prior route: 18m to today's clear." in g.message.text and "Day 8 is still possible with a clear today." in g.message.text, g.message.text)
  assert("replay" not in g.message.text and "streak are kept" not in g.message.text and "Cleared" not in g.hud.text)
  assert(("Restart at 0m on today's new route." in g.message.text) == (destination == "restart"))
 else:
  assert(g.message.text == confirmation and "Cleared" in g.hud.text)
 print("Daily confirmation: ", g.message.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2184-daily-confirm-rollover-%s-%s.png" % [args[0], args[1]]) == OK)
 g.on_action()
 for i in range(150):
  if not g.running: break
  g._process(0.016)
 assert(not g.running and g.stats.daily_streak == 8 and g.stats.daily_last_date == g.daily_date() and g.stats.daily.runs == 3)
 print("Daily clear: prior seed retained, day ", g.stats.daily_streak, " saved once.")
 quit()
