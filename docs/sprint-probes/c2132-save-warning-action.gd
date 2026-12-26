extends SceneTree
func _init(): call_deferred("run")
func enter():
 for down in [true, false]:
  var event := InputEventKey.new()
  event.keycode = KEY_ENTER
  event.pressed = down
  root.push_input(event)
func shot(args, stage):
 for _i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2132-save-warning-%s-%s-%s.png" % [args[0], args[1], stage]) == OK)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] != "before"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var recent: Array = []
 var records := {}
 for mode in ["easy", "normal", "hard", "chase", "mission", "daily"]:
  records[mode] = {"best": 1050, "distance": 320, "runs": 2}
  for _attempt in range(2):
   recent.append({"mode": mode, "score": 1050, "distance": 320, "treats": 18, "seconds": 26, "outcome": "discarded"})
 assert(g.apply_stats_data({"records": records, "history": recent}))
 g.mode = "normal"
 g.start_level()
 g._process(1.0 / 60.0)
 var meters: float = g.distance
 g.set_storage_warning()
 await process_frame
 assert(g.popup_stack.is_empty())
 g.toggle_pause()
 await process_frame
 assert(g.popup_stack.size() == 1)
 await shot(args, "notice")
 var owner := root.gui_get_focus_owner() as Button
 assert(owner.text == ("OPEN THIS BROWSER STATS" if after else "CLOSE"))
 enter()
 for _i in range(4): await process_frame
 print("Warning Confirm: ", owner.text if is_instance_valid(owner) else "CLOSE (dismissed)", " popup depth=", g.popup_stack.size())
 assert(g.paused and g.distance == meters and g.popup_stack.size() == (2 if after else 0))
 assert(not FileAccess.file_exists("user://neon-rush-stats.json"))
 if after:
  var export_button := root.gui_get_focus_owner() as Button
  assert(export_button.text == "EXPORT JSON")
  var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
  var row := export_button.get_parent() as HBoxContainer
  var fits := scroll.get_global_rect().encloses(row.get_global_rect())
  print("Warning Confirm: exports visible=", fits, " offset=", scroll.scroll_vertical, " row=", row.position.y)
  assert(fits == (args[0] == "after"))
  await shot(args, "export-controls")
 quit()
