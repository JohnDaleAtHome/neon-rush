extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 7
 g.stats["daily"] = {"best": 1234500}
 g.refresh_mode_bests()
 var idx: int = g.mode_names.find("daily")
 g.mode_select.select(idx)
 g.mode_select.item_selected.emit(idx)
 for i in range(8): await process_frame
 assert(not g.running and g.action.text == "REPLAY DAILY")
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
