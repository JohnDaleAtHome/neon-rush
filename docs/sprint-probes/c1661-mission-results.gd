extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "mission"
 g.level = 0
 g.start_level()
 g.set_process(false)
 g.rng.seed = 1661
 seed(1661)
 for i in range(8): await process_frame
 g.set_process(false)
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
 var near_end := OS.get_cmdline_user_args()[3] == "near"
 if near_end:
  while g.star_storm.age < 3.8: g._process(1.0 / 60.0)
 var frozen: float = g.star_storm.age
 assert(g.starlight_seconds_left() == (2 if near_end else 5))
 g.toggle_pause()
 if near_end: g.menu_button.pressed.emit()
 else: g.fresh_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "mission" and g.finale and g.boss_hp == 0)
 assert(g.star_storm.age == frozen and g.action.text == "KEEP RUN")
 assert(g.menu_button.text == "END STARLIGHT & EXIT?" if near_end else g.fresh_button.text == "END STARLIGHT & RESTART?")
 assert("Mission clear counts in Browser Stats." in g.message.text)
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
