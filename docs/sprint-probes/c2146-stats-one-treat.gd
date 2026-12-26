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
 save_attempt(g, 1.0, 1.0, 0, 1.0)
 save_attempt(g, 24.0, 49.0, 1, 10.0)
 assert(g.totals.treats == 1 and g.history.size() == 2)
 g.return_menu()
 for i in range(5): await process_frame
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var totals := list.get_children().filter(func(c): return c is Label and "recorded attempts" in c.text)[0] as Label
 var recent := list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0] as Label
 assert(totals.text.contains("1\u00a0treats") == not after)
 check_rows(recent, after)
 print("Unit labels: ", totals.text.replace("\n", " / "), " / ", recent.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2146-stats-one-treat-%s-%s.png" % [args[0],args[1]]) == OK)
 var jump := list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0] as Button
 jump.pressed.emit()
 for i in range(6): await process_frame
 var clear := list.get_children().filter(func(c): return c is Button and c.text == "SHOW RUNS FROM ALL MODES")[0] as Button
 check_rows(list.get_child(clear.get_index() - 1) as Label, after)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2146-stats-one-treat-%s-%s-full.png" % [args[0],args[1]]) == OK)
 quit()

func save_attempt(g, meters: float, points: float, treats: int, seconds: float):
 g.start_level()
 g.distance = meters
 g.score = points
 g.collected = treats
 g.elapsed = seconds
 g.record_endless_attempt()

func check_rows(label: Label, after: bool):
 assert(label.text.contains("49 pts / 24m / %s / 10s" % ("1 treat" if after else "1 treats")))
 assert(label.text.contains("%s / 1m / 0 treats / 1s" % ("1 pt" if after else "1 pts")))
