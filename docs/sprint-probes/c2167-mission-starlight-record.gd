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
 var after := args[0] == "after"
 var destination := "restart" if args[1] == "landscape" else "menu"
 var warning := "1,284 pts will count as a new best." if destination == "restart" else "1,284 pts will set your first record."
 var old_best := 1000 if destination == "restart" else 0
 g.stats["mission"] = {"best":old_best,"distance":0,"treats":0,"seconds":0,"runs":0}
 g.score = 1284.0
 g.update_hud()
 g.toggle_pause()
 g.request_discard(destination)
 assert("Mission clear counts in Browser Stats." in g.message.text and "Score keeps 1 star (+10 pts)." in g.message.text)
 assert((warning in g.message.text) == after)
 assert(g.stats.mission.best == old_best and g.history.is_empty())
 g._process(0.4)
 for i in range(6): await process_frame
 print("Mission Starlight record: ",g.message.text.replace("\n"," / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2167-mission-starlight-record-%s-%s.png" % [args[0],args[1]]) == OK)
 g.request_discard(destination)
 assert(g.stats.mission.completions == 1 and g.stats.mission.best == 1284)
 assert(g.history.size() == 1 and g.history[0].score == 1284 and g.history[0].outcome == "Mission cleared · Left with 1 bonus star")
 quit()
