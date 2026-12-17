extends SceneTree
# Frame the main menu sound action with sound initially off.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.gold_unlocked = false
 print("SOUND MENU ACTION ", g.sound_button.text)
 await RenderingServer.frame_post_draw
 var img = root.get_viewport().get_texture().get_image()
 quit(0 if img != null and img.save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
