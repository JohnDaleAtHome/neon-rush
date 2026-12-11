extends SceneTree
# FIRE-button capture: screenshot the button with the shield open or closed.
# usage: xvfb-run Godot ... -s tools/w26_firebtn_shot.gd -- <out.png> <open|closed>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var want_open = args.size() > 1 and args[1] == "open"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.pieces = ["a","b","c","d","e"]
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.boss_clock = 3.0 if want_open else 0.5
 var dt = 1.0 / 60.0
 for i in range(8): g._process(dt)
 g.boss_clock = 3.0 if want_open else 0.5
 g._process(dt)
 await process_frame
 var fb = g.get("fire_button")
 print("SHOT open=", g.last_open, " fire_modulate=", fb.modulate if fb != null else "none")
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
