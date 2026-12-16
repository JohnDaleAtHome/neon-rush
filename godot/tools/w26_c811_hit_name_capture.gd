extends SceneTree
# Render the status strip after a surviving tall-block hit.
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
 g.level = 1
 g.pieces = g.PIECES.slice(0,1)
 g.start_level()
 g.stop_audio()
 g.running = true
 g.guard = 0.0
 g.hearts = 3
 g.last_hit_kind = "tall"
 g.hurt()
 g.update_hud()
 await process_frame
 await process_frame
 print("HIT ", g.status_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
