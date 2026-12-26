extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.stars = false
 g.mode = "story"
 g.mode_select.select(0)
 g.stats.erase("story")
 g.return_menu()
 for i in range(4): await process_frame
 var goal: String = "Collect %d dew drops, then take the vial." % g.MEADOW_DEW_GOAL
 var after := args[0] == "after"
 assert((goal in g.message.text) == after)
 assert(g.action.text == "BEGIN JOURNEY" and g.action.has_focus() and not g.running)
 assert(g.level == 0 and g.pieces.is_empty() and is_equal_approx(g.panel.modulate.a, 1.0))
 print("Initial Story preview: ", g.message.text.replace("\n", " / "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2138-first-story-goal-%s-%s.png" % [args[0], args[1]]) == OK)
 g.on_action()
 assert(g.running and g.level == 0)
 g.dew = g.MEADOW_DEW_GOAL - 1
 g._process(0.016)
 assert(not g.pending_advance and g.pieces.is_empty())
 g.dew += 1
 g._process(0.016)
 assert(g.pending_advance and g.action.text == "TAKE MOON DEW VIAL" and g.pieces.is_empty())
 print("Actual run at ", g.dew, " dew: ", g.action.text, "; no piece taken yet")
 quit()
