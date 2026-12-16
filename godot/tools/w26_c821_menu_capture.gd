extends SceneTree
# Render the main menu after a fresh launch.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stop_audio()
 await process_frame
 await process_frame
 print("MENU ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
