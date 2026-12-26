extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats["normal"] = {"best":840, "distance":265, "treats":9, "seconds":49, "runs":12}
 g.totals = {"runs":12, "distance":1475, "treats":51, "seconds":340}
 for i in range(12):
  g.history.append({"mode":"normal", "score":840 - 20 * i, "distance":265 - i, "treats":9, "seconds":49})
 var snapshot := [g.stats.duplicate(true),g.totals.duplicate(true),g.history.duplicate(true)]
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var jumps := list.get_children().filter(func(c): return c is Button and c.text == "VIEW MODE RECORDS")
 assert(jumps.size() == (1 if after else 0))
 if after:
  var jump := jumps[0] as Button
  assert(scroll.get_global_rect().encloses(jump.get_global_rect()))
  await RenderingServer.frame_post_draw
  assert(root.get_texture().get_image().save_png("/downloads/c2164-mode-records-top-%s.png" % args[1]) == OK)
  jump.pressed.emit()
  for i in range(6): await process_frame
  var heading := root.gui_get_focus_owner() as Label
  assert(heading != null and heading.text == "MODE RECORDS" and scroll.get_global_rect().encloses(heading.get_global_rect()))
  assert(scroll.scroll_vertical > 0)
 else:
  assert(scroll.scroll_vertical == 0)
 assert([g.stats,g.totals,g.history] == snapshot)
 print("Mode records jump: scroll Y=", scroll.scroll_vertical, ", focus=", root.gui_get_focus_owner().text)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2164-mode-records-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
