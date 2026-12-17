extends SceneTree
# Render the Story pause goal in the Meadow and Storm Sea.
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
 g.level = 0 if OS.get_cmdline_user_args()[1] == "390x844" else 3
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 g.stop_audio()
 g.spawn_time = 99.0
 g._process(0.5)
 g.running = true
 g.distance = 272.0
 g.hearts = 1
 g.score = 1284
 g.collected = 9
 g.elapsed = 16.0
 g.dew = 4 if g.level == 0 else 0
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
