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
 g.mode = "mission"
 g.start_level()
 g.hearts = 1
 g.hurt()
 assert(not g.running and g.history.size() == 1)
 for leave_early in [true, false]:
  g.start_level()
  g.rng.seed = 2165
  g.spawn_time = 999.0
  g.mission_phase = 2
  g.boss = g.create_guardian()
  g.boss_hp = 1
  g.boss_clock = 2.39
  g._process(0.02)
  g.lane = g.boss_lane
  g.player.position.x = g.LANES[g.lane]
  g.boss.position.x = g.player.position.x
  g.input_action(3)
  for i in range(18): g._process(1.0 / 60.0)
  assert(g.finale and g.boss_hp == 0)
  if leave_early:
   g.toggle_pause()
   g.request_discard("menu")
   g.request_discard("menu")
  else:
   for i in range(360): g._process(1.0 / 60.0)
  assert(not g.running)
 assert(g.stats.mission.completions == 2 and g.history.size() == 3)
 assert(g.history[0].outcome.begins_with("Mission complete!") and g.history[1].outcome == "Mission cleared · Left Starlight early")
 var original := g.stats_csv() as String
 g.open_stats()
 for i in range(8): await process_frame
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 var recent := list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0] as Label
 assert(recent.text.count("MISSION\u00a0CLEAR") == (2 if after else 0))
 assert(recent.text.split("\n")[3].begins_with("MISSION  "))
 assert(g.stats.mission.completions == 2 and g.stats_csv() == original)
 print("Recent Mission clears: ", recent.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2165-recent-mission-clears-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
