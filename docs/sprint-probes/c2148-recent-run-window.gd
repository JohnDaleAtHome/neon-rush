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
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal"
 for i in range(1, 22):
  g.start_level()
  g.distance = 20 + i * 2
  g.score = 100 + i
  g.collected = 2
  g.elapsed = 10
  g.record_endless_attempt()
 assert(g.totals.runs == 21 and g.history.size() == 20 and g.history.back().score == 102)
 g.return_menu()
 await process_frame
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var totals := list.get_children().filter(func(c): return c is Label and "21 recorded attempts" in c.text)[0] as Label
 var recent := list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0] as Label
 var heading := recent.text.get_slice("\n", 0)
 assert(heading == ("RECENT RUNS · 5 of latest 20" if after else "RECENT RUNS · 5 of 20"))
 assert(recent.text.count("CLASSIC") == 5 and "121 pts" in recent.text and "117 pts" in recent.text and not "116 pts" in recent.text)
 print("Recent window: ", heading, " / ", totals.text.replace("\n", " / "))
 if args[1] == "landscape":
  scroll.scroll_vertical = int(totals.position.y)
  for i in range(2): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2148-recent-run-window-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
