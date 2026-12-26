extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var tag := OS.get_cmdline_user_args()[0]
 for i in range(g.HISTORY_LIMIT):
  var entry := {"mode":"normal", "score":650-i*10, "distance":241-i, "treats":9, "seconds":33}
  if i < 3: entry.merge({"mode":"story","level":2,"outcome":"level complete"}, true)
  g.history.append(entry)
 g.stats["story"] = {"best":650, "distance":241, "treats":9, "seconds":33, "runs":3}
 g.stats["normal"] = {"best":620, "distance":238, "treats":9, "seconds":33, "runs":17, "golds":0}
 g.stats["hard"] = {"best":850, "distance":300, "treats":11, "seconds":60, "runs":7, "golds":1}
 g.open_stats()
 for i in range(8): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var picker := list.get_children().filter(func(c): return c is OptionButton)[0] as OptionButton
 var heading := list.get_child(picker.get_index() - 1) as Label
 var clear := list.get_children().filter(func(c): return c is Button and c.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 var result := list.get_child(clear.get_index() - 1) as Label
 for mode in ["story", "hard"]:
  var i: int = g.mode_names.find(mode) + 1
  picker.select(i)
  picker.item_selected.emit(i)
  picker.grab_focus()
  for j in range(3): await process_frame
  scroll.scroll_vertical = int(heading.position.y)
  for j in range(3): await process_frame
  print(mode, ": ", result.text.split("\n").slice(0, 2))
  await RenderingServer.frame_post_draw
  assert(root.get_texture().get_image().save_png("/downloads/c2097-history-window-%s-%s.png" % [tag, mode]) == OK)
 quit()
