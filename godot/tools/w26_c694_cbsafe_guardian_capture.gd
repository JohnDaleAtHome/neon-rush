extends SceneTree
# W26 cycle 694: colorblind-safe guardian open window - steady reduced-motion
# frame with the shield open; the HP bar and the guardian ring read the
# open-window color.
func _init(): call_deferred("run")
func run():
 var out = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.options.sound = false
 g.options.light = false
 g.options.cbsafe = true
 # Truly reduced motion: system off, motion reduced on.
 g.options.motion_system = false
 g.options.motion = true
 g.pieces = ["a","b","c","d","e"]
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.boss_clock = 3.0
 var dt = 1.0 / 60.0
 for i in range(8): g._process(dt)
 g.boss_clock = 3.0
 g._process(dt)
 await process_frame
 print("SHOT open=", g.last_open, " bar_color=", g.chain_bar.color, " ring=", g.boss.get_node("EclipseRing").material_override.albedo_color)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
