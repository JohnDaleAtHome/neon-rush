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
 var start := root.gui_get_focus_owner()
 await key(KEY_PAGEDOWN)
 for i in range(5): await process_frame
 var focused := root.gui_get_focus_owner()
 var onscreen := scroll.get_global_rect().encloses(focused.get_global_rect())
 print("PAGE: ", before, " -> ", scroll.scroll_vertical, "; focus: ", focused.get_class(), "; visible: ", onscreen, "; unchanged: ", focused == start)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2096-stats-key-focus-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 await key(KEY_ENTER)
 for i in range(5): await process_frame
 print("ENTER: popups ", g.popup_stack.size(), "; paused: ", g.paused)
 quit()
func key(code: Key) -> void:
 for pressed in [true, false]:
  var e := InputEventKey.new()
  e.keycode = code
  e.physical_keycode = code
  e.pressed = pressed
  root.push_input(e)
  await process_frame
