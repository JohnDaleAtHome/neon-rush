extends SceneTree
# Milestone capture: push distance just under 500m, step until the mark pops.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_milestone_shot.gd -- <out.png>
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
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.distance = 499.5
 g.dist_mark = 4
 var dt = 1.0 / 60.0
 for i in range(10): g._process(dt)
 await process_frame
 print("SHOT dist=", g.distance, " mark=", g.dist_mark)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
