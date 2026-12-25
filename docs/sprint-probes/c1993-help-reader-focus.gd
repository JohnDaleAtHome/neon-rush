extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844, 390)
 for i in range(4): await process_frame
 g.open_settings()
 var settings := g.popup_stack.back() as PanelContainer
 var settings_list := settings.get_child(0).get_child(0) as VBoxContainer
 var help_button: Button
 for child in settings_list.get_children():
  if child is Button and child.text == "HOW TO PLAY": help_button = child
 assert(help_button != null)
 help_button.grab_focus()
 await pad(JOY_BUTTON_A)
 assert(g.popup_stack.size() == 2)
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 await pad(JOY_BUTTON_RIGHT_SHOULDER)
 assert(scroll.scroll_vertical > 0)
 print("Paged Help offset: ",scroll.scroll_vertical)
 var tag := OS.get_cmdline_user_args()[0]
 var focus := root.gui_get_focus_owner()
 assert((focus == scroll) == (tag == "after"))
 print("Help viewport itself holds focus: ",focus == scroll)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1993-help-reader-focus-%s.png" % tag) == OK)
 await pad(JOY_BUTTON_A)
 for i in range(4): await process_frame
 print("Popup depth after confirm: ",g.popup_stack.size())
 assert(g.popup_stack.size() == (2 if tag == "after" else 1))
 if tag == "after":
  await pad(JOY_BUTTON_LEFT_SHOULDER)
  focus = root.gui_get_focus_owner()
  assert(scroll.scroll_vertical == 0 and focus is Button and scroll.get_global_rect().encloses(focus.get_global_rect()))
  await pad(JOY_BUTTON_RIGHT_SHOULDER)
  await pad(JOY_BUTTON_B)
  await process_frame
  assert(g.popup_stack.size() == 1 and help_button.has_focus())

 quit()
func pad(button: JoyButton) -> void:
 for pressed in [true,false]:
  var e := InputEventJoypadButton.new()
  e.button_index = button
  e.pressed = pressed
  e.pressure = 1.0 if pressed else 0.0
  Input.parse_input_event(e)
  Input.flush_buffered_events()
  await process_frame
