extends SceneTree
func _init(): call_deferred("run")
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
 var settings: PanelContainer = g.popup_stack.back()
 var settings_list := settings.get_child(0).get_child(0) as VBoxContainer
 var opener := settings_list.get_children().filter(func(item): return item is Button and item.text == "ART CREDITS")[0] as Button
 opener.grab_focus()
 opener.pressed.emit()
 for i in range(8): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var prefix := OS.get_cmdline_user_args()[0]
 await capture(prefix + "-top")
 var jump := list.get_node_or_null("SourceNoticeJump") as Button
 if jump != null:
  jump.grab_focus()
  for pressed in [true, false]:
   var event := InputEventKey.new()
   event.keycode = KEY_ENTER
   event.physical_keycode = KEY_ENTER
   event.pressed = pressed
   root.push_input(event)
   await process_frame
  for i in range(6): await process_frame
  var heading := list.get_node("SourceNoticeHeading") as Label
  print("CREDITS: heading focus=", heading.has_focus(), " rect=", heading.get_global_rect(), " scroll=", scroll.get_global_rect(), " offset=", scroll.scroll_vertical)
  assert(heading.has_focus() and scroll.get_global_rect().encloses(heading.get_global_rect()))
  print("CREDITS: source heading visible at offset ", scroll.scroll_vertical, "; game paused: ", g.paused)
  await capture(prefix + "-destination")
 else:
  print("CREDITS: no source jump at offset ", scroll.scroll_vertical)
 assert(g.paused and g.popup_stack.size() == 2)
 quit()
func capture(suffix: String) -> void:
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2101-credits-source-%s.png" % suffix) == OK)
