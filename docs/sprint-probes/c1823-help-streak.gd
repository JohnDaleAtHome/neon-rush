extends SceneTree
# Capture the HOW TO PLAY popup scrolled to READ THE TRACK (the DODGE entry).
func _init(): call_deferred("run")
func find_button(node, needle):
 if node is Button and needle in String(node.text): return node
 for c in node.get_children():
  var hit = find_button(c, needle)
  if hit != null: return hit
 return null
func find_scroll(node):
 if node is ScrollContainer: return node
 for c in node.get_children():
  var hit = find_scroll(c)
  if hit != null: return hit
 return null
func find_label(node, needle):
 if node is Label and node.text == needle: return node
 for c in node.get_children():
  var hit = find_label(c, needle)
  if hit != null: return hit
 return null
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
 var help_button = find_button(settings, "HOW TO PLAY")
 print("HELP_BUTTON=", help_button != null)
 help_button.pressed.emit()
 await process_frame
 var popup = g.popup_stack.back()
 var scroll = find_scroll(popup)
 var head = find_label(popup, "READ THE TRACK")
 print("SCROLL=", scroll != null, " HEAD=", head != null)
 # Scroll to the end of the READ THE TRACK paragraph, where the streak note sits.
 var para = null
 for c in popup.find_children("*", "Label", true, false):
  if "DODGE: When a tall obstacle" in String(c.text): para = c
 print("PARA=", para != null)
 if scroll != null and para != null:
  scroll.scroll_vertical = maxi(0, int(para.position.y + para.size.y - scroll.size.y - 90))
 await process_frame
 await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(out) == OK)
 print("SHOT-OK -> ", out)
 quit(0)
