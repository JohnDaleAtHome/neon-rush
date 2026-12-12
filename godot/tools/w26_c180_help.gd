extends SceneTree
# Capture the HOW TO PLAY popup scrolled to READ THE TRACK.
func _init(): call_deferred("run")
func run():
 var out = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.open_settings()
 await process_frame
 var settings = g.popup_stack.back()
 var button = settings.get_child(0).get_child(0).get_child(3)
 button.pressed.emit()
 await process_frame
 var popup = g.popup_stack.back()
 var list = popup.get_child(0).get_child(0)
 # find READ THE TRACK heading index and scroll it into view
 var scroll = list.get_parent() as ScrollContainer
 for i in range(list.get_child_count()):
  if list.get_child(i) is Label and list.get_child(i).text == "READ THE TRACK":
   scroll.scroll_vertical = int(list.get_child(i).position.y) - 8
   break
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
