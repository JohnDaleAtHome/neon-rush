extends SceneTree
# Gold-flash capture: end a run on a new best, screenshot the gold beat flash.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_goldflash_shot.gd -- <out.png>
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
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 g.run_best_at_start = 10
 g.score = 500
 g.finish_run("probe")
 g._process(dt)
 await process_frame
 var gf = g.get("gold_flash")
 print("SHOT flash=", gf.visible if gf else null, " a=", snappedf(gf.color.a, 0.02) if gf else null)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
