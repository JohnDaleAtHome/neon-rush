extends SceneTree
func _init(): call_deferred("run")
func frames():
 for i in range(4): await process_frame
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.start_level()
 g._process(1.0)
 g.toggle_pause()
 var pause_text: String = g.message.text
 var elapsed: float = g.elapsed
 var count: int = g.history.size()
 var use_pad := args[1] == "landscape"
 var destination := "restart" if use_pad else "menu"
 g.request_discard(destination)
 if use_pad: g.fresh_button.grab_focus()
 else: g.menu_button.grab_focus()
 await frames()
 assert(g.discard_pending == destination and g.action.text == "KEEP RUN")
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2139-discard-back-%s-%s-prompt.png" % [args[0],args[1]]) == OK)
 for down in [true, false]:
  var event: InputEvent
  if use_pad:
   event = InputEventJoypadButton.new()
   event.button_index = JOY_BUTTON_B
  else:
   event = InputEventKey.new()
   event.keycode = KEY_ESCAPE
  event.pressed = down
  root.push_input(event)
 await frames()
 print("Discard Back: ", destination, "; paused=", g.paused, "; pending=", g.discard_pending, "; time=", g.elapsed, "; action=", g.action.text)
 assert(g.running and g.elapsed == elapsed and g.level == 2 and g.pieces.size() == 2 and g.history.size() == count)
 if after:
  assert(g.paused and g.discard_pending.is_empty() and g.message.text == pause_text)
  assert(g.action.text == "RESUME RUN" and g.pause_button.text == "RESUME" and g.action.has_focus())
  assert(g.fresh_button.text == "RESTART RUN" and g.menu_button.text == "DISCARD RUN & GO TO MENU")
 elif use_pad: assert(g.paused and g.discard_pending == destination)
 else: assert(not g.paused and g.discard_pending.is_empty())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2139-discard-back-%s-%s-result.png" % [args[0],args[1]]) == OK)
 quit()
