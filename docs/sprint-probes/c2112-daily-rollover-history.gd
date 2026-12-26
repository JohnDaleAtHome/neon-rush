extends SceneTree
func _init(): call_deferred("run")
func finish_route(g) -> void:
 g.spawn_time = 999.0
 g.distance = g.DAILY_GOAL - 0.05
 g.elapsed = 38.0
 g.score = 1650.0
 g._process(0.025)
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 7
 g.start_level()
 g.rng.seed = hash(g.date_days_ago(1)) & 0x7fffffff
 assert(g.rng.seed != g.daily_seed())
 finish_route(g)
 assert(not g.running and g.stats.daily_streak == 8 and g.stats.daily_last_date == g.daily_date())
 assert("Next run uses today's new route." in g.message.text and "Cleared on the prior route." in g.message.text and g.action.text == "REPLAY DAILY")
 var expected := "Daily ritual cleared on the prior route" if args[0] == "after" else "Daily ritual cleared - a new seeded run arrives tomorrow"
 print("DAILY prior route history: ", g.history[0].outcome)
 assert(g.history[0].outcome == expected and expected in g.stats_csv())
 g.on_action()
 assert(g.running and g.rng.seed == g.daily_seed())
 finish_route(g)
 assert(not g.running and g.stats.daily_streak == 8 and g.history.size() == 2)
 assert(g.history[0].outcome == g.DAILY_REPLAY_FINISH_OUTCOME and g.history[1].outcome == expected)
 g.open_stats()
 for i in range(4): await process_frame
 var launch := find_button(g, "VIEW FULL RUN HISTORY")
 assert(is_instance_valid(launch))
 launch.pressed.emit()
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2112-rollover-history-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
func find_button(node, label: String) -> Button:
 for child in node.get_children():
  if child is Button and child.text == label: return child
  var found := find_button(child, label)
  if found != null: return found
 return null
