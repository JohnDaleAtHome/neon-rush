extends SceneTree
# Generic gameplay capture. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 --headless? no -s tools/w26_gameplay_shot.gd -- <out.png> [frames] [lane] [mode] [level] [seed]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var frames = int(args[1]) if args.size() > 1 else 150
 var lane = int(args[2]) if args.size() > 2 else 1
 var mode = args[3] if args.size() > 3 else "story"
 var level = int(args[4]) if args.size() > 4 else 0
 var seedv = int(args[5]) if args.size() > 5 else 104729
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = seedv
 g.mode = mode
 g.level = level
 g.pieces = []
 for i in range(level): g.pieces.append("P%d" % i)
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false  # full feel for captures (user:// options persist across runs)
 g.apply_options()
 g.spawn_time = 9999
 g.lane = lane
 var dt = 1.0 / 60.0
 for i in range(frames): g._process(dt)
 await process_frame
 if "dust_puffs" in g: print("SHOT dust=", g.dust_puffs.size())
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
