extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 print("WINDOW_FOCUSED_BEFORE=", root.has_focus() if root.has_method("has_focus") else "n/a")
 root.grab_focus()
 await process_frame
 print("WINDOW_FOCUSED_AFTER=", root.has_focus() if root.has_method("has_focus") else "n/a")
 g.action.grab_focus()
 await process_frame
 print("FOCUS=", root.gui_get_focus_owner())
 var key := InputEventKey.new(); key.keycode = KEY_ENTER; key.physical_keycode = KEY_ENTER; key.pressed = true
 root.push_input(key)
 await process_frame
 print("AFTER_ENTER_PUSH running=", g.running)
 if not g.running:
  var key2 := InputEventKey.new(); key2.keycode = KEY_ENTER; key2.physical_keycode = KEY_ENTER; key2.pressed = true
  Input.parse_input_event(key2); Input.flush_buffered_events()
  await process_frame
  print("AFTER_ENTER_PARSE running=", g.running)
 if not g.running:
  var act := InputEventAction.new(); act.action = "ui_accept"; act.pressed = true
  root.push_input(act)
  await process_frame
  print("AFTER_ACTION running=", g.running)
 quit()
