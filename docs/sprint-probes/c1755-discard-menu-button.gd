extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.distance = 112.7
 g.toggle_pause()
 var expected := "DISCARD RUN / MAIN MENU" if args[1] == "before" else "DISCARD RUN & GO TO MENU"
 if args[2] == "restart": g.request_discard("restart")
 assert(g.menu_button.text == expected and g.paused and g.running)
 for i in range(8): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.request_discard("menu")
 assert(g.menu_button.text == "DISCARD & EXIT TO MENU?" and g.paused and g.running and g.distance == 112.7)
 g.on_action()
 assert(g.running and not g.paused and g.distance == 112.7)
 print("VERIFIED ", expected, "; separate confirmation, Keep Run preserves distance")
 quit()
