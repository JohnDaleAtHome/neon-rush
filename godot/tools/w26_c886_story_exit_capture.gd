extends SceneTree
# Render the Story pause exit confirmation.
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
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.start_level()
 g.stop_audio()
 g.running = true
 g.toggle_pause()
 g.request_discard("menu")
 await process_frame
 await process_frame
 print("DISCARD ", g.message.text.replace("\n", " | "), " / action=", g.action.text, " / menu=", g.menu_button.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
