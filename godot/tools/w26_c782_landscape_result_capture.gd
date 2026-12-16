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
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 g.finale = true
 g.finale_stars = 7
 g.collected = 6
 g.distance = 315.0
 g.elapsed = 74.0
 g.score = 1070.0
 g.chain_bonus = 25
 g.jump_bonus = 20
 g.risk_bonus = 15
 g.boss_hp = 0
 g.end_finale()
 await process_frame
 print("MISSION ", g.message.text.replace("\n", " | "), " ", g.stats_button.get_global_rect().end.y, "/", root.get_visible_rect().size.y)
 print("WIDTH ", g.message.size.x, " lines=", g.message.get_line_count())
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
