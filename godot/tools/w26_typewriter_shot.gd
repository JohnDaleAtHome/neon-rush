extends SceneTree
# Typewriter capture: story level start, step 0.5s, screenshot the partial line.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_typewriter_shot.gd -- <out.png>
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
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 await process_frame
 print("SHOT line_time=", snappedf(g.story_line_time, 0.01), " shown='", g.status_label.text, "'")
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
