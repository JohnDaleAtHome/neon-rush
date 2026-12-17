extends SceneTree
# Render portrait pause backing in Classic and a Story discard confirmation.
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
 g.mode = "normal" if OS.get_cmdline_user_args()[1] == "390x844" else "story"
 g.start_level()
 g.stop_audio()
 g.spawn_time = 99.0
 for frame in range(480): g._process(1.0 / 60.0)
 g.running = true
 g.distance = 173.0 if g.mode == "normal" else 272.0
 g.hearts = 1
 g.score = 1284
 g.collected = 7 if g.mode == "normal" else 9
 g.elapsed = 16.0
 g.update_hud()
 g.toggle_pause()
 if g.mode == "story": g.request_discard("menu")
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
