extends SceneTree
# Render a recorded Mission score and clear count in the mode picker.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats.clear()
 g.stats.mission = {"best": 12345, "completions": 12}
 g.refresh_mode_bests()
 g.mode_select.select(5)
 g.mode_select.item_selected.emit(5)
 for i in range(4): await process_frame
 g.mode_select.show_popup()
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 var img = root.get_viewport().get_texture().get_image()
 quit(0 if img != null and img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
