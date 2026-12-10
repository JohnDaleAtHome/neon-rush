extends SceneTree
# Star-glint capture: drop a star and screenshot its gold glint trail.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_starfall_shot.gd -- <out.png>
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
 g.lane = 1
 var star = g.box(Vector3(0.5, 0.5, 0.5), Vector3(g.LANES[1] + 0.5, 9.0, -14.0), Color("ffb347"))
 star.set_meta("kind", "star")
 star.set_meta("lane", 1)
 g.entities.append(star)
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 await process_frame
 print("SHOT star_y=", star.position.y if is_instance_valid(star) else -99, " puffs=", g.dust_puffs.size())
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
