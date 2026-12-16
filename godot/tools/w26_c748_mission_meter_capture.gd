extends SceneTree
# Compare the mission meter with its caption in gathering and survival.
# usage: xvfb-run Godot --rendering-method gl_compatibility --resolution 390x844 -s tools/w26_c748_mission_meter_capture.gd -- <out.png> <0|1>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.rng.seed = 104729
 g.mode = "mission"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var survive := int(args[1]) == 1
 g.mission_cores = 6 if survive else 4
 var dt = 1.0 / 60.0
 for i in range(135): g._process(dt)
 if survive: g.mission_time = 9.0; g.update_hud()
 await process_frame
 var bar = g.get("chain_bar")
 print("SHOT cores=", g.mission_cores, " bar=", bar.visible if bar else null, " w=", snappedf(bar.size.x, 0.1) if bar else null, " color=", bar.color.to_html() if bar else null)
 print("POSITION=", bar.position, " CAPTION=", g.progress_label.position, " ", g.progress_label.text)
 var img = root.get_viewport().get_texture().get_image()
 quit(0 if img.save_png(out) == OK else 1)
