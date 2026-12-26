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
 g.options.buttons = args[1] == "portrait"
 g.update_hud()
 g.toggle_pause()
 var after := args[0] == "after"
 var restart := args[1] == "landscape"
 var destination := "restart" if restart else "menu"
 var selected: Button = g.fresh_button if restart else g.menu_button
 var restart_label := "END STARLIGHT & RESTART" if after else "RESTART RUN"
 var menu_label := "END STARLIGHT & GO TO MENU" if after else "DISCARD RUN & GO TO MENU"
 assert(g.fresh_button.text == restart_label and g.menu_button.text == menu_label)
 for i in range(6): await process_frame
 assert(root.gui_get_focus_owner() == g.action)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2169-starlight-pause-actions-%s-%s.png" % [args[0],args[1]]) == OK)
 var old_score: int = int(g.score)
 var old_age: float = g.star_storm.age
 selected.pressed.emit()
 assert(g.discard_pending == destination and g.action.text == "KEEP RUN" and g.history.is_empty())
 assert(selected.text == ("END STARLIGHT & RESTART?" if restart else "END STARLIGHT & EXIT?"))
 assert(g.cancel_pause_discard() and g.star_storm.age == old_age and g.history.is_empty())
 assert(g.fresh_button.text == restart_label and g.menu_button.text == menu_label and root.gui_get_focus_owner() == g.action)
 selected.pressed.emit()
 selected.pressed.emit()
 assert(g.history.size() == 1 and g.stats.mission.completions == 1 and g.history[0].score == old_score)
 assert(g.history[0].outcome == "Mission cleared · Left with 1 bonus star" and not g.paused and g.running == restart)
 print("Starlight actions: ",restart_label, " / ",menu_label, "; confirm still saves one clear and one star")
 quit()
