extends SceneTree
func _init(): call_deferred("run")
func find_option(n: Node, out: Array) -> void:
 for c in n.get_children():
  if c is OptionButton: out.append(c)
  find_option(c, out)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(4): await process_frame
 g.options_button.pressed.emit()
 for i in range(6): await process_frame
 var obs := []
 find_option(g, obs)
 print("OPTION_BUTTONS=", obs.size())
 for ob in obs:
  var pm: PopupMenu = ob.get_popup()
  ob.show_popup()
  for j in range(6): await process_frame
  print("  popup items=", pm.item_count, " pos=", pm.position, " size=", pm.size, " bottom=", pm.position.y + pm.size.y, " screen_h=", root.get_visible_rect().size.y)
  pm.hide()
  for j in range(3): await process_frame
 quit()
