extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 var help = load("res://scripts/visuals/how_to_play.gd")
 var track: String = help.SECTIONS[5][1]
 for line in track.split("\n"):
  if "tape" in line: print("TAPE LINE: ", line)
 g.open_settings()
 for i in range(3): await process_frame
 var help_button := find_button(g.overlay_root.get_child(-1), "HOW TO PLAY")
 if help_button != null:
  help_button.pressed.emit()
 for i in range(4): await process_frame
 var jump = find_jump(g.overlay_root.get_child(-1))
 if jump != null:
  jump.selected = 6
  jump.item_selected.emit(6)
 for i in range(4): await process_frame
 var sc := find_scroll(g.overlay_root.get_child(-1))
 if sc != null: sc.scroll_vertical = int(sc.scroll_vertical) + 640
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2086-help-tape-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
func find_scroll(node) -> ScrollContainer:
 for child in node.get_children():
  if child is ScrollContainer: return child
  var found = find_scroll(child)
  if found != null: return found
 return null
func find_button(node, label: String) -> Button:
 for child in node.get_children():
  if child is Button and child.text == label: return child
  var found = find_button(child, label)
  if found != null: return found
 return null
func find_jump(node) -> OptionButton:
 for child in node.get_children():
  if child is OptionButton and child.item_count > 1 and child.get_item_text(0) == "JUMP TO A SECTION": return child
  var found = find_jump(child)
  if found != null: return found
 return null
