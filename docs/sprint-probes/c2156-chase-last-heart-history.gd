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
 var arch := args[1] == "portrait"
 var kind := "beam" if arch else "low"
 g.options.buttons = arch
 g.hearts = 1
 var hazard = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 0.3, 0.65), Color.WHITE)
 hazard.set_meta("kind", kind)
 hazard.set_meta("lane", g.lane)
 g.entities.append(hazard)
 g._process(0.016)
 var summary := "An arch took your last heart." if arch else "A low block took your last heart."
 var note := "Each hit also pulled Shadow closer."
 var tip := "Arch: SLIDE or Down as it nears." if arch else "Low block: swipe up or Space as it nears."
 assert(not g.running and g.hearts == 0 and g.action.text == "RETRY CHASE" and (summary + "\n" + note + "\n" + tip) in g.message.text)
 var expected := summary + " " + note + " " + tip if after else "Three hits ended the chase. Each hit also pulled the shadow closer."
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
 assert(root.get_texture().get_image().save_png("/downloads/c2156-chase-last-heart-history-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
