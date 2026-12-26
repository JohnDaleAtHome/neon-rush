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
 g.stats.daily = {"best": 1200, "distance": 240, "treats": 6, "seconds": 30, "runs": 3}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 2
 g.start_level()
 g.spawn_time = 999.0
 g.distance = 288.0
 g.score = 1450
 g.elapsed = 42
 g.collected = 8
 for i in range(4): g._process(0.016)
 var gt = g.get("goal_tape")
 var goal_present: bool = gt != null and is_instance_valid(gt)
 print("GOAL TAPE: present=", goal_present, " z=", gt.position.z if goal_present else 0.0, " gold=", g.best_tape.position.z if g.best_tape != null else "none", " hud=", g.hud.text.replace("\n", " | "))
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2076-daily-goal-tape-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
