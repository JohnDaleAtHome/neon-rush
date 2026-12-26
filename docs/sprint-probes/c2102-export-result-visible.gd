extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 for mode in ["story", "normal", "chase", "mission"]: g.stats[mode] = {"best":1050,"distance":320,"runs":2}
 g.history = []
 for i in range(8):
  g.history.append({"mode":"normal","score":1050-i,"distance":320-i,"treats":2,"seconds":30})
 var args := OS.get_cmdline_user_args()
 var failure := args[1] == "failure"
 if failure: assert(DirAccess.make_dir_absolute(OS.get_user_data_dir().path_join("neon-rush-stats.json")) == OK)
 g.open_stats(true)
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var button := root.gui_get_focus_owner() as Button
 assert(button.text == "EXPORT JSON")
 # Start with the focused export row at the bottom of the visible window.
 var delta := button.get_global_rect().end.y - scroll.get_global_rect().end.y
 scroll.scroll_vertical += ceili(delta) + 6
 for i in range(4): await process_frame
 assert(scroll.get_global_rect().encloses(button.get_global_rect()))
 var prior_scroll := scroll.scroll_vertical
 for pressed in [true, false]:
  var event := InputEventKey.new()
  event.keycode = KEY_ENTER
  event.physical_keycode = KEY_ENTER
  event.pressed = pressed
  root.push_input(event)
  await process_frame
 for i in range(8): await process_frame
 var list := scroll.get_child(0) as VBoxContainer
 var result := list.get_child(button.get_parent().get_index()+1) as Label
 assert(result.text.begins_with("JSON export failed" if failure else "Saved neon-rush-stats.json"))
 assert(button.has_focus())
 print("RECTS ", scroll.get_global_rect(), " button ", button.get_global_rect(), " status ", result.get_global_rect())
 assert(FileAccess.file_exists("user://neon-rush-stats.json") != failure)
 var result_visible := scroll.get_global_rect().encloses(result.get_global_rect())
 print("EXPORT: ", args[1], " scroll ", prior_scroll, " -> ", scroll.scroll_vertical, " result fully visible: ", result_visible, " focus: ", button.text)
 if args[0] == "after":
  assert(result_visible and scroll.get_global_rect().encloses(button.get_global_rect()))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2102-export-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
