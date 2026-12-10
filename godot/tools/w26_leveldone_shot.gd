extends SceneTree
# Story level-complete burst capture: push elapsed to the advance threshold.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_leveldone_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 1
 g.pieces = ["Piece 0"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.elapsed = 24.4
 var dt = 1.0 / 60.0
 for i in range(42): g._process(dt)
 g.on_action()
 for i in range(8): g._process(dt)
 await process_frame
 print("SHOT pending=", g.pending_advance, " bursts=", g.feel_bursts.size())
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
