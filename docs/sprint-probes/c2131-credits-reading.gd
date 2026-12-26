extends SceneTree
func _init(): call_deferred("run")
func pad(button: JoyButton):
 for down in [true, false]:
  var event := InputEventJoypadButton.new()
  event.button_index = button
  event.pressed = down
  root.push_input(event)
func frames():
 for _i in range(4): await process_frame
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "chase"
 g.start_level()
 g.toggle_pause()
 g.open_settings()
 var button: Button
 for child in g.popup_stack.back().get_child(0).get_child(0).get_children():
  if child is Button and child.text == "ART CREDITS": button = child
 assert(button != null)
 button.grab_focus()
 pad(JOY_BUTTON_A)
 await frames()
 assert(g.popup_stack.size() == 2)
 var scroll: ScrollContainer = g.popup_stack.back().get_child(0)
 assert(scroll.scroll_vertical == 0)
 pad(JOY_BUTTON_RIGHT_SHOULDER)
 await frames()
 var offset := scroll.scroll_vertical
 print("Credits page: 0 -> ", offset, ", reader focus=", scroll.has_focus())
 assert(scroll.has_focus() and offset > 0 if after else offset == 0 and not scroll.has_focus())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2131-credits-reading-%s-%s.png" % [args[0], args[1]]) == OK)
 if after:
  pad(JOY_BUTTON_A)
  await frames()
  assert(g.popup_stack.size() == 2 and scroll.scroll_vertical == offset)
  pad(JOY_BUTTON_LEFT_SHOULDER)
  await frames()
  assert(scroll.scroll_vertical == 0)
 pad(JOY_BUTTON_B)
 await frames()
 print("Credits page: East depth=", g.popup_stack.size(), " opener focus=", button.has_focus())
 assert(g.paused and (g.popup_stack.size() == 1 and button.has_focus() if after else g.popup_stack.size() == 2))
 quit()
