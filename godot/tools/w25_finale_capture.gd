extends SceneTree
# W25: finale diorama framing capture at 390x844. Run:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w25_finale_capture.gd -- <out.png> [steps]
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"; g.level = 5; g.pieces = [1,2,3,4,5]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 var dt = 1.0 / 60.0
 for i in range(60): g._process(dt)
 g.begin_finale()
 var n = int(args[1]) if args.size()>1 else 240
 for i in range(n): g._process(dt)
 await process_frame
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(args[0])
 print("W25-FINALE-CAPTURE-OK -> ", args[0])
 quit(0)
