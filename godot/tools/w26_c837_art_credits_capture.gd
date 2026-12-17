extends SceneTree
# Open Art Credits via Settings and capture the panel with its Close button.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.open_settings()
 await process_frame
 var button = g.popup_stack.back().get_child(0).get_child(0).get_child(2)
 if button.text != "ART CREDITS":
  quit(1)
  return
 button.pressed.emit()
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 var img = root.get_viewport().get_texture().get_image()
 if img == null:
  quit(1)
  return
 print("CREDITS open; focus=", root.gui_get_focus_owner().text)
 quit(0 if img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
