extends SceneTree
# LIMBO capture: slide under a staged beam, screenshot the pop after it passes.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_limbo_shot.gd -- <out.png>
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
 var beam = g.box(Vector3(1.4, 0.4, 1.2), Vector3(g.LANES[1], 1.65, -3.0), g.hazard_color("beam"))
 beam.set_meta("kind", "beam")
 beam.set_meta("lane", 1)
 g.entities.append(beam)
 g.slide_time = 0.65
 var dt = 1.0 / 60.0
 for i in range(40): g._process(dt)
 await process_frame
 print("SHOT beam_z=", beam.position.z if is_instance_valid(beam) else -99, " slide=", g.slide_time)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
