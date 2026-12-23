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
 g.mode = "story"
 g.level = 2 if restart else 0
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 13.0
 g.distance = 120.8
 g.collected = 4
 g.dew = 3
 g.stats.erase("story")
 if restart: g.stats.story = {"best": 900, "distance": 89, "treats": 3, "seconds": 10, "runs": 1, "reunions": 1}
 g.score = 1439.0
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.level == (2 if restart else 0) and g.action.text == "KEEP RUN")
 assert(g.message.text.ends_with("2 of 5 bridge pieces kept." if restart else "No Story checkpoint yet."))
 var note := "1,439 pts will count as a new best." if restart else "1,439 pts will set your first record."
 assert((note in g.message.text) == (args[2] == "after"), g.message.text)
 assert(int(g.stats.get("story", {}).get("best", 0)) == (900 if restart else 0))
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 assert(g.stats.story.best == 1439 and g.history[0].score == 1439 and g.history[0].outcome.begins_with("discarded"))
 assert(int(g.stats.story.get("reunions", 0)) == (1 if restart else 0) and g.pieces.size() == (2 if restart else 0))
 print("VERIFIED 1,439 pts saved on confirmation; checkpoint and Reunion count unchanged")
 quit()
