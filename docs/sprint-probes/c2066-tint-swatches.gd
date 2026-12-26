extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.color = "mint"
 g.open_settings()
 for i in range(8): await process_frame
 var scroll: ScrollContainer = g.popup_stack.back().get_child(0)
 var tint: OptionButton
 for child in scroll.get_child(0).get_children():
  if child is OptionButton and child.get_item_text(0) == "Runner tint: pink":
   tint = child
   break
 assert(is_instance_valid(tint))
 scroll.ensure_control_visible(tint)
 for i in range(8): await process_frame
 tint.show_popup()
 for i in range(8): await process_frame
 for i in range(tint.item_count):
  var tex := tint.get_item_icon(i)
  print("TINT: ", tint.get_item_text(i), " icon=", tex.get_image().get_pixel(8, 8).to_html(false) if tex else "none")
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2066-tint-swatches-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
