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
 g.options.motion = true
 g.options.motion_system = false
 g.options.light = false
 g.options.sound = false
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
 assert(scroll.scroll_vertical > 0 and g.paused)
 print("Settings was paged to ",scroll.scroll_vertical)
 await pad(JOY_BUTTON_B)
 for i in range(5): await process_frame
 print("After East: popup depth ",g.popup_stack.size(),"; still paused: ",g.paused,"; Settings button focused: ",g.options_button.has_focus())
 assert(g.popup_stack.size() == (0 if tag == "after" else 1))
 assert(g.paused and g.options_button.has_focus() == (tag == "after"))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c1994-settings-pad-back-%s.png" % tag) == OK)
 await pad(JOY_BUTTON_B)
 assert(g.paused and g.running)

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
