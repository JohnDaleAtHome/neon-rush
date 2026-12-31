extends SceneTree
# C2409: a controller's East button (B) should close a popup the same way Escape
# does. Every case prints before it runs.
func _init(): call_deferred("run")

func press_b(g) -> bool:
 var ev := InputEventJoypadButton.new()
 ev.button_index = JOY_BUTTON_B
 ev.pressed = true
 return g.handle_card_joypad(ev)

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 await process_frame
 g.set_process(false)
 print("CASE save warning")
 g.storage_notice_shown = false
 g.set_storage_warning("stats")
 await process_frame
 await process_frame
 print("  popups open: ", g.popup_stack.size())
 print("  B handled: ", press_b(g))
 await process_frame
 print("  popups after B: ", g.popup_stack.size(), "  (0 means B closed it)")
 while g.popup_stack.size() > 0:
  g.popup_stack.back().queue_free()
  await process_frame
 print("CASE settings")
 g.open_settings()
 await process_frame
 await process_frame
 print("  popups open: ", g.popup_stack.size())
 print("  B handled: ", press_b(g))
 await process_frame
 print("  popups after B: ", g.popup_stack.size())
 while g.popup_stack.size() > 0:
  g.popup_stack.back().queue_free()
  await process_frame
 print("CASE stats")
 g.open_stats()
 await process_frame
 await process_frame
 print("  popups open: ", g.popup_stack.size())
 print("  B handled: ", press_b(g))
 await process_frame
 print("  popups after B: ", g.popup_stack.size())
 print("CASE B inside an open picker dropdown")
 while g.popup_stack.size() > 0:
  g.popup_stack.back().queue_free()
  await process_frame
 g.open_settings()
 await process_frame
 await process_frame
 var jump_picker = null
 for c in g.popup_stack.back().get_children():
  pass
 if g.popup_stack.size() > 0 and g.popup_stack.back().has_meta("controller_page_picker"):
  jump_picker = g.popup_stack.back().get_meta("controller_page_picker")
 if jump_picker != null:
  jump_picker.get_popup().popup()
  await process_frame
  print("  dropdown visible: ", jump_picker.get_popup().visible, " B handled: ", press_b(g), " popups: ", g.popup_stack.size())
  jump_picker.get_popup().hide()
  await process_frame
 else:
  print("  no picker meta found")
 print("CASE escape parity on save warning")
 while g.popup_stack.size() > 0:
  g.popup_stack.back().queue_free()
  await process_frame
 g.storage_notice_shown = false
 g.set_storage_warning("stats")
 await process_frame
 await process_frame
 var esc := InputEventKey.new()
 esc.keycode = KEY_ESCAPE
 esc.pressed = true
 g._unhandled_key_input(esc)
 await process_frame
 print("  popups after Escape: ", g.popup_stack.size())
 print("DONE")
 quit()
