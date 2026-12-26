extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.hand = "left"
 print("VIEWPORT: ", root.get_visible_rect().size)
 g.open_settings()
 for i in range(8): await process_frame
 var scroll: ScrollContainer = g.popup_stack.back().get_child(0)
 var list = scroll.get_child(0)
 for child in list.get_children():
  if child is OptionButton and child.get_item_text(0) == "Button position: centered":
   var note = list.get_child(child.get_index() + 1)
   scroll.ensure_control_visible(note)
   print("HAND NOTE: ", note.text.replace("\n", " | "))
   break
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2067-button-position-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
