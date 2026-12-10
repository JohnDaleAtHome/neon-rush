extends SceneTree
# Shooting-star capture: force an immediate spawn and screenshot mid-flight.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_shooting_shot.gd -- <out.png> [no_star]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var skip = args.size() > 1 and args[1] == "no_star"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 777
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 if not skip and "shoot_star_clock" in g:
  g.shoot_star_clock = 0.01
 for i in range(22): g._process(dt)
 await process_frame
 print("SHOT stars=", g.shooting_stars.size() if "shooting_stars" in g else -1)
 if ("shooting_stars" in g) and g.shooting_stars.size() > 0:
  var sn = g.shooting_stars[0].node
  print("SHOT pos=", sn.global_position, " screen=", g.camera.unproject_position(sn.global_position), " behind=", g.camera.is_position_behind(sn.global_position))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
