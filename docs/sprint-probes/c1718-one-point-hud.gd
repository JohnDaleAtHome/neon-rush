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
 g.mode = "normal"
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
 for i in range(8): await process_frame
 assert(("1 pt\n" in g.hud.text) == (args[2] == "after") and ("1 pts" in g.hud.text) == (args[2] == "before"), g.hud.text)
 assert(("1 pt - 12m" in g.message.text) == (args[2] == "after") and ("1 pts - 12m" in g.message.text) == (args[2] == "before"), g.message.text)
 print("STATUS ", g.hud.text.replace("\n", " | "), " // ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED pause only; nothing saved")
 quit()
