extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var restart := args[1] == "landscape"
 var destination := "restart" if restart else "menu"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = false
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.score = 560.0
 g.distance = 220.0
 g.elapsed = 32.0
 g.boss_hp = 1
 g.boss_clock = 2.5
 g._process(0.01)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.finale and g.boss_hp == 0)
 var star = g.box(Vector3.ONE * 0.5, Vector3(g.player.position.x, 1.0, 0.0), Color.GOLD)
 star.set_meta("kind", "star")
 g.entities.append(star)
 g._process(0.001)
 assert(g.finale_stars == 1)
 var score := int(g.score)
 g.toggle_pause()
 g.request_discard(destination)
 assert(g.history.is_empty() and "Ending now skips the Reunion." in g.message.text and "Score keeps 1 star (+10 pts)." in g.message.text)
 g.request_discard(destination)
 assert(g.running == restart and g.level == 5 and g.pieces.size() == 5)
 g.load_stats()
 assert(g.history.size() == 1 and g.history[0].level == 6 and g.history[0].score == score)
 assert(g.stats.story.get("reunions", 0) == 0 and g.stats.story.runs == 1)
 var expected := ("Restarted during Starlight · Reunion skipped" if restart else "Left during Starlight · Reunion skipped") if after else ("discarded for restart" if restart else "discarded")
 assert(g.history[0].outcome == expected and expected in g.stats_csv())
 g.open_stats()
 for i in range(5): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var launch: Button = list.get_children().filter(func(c): return c is Button and c.text == "VIEW FULL RUN HISTORY")[0]
 launch.pressed.emit()
 for i in range(6): await process_frame
 var history: Label = list.get_children().filter(func(c): return c is Label and c.text.begins_with("Showing 1 run"))[0]
 assert(expected in history.text and scroll.get_global_rect().encloses(history.get_global_rect()), history.text)
 print("Story early history: ", expected, "; score=", score, "; 5 pieces, zero reunions")
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2179-story-starlight-history-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
