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
 g._process(1.0/60.0)
 g.input_action(1)
 for t in range(90): g._process(1.0/60.0)
 if g.last_open or g.guardian_aim_event != "released" or g.approaching_guardian_bolt_lane() != 1 or g.lane != 2: quit(1); return
 print("BOLT CLOSED: frame=",g.elapsed," lane=",g.lane," bolt=",g.approaching_guardian_bolt_lane()," hearts=",g.hearts," | ",g.message.text," | ",g.progress_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
