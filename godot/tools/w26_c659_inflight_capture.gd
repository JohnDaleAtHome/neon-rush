extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.buttons = true
 g.options.reduced_motion = true
 g.start_level()
 g.spawn_time = 999.0
 g._process(1.0/60.0)
 g.lane = 2
 for t in range(144): g._process(1.0/60.0)
 if not g.last_open or not g.guardian_bolt_approaching(): quit(1); return
 print("OPEN WITH BOLT: ", g.message.text, " | ", g.progress_label.text)
 g.boss_hits = 2
 g.update_hud()
 print("SPENT WITH BOLT: ", g.message.text, " | ", g.progress_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
