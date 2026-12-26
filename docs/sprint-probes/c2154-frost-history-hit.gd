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
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(0.016)
 assert(g.mission_phase == 1)
 for i in range(700): g._process(0.016)
 assert(g.mission_phase == 1 and g.mission_wake_seconds() == 7)
 g.hearts = 1
 var low := args[1] == "landscape"
 var block = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 0.3, 0.65), Color.WHITE)
 block.set_meta("kind", "low" if low else "beam")
 block.set_meta("lane", g.lane)
 g.entities.append(block)
 g._process(0.016)
 assert(not g.running and g.history.size() == 1 and g.stats.mission.runs == 1)
 assert(("Low block hit" if low else "Arch hit") in g.message.text and "7s short of the Guardian" in g.message.text)
 var outcome: String = g.history[0].outcome
 var baseline := "Three hits ended the mission while crossing the frost moon. Slide under blue arches. Jump low blocks."
 var named := "A low block ended the mission at Frost Crossing. Jump as it nears." if low else "An arch ended the mission at Frost Crossing. Slide as it nears."
 assert(outcome == (named if after else baseline) and outcome in g.stats_csv())
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var view := list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0] as Button
 view.pressed.emit()
 for i in range(6): await process_frame
 var history := list.get_children().filter(func(c): return c is Label and outcome in c.text)[0] as Label
 assert(history.visible and scroll.get_global_rect().intersects(history.get_global_rect()))
 print("Frost history: ", outcome)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2154-frost-history-hit-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
