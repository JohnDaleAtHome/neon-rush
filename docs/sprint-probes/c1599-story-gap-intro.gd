extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.refresh_mode_bests()
 g.options.banners = true
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 for i in range(8): await process_frame
 assert(g.running and not g.paused and g.message.text.contains("Shadow:") and OS.get_cmdline_user_args()[3] in g.message.text and "All-lane gap:" in g.message.text)
 print("HELP ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
