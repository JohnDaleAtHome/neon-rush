extends SceneTree
# Goal-complete capture: stage a run one frame before the gold goal, step past
# it, screenshot the celebration frame. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_goal_shot.gd -- <out.png> [frames]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var frames = int(args[1]) if args.size() > 1 else 14
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.distance = 249.0
 g.collected = 10
 var dt = 1.0 / 60.0
 for i in range(frames): g._process(dt)
 await process_frame
 print("SHOT goal=", g.run_goal, " bursts=", g.feel_bursts.size())
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
