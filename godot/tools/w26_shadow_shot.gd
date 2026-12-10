extends SceneTree
# Shadow-warning capture: stage a near shadow gap and screenshot the HUD.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_shadow_shot.gd -- <out.png> [gap]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var gap = float(args[1]) if args.size() > 1 else 4.5
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "chase"
 g.level = 0
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.shadow_gap = gap
 g._process(1.0 / 60.0)
 g.shadow_gap = gap
 g.update_hud()
 await process_frame
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
