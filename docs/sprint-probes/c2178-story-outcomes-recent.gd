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
 g.options.motion = false
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.score = 382
 g.distance = 191
 g.elapsed = 27
 g.record_story_attempt("checkpoint retry")
 g.start_level()
 g.score = 382
 g.distance = 191
 g.elapsed = 27
 g.unlock = true
 g.unlock_time = 4.99
 g.update_unlock(0.02)
 assert(g.level == 1 and g.pieces.size() == 1 and g.history[0].outcome == "level complete")
 g.level = 5
 g.pieces.assign(g.PIECES)
 g.start_level()
 g.score = 640
 g.distance = 239
 g.elapsed = 51
 g.finish_story()
 assert(g.level == 0 and g.pieces.is_empty() and g.stats.story.reunions == 1 and g.history[0].outcome == "reunion")
 g.load_stats()
 assert(g.history.size() == 3 and g.history[0].level == 6 and g.history[1].level == 1 and g.history[2].level == 1)
 var saved := FileAccess.get_file_as_string("user://stats.json")
 var csv: String = g.stats_csv()
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var block: Label = list.get_children().filter(func(c): return c is Label and c.text.begins_with("RECENT RUNS"))[0]
 if after:
  assert("STORY L6\u00a0REUNION  640 pts" in block.text and "STORY L1\u00a0CLEAR  382 pts" in block.text, block.text)
 else:
  assert("STORY L6  640 pts" in block.text and block.text.count("STORY L1  382 pts") == 2, block.text)
 assert("STORY L1  382 pts" in block.text and g.stats_csv() == csv and FileAccess.get_file_as_string("user://stats.json") == saved)
 scroll.scroll_vertical = int(block.position.y)
 for i in range(5): await process_frame
 print("Story history overview: ", block.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2178-story-outcomes-recent-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
