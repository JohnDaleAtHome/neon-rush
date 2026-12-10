extends SceneTree
# Magnet-glint capture: stage an orb with the magnet up, shoot at the pulse
# peak (frame 10 ~= sin peak at elapsed*9 = pi/2). usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_magnetglint_shot.gd -- <out.png>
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
 g.lane = 2
 g.magnet_time = 3
 var orb = g.box(Vector3(0.4, 0.4, 0.4), Vector3(g.LANES[0], 1.0, -12), Color("ffe4b8"))
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 var dt = 1.0 / 60.0
 for i in range(10): g._process(dt)
 await process_frame
 print("SHOT orb_scale=", orb.scale.x)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
