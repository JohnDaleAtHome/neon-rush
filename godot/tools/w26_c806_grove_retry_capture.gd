extends SceneTree
# Render the Storm Sea checkpoint retry card.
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
 g.pieces = g.PIECES.slice(0,2)
 g.start_level()
 g.stop_audio()
 g.running = true
 g.hearts = 1
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 g.stop_audio()
 for i in range(90): await process_frame
 print("CINNAMON ", g.message.text.replace("\n", " | "), " lines=", g.message.get_line_count(), " action=", g.action.get_global_rect())
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
