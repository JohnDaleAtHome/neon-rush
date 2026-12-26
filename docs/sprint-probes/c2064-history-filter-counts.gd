extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 for key in ["story", "normal", "normal", "daily"]:
  g.history.append({"mode":key,"score":194,"distance":89,"treats":3,"seconds":18})
 g.open_stats()
 for i in range(8): await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 var filter: OptionButton
 for child in sc.get_child(0).get_children():
  if child is OptionButton and child.text == "History: all modes":
   filter = child
   break
 assert(is_instance_valid(filter))
 for i in range(filter.item_count): print("FILTER: ", filter.get_item_text(i))
 sc.ensure_control_visible(filter)
 for i in range(8): await process_frame
 filter.show_popup()
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2064-filters-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
