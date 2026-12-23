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
 g.set_process(false)
 g.rng.seed = 1670
 seed(1670)
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 15.0
 g.distance = 184.8
 g.hearts = 1
 if g.level == 0: g.dew = 6
 g.begin_unlock()
 var cutoff := 3.1 if restart else 4.8
 while g.unlock_time < cutoff: g.update_unlock(1.0 / 60.0)
 var frozen: float = g.unlock_time
 assert(g.crossing_seconds_left() == (2 if restart else 1))
 g.toggle_pause()
 if restart: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.unlock and g.pieces.size() == g.level and g.unlock_time == frozen and g.action.text == "KEEP RUN")
 assert(g.message.text.ends_with(args[2]), g.message.text)
 assert("You lose the unsaved %s." % g.PIECES[g.level] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
