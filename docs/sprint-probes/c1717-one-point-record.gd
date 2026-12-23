extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var daily := args[1] == "restart"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily" if daily else "normal"
 g.stats.erase(g.mode)
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 6.0
 g.distance = 12.0
 g.collected = 0
 g.score = 1.0
 g.update_hud()
 g.toggle_pause()
 if daily: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 var note := ("First Daily score: 1 pt." if daily else "1 pt will set your first record.")
 assert((note in g.message.text) == (args[2] == "after"), g.message.text)
 assert(("1 pts" in g.message.text) == (args[2] == "before"), g.message.text)
 assert(g.stats.get(g.mode, {}).get("best", 0) == 0 and g.running and g.paused)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED preview only; nothing saved before confirmation")
 quit()
