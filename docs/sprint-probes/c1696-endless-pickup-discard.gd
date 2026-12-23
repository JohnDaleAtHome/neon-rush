extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 var restart := args[1] == "restart"
 g.mode = "hard" if restart else "normal"
 g.stats.clear()
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.spawn_time = 999.0
 for kind in (["orb", "orb", "orb"] if restart else ["shield", "orb", "orb", "orb"]):
  var item = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.0), Color.WHITE)
  item.set_meta("kind", kind)
  g.entities.append(item)
 g._process(0.001)
 assert(g.shield == not restart and g.magnet_time > 0.0 and g.collected == 3)
 g.elapsed = 25.0
 g.distance = 120.8
 g.score = 2234.0
 g.update_hud()
 g.toggle_pause()
 var button: Button = g.fresh_button if restart else g.menu_button
 button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and not g.run_goal and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == "Keep Run: 130m and 7 treats to Gold.", g.message.text)
 assert("2,234 pts will set your first record." in g.message.text)
 var loss := "Restart loses your magnet." if restart else "Exit loses shield and magnet."
 assert((loss in g.message.text) == (args[2] == "after"), g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.action.pressed.emit()
 assert(g.shield == not restart and g.magnet_time > 0.0 and not g.paused)
 g.toggle_pause()
 button.pressed.emit()
 button.pressed.emit()
 if not restart:
  assert(not g.running)
  g.on_action()
 assert(g.running and not g.paused and not g.shield and g.magnet_time == 0.0 and int(g.stats[g.mode].best) == 2234)
 print("VERIFIED Keep Run retains pickups; a new run clears them and keeps the record")
 quit()
