extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal"
 g.start_level()
 for i in range(10):
  g.history.append({"mode":"normal", "score": 410-i*10, "distance": 200-i, "treats": 4, "seconds": 33})
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 g.stats_button.grab_focus()
 g.stats_button.pressed.emit()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var before := scroll.scroll_vertical
 await pad(JOY_BUTTON_RIGHT_SHOULDER)
 for i in range(5): await process_frame
 print("PAGE: ", before, " -> ", scroll.scroll_vertical, "; focus: ", root.gui_get_focus_owner().get_class())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2094-stats-pad-page-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 await pad(JOY_BUTTON_B)
 for i in range(5): await process_frame
 print("BACK: popups ", g.popup_stack.size(), "; paused: ", g.paused, "; focus on Stats button: ", g.stats_button.has_focus())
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
