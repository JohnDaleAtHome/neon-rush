extends SceneTree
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
 g.mode = "chase"
 g.start_level()
 g.stop_audio()
 g.collected = 6
 g.distance = 315.0
 g.elapsed = 74.0
 g.score = 1000.0
 g.chain_bonus = 25
 g.jump_bonus = 20
 g.risk_bonus = 15
 g.hearts = 1
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 await process_frame
 await process_frame
 print("CHASE ", g.message.text.replace("\n", " | "), " ", g.stats_button.get_global_rect().end.y, "/", root.get_visible_rect().size.y)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
