extends SceneTree
# So-close capture: let a 2/3 chain expire, screenshot the SO CLOSE! pop.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_soclose_shot.gd -- <out.png>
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
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 for p in g.score_pops.duplicate(): p.node.queue_free(); g.score_pops.erase(p)
 g.chain = 2
 g.chain_time = 0.05
 for i in range(12): g._process(dt)
 await process_frame
 print("SHOT chain=", g.chain, " pops=", g.score_pops.map(func(p): return p.node.text))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
