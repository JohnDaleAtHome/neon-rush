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
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.start_level()
 g.spawn_time = 999.0
 var near := args[1] == "portrait"
 g.elapsed = float(g.STORY_DURATIONS[g.level]) - (4.6 if near else 5.1)
 assert(g.story_piece_seconds_left() == (5 if near else 6))
 g.distance = 210.0
 g.score = 875.0
 g.collected = 4
 g.hearts = 1
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 assert(not g.running and g.hearts == 0 and g.pieces.size() == 2 and g.action.text == "RETRY CHECKPOINT")
 assert(("5s short of clearing Cinnamon Grove." if near else "Level 3 of 6: Cinnamon Grove.") in g.message.text)
 var expected := "Checkpoint retry · 5s short of the encounter." if near and after else "checkpoint retry"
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
 print("Story history: ", expected)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2157-story-checkpoint-history-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
