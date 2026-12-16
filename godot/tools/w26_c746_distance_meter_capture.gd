extends SceneTree
# Compare the Daily and Classic distance target bars with their captions.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_goalbar_shot.gd -- <out.png>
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
 g.mode = "daily" if args.size() > 1 and args[1] == "daily" else "normal"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.distance = 150.0 if g.mode == "daily" else 125.0
 g.collected = 0 if g.mode == "daily" else 5
 var dt = 1.0 / 60.0
 for i in range(50): g._process(dt)
 await process_frame
 var bar = g.get("chain_bar")
 print("SHOT dist=", snappedf(g.distance, 0.1), " treats=", g.collected, " bar=", bar.visible if bar else null, " w=", snappedf(bar.size.x, 0.1) if bar else null)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("POSITION=", bar.position, " caption=", g.progress_label.text)
 quit(0)
