extends SceneTree
# Render the Story chapter 5 opening banner (palace line + Eclipse Key tutorial).
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.slice(0,5)
 g.start_level()
 g.stop_audio()
 for i in range(30): await process_frame
 print("HINT:", g.message.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
