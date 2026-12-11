extends SceneTree
# Story-bar capture: story L1 halfway through the path timer, screenshot the bar.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_storybar_shot.gd -- <out.png>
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
 g.pieces = ["a"]
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.elapsed = 12.5
 var dt = 1.0 / 60.0
 for i in range(6): g._process(dt)
 await process_frame
 var bar = g.get("chain_bar")
 print("SHOT elapsed=", snappedf(g.elapsed, 0.1), " bar=", bar.visible if bar else null, " w=", snappedf(bar.size.x, 0.1) if bar else null, " color=", bar.color.to_html() if bar else null)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
