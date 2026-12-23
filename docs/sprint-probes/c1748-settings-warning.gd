extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var warning: Label = get_nodes_in_group("storage_warning_labels")[0]
 assert(not warning.visible)
 var help: Button
 for child in list.get_children():
  if child is Button and child.text == "HOW TO PLAY": help = child
 assert(help != null)
 if args[1] != "healthy": g.set_storage_warning()
 for i in range(8): await process_frame
 assert(g.popup_stack.size() == 1)
 assert((warning.get_index() < help.get_index()) == (args[2] == "after"))
 if args[1] != "healthy":
  assert(warning.visible and warning.text == g.STORAGE_CAUTION)
  assert(scroll.get_global_rect().encloses(warning.get_global_rect()))
 else:
  assert(not warning.visible)
 print("STATUS warning_visible=", warning.visible, " warning_y=", warning.position.y, " help_y=", help.position.y)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
