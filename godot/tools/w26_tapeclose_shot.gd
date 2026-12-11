extends SceneTree
# Tape capture: stage a stored best distance, run toward it, screenshot the gold tape.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_tape_shot.gd -- <out.png>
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
 g.stats["normal"] = {"best": 500, "distance": 120, "treats": 0, "seconds": 0, "runs": 3}
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 # run ~78m so the tape (at 120m) is ~42m ahead and in view
 for i in range(700):
  g._process(dt)
  if g.distance >= 106: break
 for i in range(4): g._process(dt)
 await process_frame
 var tape = g.get("best_tape")
 print("SHOT dist=", snappedf(g.distance, 0.1), " tape=", tape != null, " tape_z=", snappedf(tape.position.z, 0.1) if tape != null else -999, " tape_dist=", g.get("best_tape_dist"))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
