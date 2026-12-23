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
 var mint = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.0), Color.MINT_CREAM)
 mint.set_meta("kind", "shield")
 g.entities.append(mint)
 g._process(0.001)
 assert(g.shield)
 g.distance = 45.0 if restart else 110.0
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.rng.seed != g.daily_seed() and g.distance == (45.0 if restart else 110.0) and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[2 if restart else 1] == args[2], g.message.text)
 assert(not restart or g.message.text.split("\n")[1] == "Restart at 0m on today's new route.")
 assert(("Today's clear and 4-day streak are kept." if restart else "Clear today for a 2-day streak.") in g.message.text)
 var loss := "Restart loses your mint shield." if restart else "Exit loses your mint shield."
 assert((loss in g.message.text) == (args[3] == "after"), g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 if restart: g.fresh_button.pressed.emit()
 else:
  g.menu_button.pressed.emit()
  assert(not g.running)
  g.on_action()
 assert(g.running and not g.paused and not g.shield and g.rng.seed == g.daily_seed())
 assert(int(g.stats.daily_streak) == (4 if restart else 1))
 print("VERIFIED new Daily run has no mint shield; streak unchanged")
 quit()
