extends SceneTree
func _init(): call_deferred("run")
func finish_to_goal(g, dist: float) -> void:
 g.spawn_time = 999.0
 g.distance = dist
 g.score = 1680
 g.elapsed = 38
 g._process(0.05)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.stats.daily = {"best": 1200, "distance": 300, "treats": 9, "seconds": 40, "runs": 4}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 2
 g.start_level()
 finish_to_goal(g, 299.9)
 print("CLEAR row: ", g.message.text.split("\n")[0], " | outcome=", str(g.history[0].get("outcome","")))
 g.start_level()
 finish_to_goal(g, 299.9)
 print("REPLAY row: ", g.message.text.split("\n")[0], " | outcome=", str(g.history[0].get("outcome","")))
 g.open_stats()
 for i in range(3): await process_frame
 for node in g.get_children():
  pass
 var jump = _find_button(g, "VIEW FULL RUN HISTORY")
 if jump != null:
  jump.pressed.emit()
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2078-daily-replay-history-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
func _find_button(node, label: String) -> Button:
 for child in node.get_children():
  if child is Button and child.text == label: return child
  var found = _find_button(child, label)
  if found != null: return found
 return null
