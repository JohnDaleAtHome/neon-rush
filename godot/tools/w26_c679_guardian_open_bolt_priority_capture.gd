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
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.input_action(-1)
 for t in range(39): g._process(1.0/60.0)
 if g.guardian_aim.target_lane != 0: quit(1); return
 g.input_action(1)
 for t in range(106): g._process(1.0/60.0)
 if not g.last_open or g.boss_hits != 0 or g.hearts != 3 or g.approaching_guardian_bolt_lane() != 0 or g.boss_lane != 0 or g.lane != 1: quit(1); return
 print("OPEN, BOLT IN FIRE LANE: frame=",g.elapsed," lane=",g.lane," boss=",g.boss_lane," bolt=",g.approaching_guardian_bolt_lane()," hearts=",g.hearts," | ",g.message.text," | ",g.progress_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
