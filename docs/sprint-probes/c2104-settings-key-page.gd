extends SceneTree
func _init(): call_deferred("run")
func key(which: Key) -> void:
 for pressed in [true, false]:
  var e := InputEventKey.new()
  e.keycode = which
  e.physical_keycode = which
  e.pressed = pressed
  root.push_input(e)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "normal"
 g.start_level()
 g.toggle_pause()
 g.open_settings()
 for i in range(6): await process_frame
 var panel := g.popup_stack.back() as PanelContainer
 var scroll := panel.get_child(0) as ScrollContainer
 assert((root.gui_get_focus_owner() as Button).text == "BACK TO PAUSE MENU")
 var elapsed: float = g.elapsed
 key(KEY_PAGEDOWN)
 for i in range(4): await process_frame
 var focus := root.gui_get_focus_owner()
 var offset := scroll.scroll_vertical
 var onscreen := scroll.get_global_rect().encloses(focus.get_global_rect())
 var label: String = focus.text if focus is BaseButton else "reading area"
 var args := OS.get_cmdline_user_args()
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2104-settings-key-%s-%s.png" % [args[0], args[1]]) == OK)
 if args[0] == "after":
  assert(onscreen and focus is CheckButton)
  var checked: bool = focus.button_pressed
  key(KEY_ENTER)
  for i in range(6): await process_frame
  assert(g.popup_stack.size() == 1 and checked != focus.button_pressed)
 else:
  key(KEY_ENTER)
  for i in range(6): await process_frame
  assert(g.popup_stack.is_empty())
 assert(g.paused and g.elapsed == elapsed)
 print("SETTINGS ", args[1], " scroll=", offset, " focus=", label, " visible=", onscreen, " Settings open after Enter=", g.popup_stack.size() == 1)
 quit()
