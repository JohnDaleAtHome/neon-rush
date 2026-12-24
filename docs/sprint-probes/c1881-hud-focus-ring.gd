extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(4): await process_frame
 g.mode = "chase"; g.start_level()
 for i in range(60): await process_frame
 g.spawn_time = 999.0
 g.pause_button.grab_focus()
 for i in range(6): await process_frame
 var sb = g.pause_button.get_theme_stylebox("focus")
 print("PAUSE_RING=", sb.border_width_left if sb is StyleBoxFlat else "none", " focused=", g.pause_button.has_focus())
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
