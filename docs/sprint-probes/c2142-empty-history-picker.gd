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
 g.history.clear()
 g.stats["normal"] = {"runs": 1, "best": 840, "distance": 160, "treats": 3, "seconds": 12}
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var filter := list.get_children().filter(func(c): return c is OptionButton)[0] as OptionButton
 var csv := list.find_children("*", "Button", true, false).filter(func(c): return c.text == "EXPORT CSV")[0] as Button
 var labels := list.get_children().filter(func(c): return c is Label)
 assert(labels.any(func(c): return "No saved runs yet." in c.text))
 assert(labels.any(func(c): return "840 pts" in c.text))
 csv.grab_focus()
 var next: Control = csv.find_next_valid_focus()
 assert(is_instance_valid(next))
 assert(filter.visible != after and (next == filter) != after)
 print("Empty history: mode filter visible=", filter.visible, "; next focus after CSV=", next.text)
 scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2142-empty-history-picker-%s-%s.png" % [args[0],args[1]]) == OK)
 if after:
  g.popup_stack.back().queue_free()
  await process_frame
  g.history.append({"mode":"normal","score":840,"distance":160,"treats":3,"seconds":12})
  g.open_stats()
  await process_frame
  list = g.popup_stack.back().get_child(0).get_child(0)
  filter = list.get_children().filter(func(c): return c is OptionButton)[0]
  assert(filter.visible and filter.get_item_text(3) == "CLASSIC (1)")
 quit()
