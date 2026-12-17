extends SceneTree
# Render the Daily pause restart confirmation.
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
 g.start_level()
 g.stop_audio()
 g.running = true
 g.toggle_pause()
 g.request_discard("restart")
 await process_frame
 await process_frame
 print("DISCARD ", g.message.text.replace("\n", " | "), " / action=", g.action.text, " / menu=", g.fresh_button.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
