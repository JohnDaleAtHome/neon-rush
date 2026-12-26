extends SceneTree
func _init(): call_deferred("run")
func key(code: Key, repeat := false):
 var event := InputEventKey.new()
 event.keycode = code
 event.pressed = true
 event.echo = repeat
 root.push_input(event)
 event = InputEventKey.new()
 event.keycode = code
 root.push_input(event)
func pad(button: JoyButton, pressed: bool):
 var event := InputEventJoypadButton.new()
 event.button_index = button
 event.pressed = pressed
 root.push_input(event)
func stick(value: float, axis := JOY_AXIS_LEFT_X):
 var event := InputEventJoypadMotion.new()
 event.axis = axis
 event.axis_value = value
 root.push_input(event)
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.guides = false
 g.apply_options()
 assert(not g.lane_guides[0].visible)
 g.options.guides = true
 g.apply_options()
 assert(g.lane_guides[0].visible)
 for hand in ["left","center","right"]:
  g.options.hand = hand
  g.apply_options()
  assert(g.controls.offset_left >= 0 and g.controls.offset_right <= g.get_viewport().get_visible_rect().size.x)
 g.mode = "chase"
 g.start_level()
 var pad_jump: Button = g.controls.get_child(1)
 pad_jump.grab_focus()
 key(KEY_RIGHT)
 assert(g.lane == 2 and pad_jump.has_focus(), "the arrow moves Mochi, not pad focus")
 key(KEY_LEFT,true)
 assert(g.lane == 2, "a repeated arrow does not move a second time")
 g.pause_button.grab_focus()
 key(KEY_SPACE)
 assert(g.velocity > 0.0 and not g.paused, "Space jumps when Pause has focus")
 key(KEY_ENTER)
 assert(g.paused and g.action.has_focus(), "Enter still activates Pause")
 key(KEY_ENTER)
 assert(not g.paused, "the paused card still activates Resume")
 assert(g.pause_button.has_focus(), "Resume restores focus to the live Pause button")
 key(KEY_ENTER)
 assert(g.paused, "Enter can reopen Pause without finding the button again")
 key(KEY_ENTER)
 assert(not g.paused)
 pad(JOY_BUTTON_DPAD_LEFT, false)
 assert(g.lane == 2, "releasing a pad button cannot move Mochi")
 pad(JOY_BUTTON_DPAD_LEFT, true)
 assert(g.lane == 1, "the D-pad changes lanes during play")
 pad(JOY_BUTTON_START, true)
 assert(g.paused and g.action.has_focus(), "Start opens Pause")
 pad(JOY_BUTTON_DPAD_RIGHT, true)
 assert(g.lane == 1, "the D-pad does not move Mochi on a paused card")
 g.action.grab_focus()
 pad(JOY_BUTTON_A, true)
 pad(JOY_BUTTON_A, false)
 assert(not g.paused, "south still activates Resume")
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 assert(g.paused)
 var before_resume: float = g.distance
 g.open_settings()
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 assert(g.paused and g.popup_stack.size() == 1, "Start does not resume behind Settings")
 g.popup_stack.back().queue_free()
 await process_frame
 g.request_discard("menu")
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 assert(g.paused and g.discard_pending == "menu", "Start leaves the confirmation in place")
 g.on_action()
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 assert(g.paused)
 g.fresh_button.grab_focus()
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 assert(not g.paused and g.distance == before_resume, "Start resumes the same run without choosing Restart")
 stick(0.26)
 stick(-0.22)
 stick(0.8, JOY_AXIS_LEFT_Y)
 assert(g.lane == 1)
 stick(-0.8)
 assert(g.lane == 0 and g.pause_button.has_focus())
 stick(0.52)
 stick(0.88)
 assert(g.lane == 0, "a held tilt does not repeat or reverse until recentered")
 stick(0.0)
 stick(0.8)
 assert(g.lane == 1)
 stick(0.0)
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 stick(0.8)
 assert(g.paused and g.lane == 1)
 pad(JOY_BUTTON_START, true)
 pad(JOY_BUTTON_START, false)
 stick(0.9)
 assert(not g.paused and g.lane == 1, "a tilt held from Pause does not move on Resume")
 stick(0.0)
 stick(0.86)
 assert(g.lane == 2)
 g.return_menu()
 g.open_settings()
 await process_frame
 var note = g.popup_stack.back().find_child("HandPositionNote", true, false)
 assert(is_instance_valid(note))
 for viewport_size in [Vector2i(390, 844), Vector2i(844, 390)]:
  root.size = viewport_size
  await process_frame
  await process_frame
  var narrow: bool = viewport_size.x == 390
  assert(("Movement buttons have little room to shift here" in note.text) == narrow, note.text)
  assert(("Bring buttons to either side" in note.text) != narrow, note.text)
  g.options.hand = "left"
  g.adapt_layout()
  var left: float = g.controls.offset_left
  g.options.hand = "right"
  g.adapt_layout()
  assert((absf(left - g.controls.offset_left) < 48.0) == narrow)
 g.options.hand = "center"
 g.options.guides = false
 g.save_options()
 print("PASS lane guides visibility and all handed control bounds")
 g.queue_free()
 await process_frame
 quit()
