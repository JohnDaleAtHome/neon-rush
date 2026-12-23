extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = true
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 var on: bool = args[1] == "on"
 g.options.guides = on
 g.apply_options()
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var toggle: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Show lane dividers": toggle = child
 assert(toggle != null and toggle.button_pressed == on)
 var hint: Label = list.get_child(toggle.get_index() + 1)
 scroll.scroll_vertical = int(toggle.position.y) - 40
 for i in range(8): await process_frame
 assert(hint.text.begins_with("Off: hides") == (args[2] == "after"), hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 print("STATUS ", hint.text.replace("\n", " | "), " height=", hint.size.y)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 for state in [false, true]:
  toggle.button_pressed = state
  assert(g.options.guides == state and g.lane_guides.size() == 2 and g.track_edges.size() == 2)
  for guide in g.lane_guides: assert(guide.visible == state)
  for edge in g.track_edges: assert(edge.visible)
 quit()
