extends SceneTree
# Cross the gold goal after unlocking gold accents and turning them off.
# usage: xvfb-run Godot --rendering-method gl_compatibility --resolution 390x844 -s tools/w26_c753_repeat_gold_capture.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 g.gold_unlocked = true
 g.options.gold = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.distance = 221.0
 g.collected = 10
 var dt = 1.0 / 60.0
 # Let the run-start GO! pop expire first so the GOLD! moment reads alone.
 for i in range(60): g._process(dt)
 g.distance = 249.9
 for i in range(6): g._process(dt)
 await process_frame
 print("GOLD goal=", g.run_goal, " accents=", g.options.gold, " banner=", g.message.text)
 var img = root.get_viewport().get_texture().get_image()
 quit(0 if img.save_png(out) == OK else 1)
