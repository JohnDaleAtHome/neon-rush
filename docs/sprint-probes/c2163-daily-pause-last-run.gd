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
 g.options.light = true
 g.mode = "daily"
 g.stats["daily"] = {"best": 1200, "distance": 264}
 g.start_level()
 g.history = [{"mode":"normal", "score":910}, {"mode":"daily", "score":660}, {"mode":"daily", "score":1200}]
 g.elapsed = 38.0
 g.distance = 240.0
 g.score = 810.0
 g.collected = 5
 g.update_hud()
 g.toggle_pause()
 g._process(0.4)
 for i in range(6): await process_frame
 assert(g.running and g.paused and g.action.text == "RESUME RUN" and g.action.has_focus())
 assert(g.distance == 240.0 and g.elapsed == 38.0 and g.history.size() == 3)
 assert("Best Daily score: 1,200 pts" in g.message.text)
 assert(("150 pts over your last run." in g.message.text) == after)
 print("Daily pause comparison: ", g.message.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2163-daily-pause-last-run-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
