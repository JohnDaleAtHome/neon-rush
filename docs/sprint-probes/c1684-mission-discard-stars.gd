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
 g.mission_cores = 6
 g.mission_phase = 2
 g.boss_hp = 0
 g.begin_finale()
 g.star_storm.age = 3.1 if restart else 1.2
 g.finale_stars = 1 if restart else 3
 g.distance = 184.8
 g.collected = 5
 g.score = 1520.0 + 10 * g.finale_stars
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mission_phase == 2 and g.finale and g.finale_stars == (1 if restart else 3) and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 assert("Mission clear counts in Browser Stats." in g.message.text)
 var old: String = "Run score keeps +%d bonus pts." % (10 * g.finale_stars)
 var fresh := "Score keeps 1 star (+10 pts)." if restart else "Score keeps 3 stars (+30 pts)."
 assert(g.message.text.ends_with(old if args[3] == "before" else fresh), g.message.text)
 var button: Button = g.fresh_button if restart else g.menu_button
 assert(button.text.begins_with("END STARLIGHT"))
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
