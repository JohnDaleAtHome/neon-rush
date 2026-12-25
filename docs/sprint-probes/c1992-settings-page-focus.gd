extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844,390)
 for i in range(4): await process_frame
 g.mode = "chase"
 g.start_level()
 g.toggle_pause()
 g.options_button.grab_focus()
 await pad(JOY_BUTTON_A)
 assert(g.popup_stack.size() == 1 and g.paused)
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var active := root.gui_get_focus_owner() as Button
 assert(scroll.scroll_vertical == 0 and active.text == "BACK TO PAUSE MENU")
 var tag := OS.get_cmdline_user_args()[0]
 await pad(JOY_BUTTON_RIGHT_SHOULDER)
 assert(scroll.scroll_vertical == int(scroll.size.y * 0.85))
 var focused := root.gui_get_focus_owner() as BaseButton
 var visible_focus := scroll.get_global_rect().encloses(focused.get_global_rect())
 print("Settings offset ",scroll.scroll_vertical,"; focus: ",focused.name,"; fully visible: ",visible_focus)
 assert(visible_focus == (tag == "after"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1992-settings-page-focus-%s.png" % tag) == OK)
 var old_state: bool = focused.button_pressed
 await pad(JOY_BUTTON_A)
 print("After confirm: modal depth ",g.popup_stack.size(),"; paused ",g.paused)
 assert(g.paused and g.popup_stack.size() == (1 if tag == "after" else 0))
 if tag == "after":
  assert(focused is CheckButton and focused.button_pressed != old_state)
  await pad(JOY_BUTTON_A)
  assert(focused.button_pressed == old_state)
  await pad(JOY_BUTTON_LEFT_SHOULDER)
  var top := root.gui_get_focus_owner() as BaseButton
  assert(scroll.scroll_vertical == 0 and scroll.get_global_rect().encloses(top.get_global_rect()))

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
