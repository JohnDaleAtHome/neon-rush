extends SceneTree
# Takeoff-dust capture: force a jump and screenshot a few frames in. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_takeoff_shot.gd -- <out.png> [frames]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var frames = int(args[1]) if args.size() > 1 else 7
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
 g.input_action(0)
 var dt = 1.0 / 60.0
 for i in range(frames): g._process(dt)
 await process_frame
 print("SHOT height=", g.height, " puffs=", g.dust_puffs.size(), " sparks=", g.apex_sparks.size() if "apex_sparks" in g else -1)
 if ("apex_sparks" in g) and g.apex_sparks.size() > 0:
  var sp = g.apex_sparks[0].node
  var sp2 = g.apex_sparks[0].node
  print("SHOT spark pos=", sp2.global_position, " screen=", g.camera.unproject_position(sp2.global_position), " behind=", g.camera.is_position_behind(sp2.global_position))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
