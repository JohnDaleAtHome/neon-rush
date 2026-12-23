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
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 17.0 if restart else 14.0
 g.boss_hp = 0
 g.begin_finale()
 g.star_storm.age = 3.1 if restart else 1.2
 g.finale_stars = 1 if restart else 3
 g.distance = 184.8
 g.collected = 5
 g.score = 132.0 + g.starlight_points()
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.level == 5 and g.finale and g.finale_stars == (1 if restart else 3) and g.pieces.size() == 5 and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 assert(g.message.text.ends_with("5 of 5 bridge pieces kept."))
 assert("Ending now skips the Reunion." in g.message.text)
 var stars := "Score keeps 1 star (+10 pts)." if restart else "Score keeps 3 stars (+30 pts)."
 assert((stars in g.message.text) == (args[3] == "after"), g.message.text)
 var button: Button = g.fresh_button if restart else g.menu_button
 assert(button.text.begins_with("END STARLIGHT"))
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 var old_reunions := int(g.stats.get("story", {}).get("reunions", 0))
 var score_kept := int(g.score)
 button.pressed.emit()
 assert(g.history[0].score == score_kept and g.history[0].mode == "story" and g.history[0].outcome.begins_with("discarded"))
 assert(int(g.stats.story.get("reunions", 0)) == old_reunions and g.pieces.size() == 5)
 print("RETAINED ", g.history[0].score, " pts, no Reunion recorded")
 quit()
