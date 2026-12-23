extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.gold_unlocked = false
 g.options.gold = false
 g.options.cbsafe = args[1] == "restart"
 g.open_settings()
 var popup = g.overlay_root.get_child(-1)
 var scroll: ScrollContainer = popup.get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var movement: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Colorblind-friendly hazard colors": movement = child
 assert(movement != null)
 var after := args[2] == "after"
 var preview := list.get_node_or_null("HazardColorPreview") as HBoxContainer
 assert((preview != null) == after)
 scroll.scroll_vertical = maxi(0, int(movement.position.y) - 67)
 for i in range(8): await process_frame
 assert(scroll.get_global_rect().encloses(movement.get_global_rect()))
 if preview:
  assert(scroll.get_global_rect().encloses(preview.get_global_rect()))
  assert(preview.get_child_count() == 3)
  var selected := movement.button_pressed
  for state in [selected, not selected, selected]:
   movement.button_pressed = state
   var labels := ["JUMP", "SLIDE", "DODGE"]
   var kinds := ["low", "beam", "tall"]
   for i in range(3):
    var pair := preview.get_child(i)
    assert(pair.get_child(0).color == g.hazard_color(kinds[i]))
    assert(pair.get_child(1).text == labels[i])
 print("STATUS palette active ", g.options.cbsafe, ", preview ", after)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
