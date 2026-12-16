extends SceneTree
# Render the Daily replay opening hint.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 g.mode = "daily"
 g.stats["daily_last_date"] = g.daily_date()
 g.start_level()
 g.stop_audio()
 await process_frame
 await process_frame
 print("REPLAY ", g.message.text.replace("\n", " | "), " lines=", g.message.get_line_count())
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
