extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = true
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 g.finale = true
 g.finale_stars = 7
 g.boss_hp = 0
 g.score = 470
 g.collected = 4
 g.end_finale()
 await process_frame
 print("MISSION COMPLETE: msg=", g.message.text)
 print("BREAKDOWN: ", g.score_breakdown())
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
