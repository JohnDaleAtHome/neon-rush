extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.save_checkpoint()
 g.return_menu()
 g.fresh_button.pressed.emit()
 for i in range(8): await process_frame
 assert(not g.running and g.fresh_button.text == "ERASE STORY SAVE & RESTART?" and g.panel.modulate.a == 1.0)
 assert(OS.get_cmdline_user_args()[2] in g.message.text and "Switch modes to cancel." in g.message.text)
 assert(g.level == 5 and g.pieces.size() == 5)
 print("STATUS ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.message.text.replace("\n", " "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
