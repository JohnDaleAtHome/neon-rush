extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 for i in range(8):
  var selected_mode: String = "normal" if i < 6 else "chase"
  g.history.append({"mode":selected_mode,"score":200 + i,"distance":51+i,"treats":3,"seconds":14})
 var original: Array = g.history.duplicate(true)
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var pickers := list.get_children().filter(func(c): return c is OptionButton)
 var modes := pickers[0] as OptionButton
 var order := pickers[1] as OptionButton
 var reset := list.get_children().filter(func(c): return c is Button and c.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 var result := list.get_child(reset.get_index()-1) as Label
 var jump := list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0] as Button
 jump.pressed.emit()
 var chase: int = g.mode_names.find("chase") + 1
 modes.select(chase)
 modes.item_selected.emit(chase)
 order.select(1)
 order.item_selected.emit(1)
 for i in range(6): await process_frame
 scroll.scroll_vertical = int(modes.position.y)
 if after: reset.grab_focus()
 else: order.grab_focus()
 for i in range(6): await process_frame
 assert(reset.visible == after and result.text.count("CHASE") == 2 and not "CLASSIC" in result.text)
 print("Filter reset: ", result.text.get_slice("\n",0), " / reset visible=", reset.visible)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2152-history-filter-reset-%s-%s.png" % [args[0], args[1]]) == OK)
 if after:
  reset.pressed.emit()
  for i in range(6): await process_frame
  assert(modes.selected == 0 and order.selected == 1 and modes.has_focus() and not reset.visible)
  assert("Showing 5 of 8 saved runs" in result.text and "CLASSIC" in result.text and g.history == original)
  assert(scroll.get_global_rect().encloses(modes.get_global_rect()))
 quit()
