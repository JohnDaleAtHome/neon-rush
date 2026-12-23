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
 g.mode = "mission"
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.mission_cores = 3 if restart else 0
 g.distance = 184.8
 g.collected = 5
 g.stats.erase("mission")
 if restart: g.stats.mission = {"best": 1100, "distance": 100, "treats": 3, "seconds": 12, "runs": 1}
 g.score = 1284.0
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mission_phase == 0 and g.mission_cores == (3 if restart else 0) and g.hearts == 1 and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == ("Keep Run: 3 mochi to Frost Crossing." if restart else "Keep Run: 6 mochi to Frost Crossing."), g.message.text)
 assert(g.message.text.ends_with("Lose 3 mochi. Restart at 0 of 6.") if restart else not g.message.text.contains("Lose "))
 var note := "1,284 pts will count as a new best." if restart else "1,284 pts will set your first record."
 assert((note in g.message.text) == (args[2] == "after"), g.message.text)
 assert(int(g.stats.get("mission", {}).get("best", 0)) == (1100 if restart else 0))
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 assert(g.stats.mission.best == 1284 and g.history[0].score == 1284 and g.history[0].outcome.begins_with("discarded"))
 print("VERIFIED 1,284 pts saved on confirmation")
 quit()
