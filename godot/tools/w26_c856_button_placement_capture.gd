extends SceneTree
# Frame the touch button placement selector and its three choices in Settings.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.open_settings()
 for i in range(4): await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 var list = sc.get_child(0)
 for row in list.get_children():
  if not row is OptionButton or not row.get_item_text(0) in ["Controls: center", "Touch buttons: centered", "Button position: centered"]: continue
  sc.scroll_vertical = int(row.position.y) - 25
  for i in range(4): await process_frame
  row.show_popup()
  for i in range(4): await process_frame
  await RenderingServer.frame_post_draw
  var img = root.get_viewport().get_texture().get_image()
  print("BUTTON PLACEMENT ", row.get_item_text(0), " | ", row.get_item_text(1), " | ", row.get_item_text(2))
  quit(0 if img != null and img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
  return
 quit(1)
