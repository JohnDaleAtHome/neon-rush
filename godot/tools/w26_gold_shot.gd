extends SceneTree
# Gold-unlock capture: push a run across 250m + 10 treats, screenshot the celebration.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_gold_shot.gd -- <out.png>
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
 g.options.gold = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.distance = 240.0
 g.collected = 10
 var dt = 1.0 / 60.0
 # Let the run-start GO! pop expire first so the GOLD! moment reads alone.
 for i in range(60): g._process(dt)
 g.distance = 249.9
 for i in range(6): g._process(dt)
 await process_frame
 print("SHOT goal=", g.run_goal, " gold=", g.options.gold, " pops=", g.score_pops.map(func(p): return p.node.text), " bursts=", g.feel_bursts.size())
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
