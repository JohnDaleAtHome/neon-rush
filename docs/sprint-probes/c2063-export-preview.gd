extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.history = []
 g.open_stats()
 for i in range(8): await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 for child in sc.get_child(0).get_children():
  if child is HBoxContainer and child.get_child(0) is Button and child.get_child(0).text == "EXPORT JSON":
   var note = child.get_parent().get_child(child.get_index() - 1)
   print("EXPORT PREVIEW: ", note.text.replace("\n", " | "))
   sc.ensure_control_visible(child)
   break
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2063-export-preview-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
