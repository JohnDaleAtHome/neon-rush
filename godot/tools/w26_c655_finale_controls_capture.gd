extends SceneTree
# C655: capture the touch controls as the finale starts. Run:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_c655_finale_controls_capture.gd -- <out.png> [steps]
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
 g.options.buttons = true
 g.options.reduced_motion = true
 g.start_level(); g.stop_audio()
 var dt = 1.0 / 60.0
 for i in range(60): g._process(dt)
 g.begin_finale()
 g.update_hud()
 print("FINALE FIRE CONTROL: ",g.fire_button.visible, " movement=",g.controls.get_child(0).visible)
 var n = int(args[1]) if args.size()>1 else 240
 for i in range(n): g._process(dt)
 await process_frame
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(args[0])
 print("W25-FINALE-CAPTURE-OK -> ", args[0])
 quit(0)
