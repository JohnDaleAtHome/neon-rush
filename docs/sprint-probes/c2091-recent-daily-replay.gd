extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.motion_system = false
 g.options.motion = true
 g.options.sound = false
 g.mode = "daily"
 for pts in [830, 740]:
  g.start_level()
  g.spawn_time = 999.0
  g.distance = g.DAILY_GOAL - 0.05
  g.score = pts
  g._process(0.025)
  assert(not g.running)
 assert(g.history.size() == 2 and g.stats.daily_streak == 1)
 g.open_stats()
 for i in range(10): await process_frame
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 for child in list.get_children():
  if child is Label and child.text.begins_with("RECENT RUNS"): print("RECENT: ", child.text.replace("\n", " | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2091-recent-daily-replay-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
