extends SceneTree
# Pause the playable calm-water crossing near the wave and near the arch.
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
 var wave := OS.get_cmdline_user_args()[1] == "390x844"
 g.level = 3
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 g.stop_audio()
 g.spawn_time = 99.0
 g._process(0.5)
 g.elapsed = 27.0
 g._process(0.05)
 assert(g.pending_advance)
 g.begin_unlock()
 g.input_action(-1 if wave else 1)
 for i in range(134 if wave else 222): g._process(1.0 / 60.0)
 assert(g.playable_sea_exit() and g.unlock_time > 2.0 and g.hearts == 3)
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
