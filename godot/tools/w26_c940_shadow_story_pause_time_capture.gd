extends SceneTree
# Render the Story Shadow run clock at two different gaps.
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
 var danger := OS.get_cmdline_user_args()[1] == "844x390"
 g.level = 4
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 g.stop_audio()
 g.hearts = 1 if danger else 2
 g.score = 1284
 g.elapsed = 26.9 if danger else 14.9
 g.shadow_gap = 4.2 if danger else 12.6
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
