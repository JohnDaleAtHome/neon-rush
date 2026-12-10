extends SceneTree
# Shadow-creep capture: put the shadow close, screenshot the rising darkness.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_creep_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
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
 g.lane = 1
 g.shadow_gap = 5.0
 var dt = 1.0 / 60.0
 for i in range(12): g._process(dt)
 await process_frame
 print("SHOT gap=", g.shadow_gap, " creep=", g.shadow_creep != null if "shadow_creep" in g else -99)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
