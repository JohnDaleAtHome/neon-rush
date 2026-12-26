extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 for mode in ["story", "normal", "chase", "mission"]:
  g.stats[mode] = {"best":1050,"distance":320,"runs":2}
 g.set_storage_warning()
 for i in range(8): await process_frame
 var notice = g.popup_stack.back().get_child(0).get_child(0)
 for child in notice.get_children():
  if child is Button and child.text == "OPEN THIS BROWSER STATS":
   child.grab_focus()
   child.pressed.emit()
   break
 for i in range(12): await process_frame
 var scroll = g.popup_stack.back().get_child(0)
 print("WARNING ROUTE: focus=", root.gui_get_focus_owner().text, " scroll=", scroll.scroll_vertical)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2071-save-export-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
