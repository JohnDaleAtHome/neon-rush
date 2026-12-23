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
 for i in range(8): await process_frame
 g.set_process(false)
 g.spawn_time = 99.0
 g.mission_cores = 6
 g._process(1.0 / 60.0)
 var guardian := OS.get_cmdline_user_args()[3] == "guardian"
 if guardian:
  for i in range(1081): g._process(1.0 / 60.0)
  assert(g.mission_phase == 2 and g.boss_hp > 0 and not g.finale)
 else:
  g.mission_time = 11.0
  assert(g.mission_phase == 1 and not g.finale)
 g.elapsed = 38.0
 g.distance = 181.0
 g.score = 1284.0
 g.update_hud()
 g.toggle_pause()
 if guardian: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mode == "mission" and not g.finale and g.mission_phase == (2 if guardian else 1) and g.mission_cores == 6)
 assert(g.action.text == "KEEP RUN")
 assert(g.fresh_button.text == "DISCARD & RESTART?" if guardian else g.menu_button.text == "DISCARD & EXIT TO MENU?")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
