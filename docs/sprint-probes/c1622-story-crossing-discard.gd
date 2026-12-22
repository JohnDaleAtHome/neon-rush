extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.refresh_mode_bests()
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.pickup_feedback_time = 0.0
 g.story_line_time = 0.0
 g.update_hud()
 g.begin_unlock()
 g.toggle_pause()
 g.request_discard("restart")
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.action.text == "KEEP RUN" and g.level == 3 and g.unlock and g.pieces.size() == 3)
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " / "))
 print("HELP ", g.action.text, " pause ", g.message.get_global_rect(), " panel ", g.panel.get_global_rect(), " vp ", root.get_visible_rect(), " lines ", g.message.get_line_count())
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
