extends SceneTree
# Chain-hot capture: chain=2 with 0.6s left, screenshot the flashing bar.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_chainhot_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.chain = 2
 g.chain_time = 0.62
 var dt = 1.0 / 60.0
 for i in range(6): g._process(dt)
 g.chain_time = 0.62
 g._process(dt)
 await process_frame
 print("SHOT chain=", g.chain, " time=", snappedf(g.chain_time, 0.01), " bar_color=", g.chain_bar.color, " bar_w=", snappedf(g.chain_bar.size.x, 0.1))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
