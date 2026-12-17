extends SceneTree
# Frame lane swipe settings in Settings.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.gold_unlocked = false
 g.open_settings()
 for i in range(4): await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 sc.scroll_vertical = 620
 for i in range(4): await process_frame
 for child in sc.get_child(0).get_children():
  if child is OptionButton and child.get_item_count() == 3 and child.get_item_text(0).begins_with("Lane "):
   child.show_popup()
   break
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 var img = root.get_viewport().get_texture().get_image()
 print("SWIPE SETTINGS scroll=", sc.scroll_vertical)
 quit(0 if img != null and img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
