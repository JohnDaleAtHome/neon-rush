extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var tag := OS.get_cmdline_user_args()[0]
 var after: bool = tag.begins_with("after")
 var first := {"mode":"story","level":2,"outcome":"level complete","score":650,"distance":241,"treats":9,"seconds":33,"completed_at":"2026-12-01T09:34:15"}
 var second := {"mode":"story","level":1,"outcome":"level complete","score":410,"distance":189,"treats":5,"seconds":19}
 for count in [1, 2]:
  g.history.assign([first] if count == 1 else [first, second])
  g.open_stats()
  for i in range(6): await process_frame
  var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
  var list := scroll.get_child(0) as VBoxContainer
  var jump := list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0] as Button
  jump.pressed.emit()
  for i in range(6): await process_frame
  var clear := list.get_children().filter(func(c): return c is Button and c.text == "SHOW RUNS FROM ALL MODES")[0] as Button
  var result := list.get_child(clear.get_index() - 1) as Label
  var lines := result.text.split("\n")
  var has_average := "Shown average" in result.text
  print("History average ", count, " runs: average=", has_average, " first record line=", Array(lines).find("STORY 650 pts / 241m / 9 treats / 33s"))
  assert(has_average == (not after or count > 1))
  assert("Level 2 · Silver Dunes · level complete" in result.text and "2026-12-01" in result.text)
  if count == 2: assert("530 pts / 215m / 7.0 treats / 26s" in result.text)
  await RenderingServer.frame_post_draw
  assert(root.get_texture().get_image().save_png("/downloads/c2135-history-average-%s-%d.png" % [tag, count]) == OK)
  g.popup_stack.back().queue_free()
  await process_frame
 quit()
