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
 g.mode = "chase"
 g.start_level()
 g.run_goal = OS.get_cmdline_user_args().size() > 3
 g.hearts = 1
 g.shadow_gap = 4.2
 g.shield = true
 g.magnet_time = 1.4
 g.pickup_feedback_time = 0.0
 g.story_line_time = 0.0
 g.update_hud()
 g.toggle_pause()
 g.request_discard("restart")
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.action.text == "KEEP RUN" and g.mode == "chase" and g.hearts == 1 and g.shield and g.magnet_time > 0)
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " / "))
 if g.run_goal: assert("This Gold goal still counts." in g.message.text and g.message.get_global_rect().end.y < g.panel.get_global_rect().position.y)
 print("HELP ", g.action.text, " pause ", g.message.get_global_rect(), " panel ", g.panel.get_global_rect(), " vp ", root.get_visible_rect(), " lines ", g.message.get_line_count())
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
