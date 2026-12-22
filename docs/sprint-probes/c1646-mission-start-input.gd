extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = OS.get_cmdline_user_args()[3] == "buttons"
 g.stats["mission"] = {"best": 123456789}
 g.refresh_mode_bests()
 var idx: int = g.mode_names.find("mission")
 g.mode_select.select(idx)
 g.mode_select.item_selected.emit(idx)
 for i in range(8): await process_frame
 assert(not g.running and g.action.text == "START MISSION")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.message.text.replace("\n", " "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
