extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 99.0
 g.mission_cores = 6
 g._process(1.0 / 60.0)
 for i in range(1081): g._process(1.0 / 60.0)
 assert(g.mission_phase == 2 and not g.finale)
 g.boss_hp = 1
 g.boss_clock = 2.39
 g._process(0.02)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.finale and g.boss_hp == 0)
 var star = g.box(Vector3.ONE * 0.5, Vector3(g.player.position.x, 1.0, 0.0), Color.GOLD)
 star.set_meta("kind", "star")
 g.entities.append(star)
 g._process(0.001)
 assert(g.finale_stars == 1)
 var score := int(g.score)
 g.toggle_pause()
 g.request_discard("menu")
 assert("Mission clear counts in Browser Stats." in g.message.text and "Score keeps 1 star (+10 pts)." in g.message.text)
 g.request_discard("menu")
 assert(g.stats.mission.completions == 1 and g.history.size() == 1 and g.history[0].score == score)
 var expected := "Mission cleared · Left with 1 bonus star" if args[0] == "after" else "discarded"
 print("MISSION exit history: ", g.history[0].outcome, "; clear count=",g.stats.mission.completions," score=",score)
 assert(g.history[0].outcome == expected and expected in g.stats_csv())
 g.open_stats()
 for i in range(4): await process_frame
 var launch := find_button(g, "VIEW FULL RUN HISTORY")
 assert(is_instance_valid(launch))
 launch.pressed.emit()
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2114-mission-clear-history-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
func find_button(node, label: String) -> Button:
 for child in node.get_children():
  if child is Button and child.text == label: return child
  var found := find_button(child, label)
  if found != null: return found
 return null
