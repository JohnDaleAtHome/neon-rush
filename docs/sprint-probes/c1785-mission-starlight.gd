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
 var args := OS.get_cmdline_user_args()
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(("END STARLIGHT & EXIT?" in body.text and "END STARLIGHT & RESTART?" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = int(sc.get_v_scroll_bar().max_value)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.toggle_pause()
 g.fresh_button.pressed.emit()
 assert(g.fresh_button.text == "END STARLIGHT & RESTART?")
 g.menu_button.pressed.emit()
 assert(g.menu_button.text == "END STARLIGHT & EXIT?" and "Mission clear counts in Browser Stats." in g.message.text)
 var final_score := int(g.score)
 g.menu_button.pressed.emit()
 assert(not g.running and g.stats.get("mission", {}).get("completions", 0) == 1)
 assert(g.history[0].mode == "mission" and g.history[0].score == final_score)
 print("VERIFIED Mission exit keeps the clear and final score with the caught star; both confirm labels match Help")
 quit()
