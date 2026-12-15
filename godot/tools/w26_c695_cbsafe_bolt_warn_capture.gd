extends SceneTree
# W26 cycle 695: colorblind-safe aimed-bolt lane paint - the warning strip
# under the safe palette at the same reduced-motion warning frame as c677.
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
 g.options.cbsafe = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.input_action(-1)
 for t in range(39): g._process(1.0/60.0)
 if g.last_open or g.guardian_aim_event != "warning" or g.guardian_aim.target_lane != 0 or g.lane != 0: quit(1); return
 var c = g.bolt_warn_strip.material_override.albedo_color
 print("CBS BOLT AIM WARNING: frame=",g.elapsed," lane=",g.lane," bolt=",g.guardian_aim.target_lane," strip=(",c.r,",",c.g,",",c.b,",",c.a,")")
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
