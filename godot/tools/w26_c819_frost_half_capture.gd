extends SceneTree
# Render the status strip at the halfway point of a timed Story chapter.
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
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 g.running = true
 g.mission_phase = 1
 g.mission_cores = 6
 g.mission_time = 9.1
 g.banner_time = 0.0
 g.story_line_time = 0.0
 g._process(0.016)
 g.update_hud()
 g.set_process(false)
 await process_frame
 await process_frame
 print("HALF status=", g.status_label.text, " progress=", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
