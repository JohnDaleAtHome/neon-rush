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
 g.mode = "chase"
 g.stats.erase(g.mode)
 if restart: g.stats[g.mode] = {"best": 1300, "runs": 1}
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.distance = 100.0
 g.collected = 5
 g.score = 1826.0 if restart else 248.0
 g.shadow_gap = 4.2
 g.shield = true
 g.magnet_time = 1.4
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and int(g.stats.get(g.mode, {}).get("best", 0)) == (1300 if restart else 0) and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 assert(g.message.text.split("\n").size() == ((5 if restart else 3) + (1 if args[3] == "after" else 0)))
 assert(g.message.text.ends_with("Restart refills to 3 hearts." if restart else "Exit loses shield and magnet."))
 if args[3] == "after":
  assert(g.message.text.split("\n")[2] == ("1,826 pts will count as a new best." if restart else "248 pts will set your first record."))
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
