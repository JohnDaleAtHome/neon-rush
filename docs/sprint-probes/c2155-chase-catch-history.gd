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
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.elapsed = 19.0
 g.distance = 96.0
 g.score = 380.0
 g.collected = 4
 var full := args[1] == "portrait"
 g.hearts = 3 if full else 1
 g.shield = not full
 g.shadow_gap = 2.501
 g._process(0.016)
 var summary := "Shadow caught you at full health." if full else "Shadow caught you: 1 heart left."
 var tip := "Shadow gains 1.1m a second. Grab treats." if full else "Treats push Shadow back. Shields can't."
 assert(not g.running and g.action.text == "RETRY CHASE" and (summary + "\n" + tip) in g.message.text)
 var expected := summary + " " + tip if after else "The shadow caught up. Treats push it back."
 assert(g.history.size() == 1 and g.history[0].outcome == expected and expected in g.stats_csv())
 g.stats.clear()
 g.history.clear()
 g.load_stats()
 assert(g.history.size() == 1 and g.history[0].outcome == expected)
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var view := list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0] as Button
 view.pressed.emit()
 for i in range(6): await process_frame
 var history := list.get_children().filter(func(c): return c is Label and expected in c.text)[0] as Label
 assert(scroll.get_global_rect().intersects(history.get_global_rect()))
 print("Chase history: ", expected)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2155-chase-catch-history-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
