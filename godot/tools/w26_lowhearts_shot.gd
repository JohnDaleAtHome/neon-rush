extends SceneTree
# Low-hearts HUD capture. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_lowhearts_shot.gd -- <out.png> [hearts] [frames]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var hearts = int(args[1]) if args.size() > 1 else 1
 var frames = int(args[2]) if args.size() > 2 else 60
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 1
 g.pieces = ["P0"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.hearts = hearts
 var dt = 1.0 / 60.0
 for i in range(frames): g._process(dt)
 await process_frame
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
