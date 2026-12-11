extends SceneTree
# Shooting-star capture: force a streak, screenshot it mid-flight.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_shooting_shot.gd -- <out.png>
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
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 for i in range(10): g._process(dt)
 if g.get("shoot_star_next") != null: g.shoot_star_next = 0.0
 for i in range(27): g._process(dt)
 await process_frame
 var st = g.get("shoot_star")
 if st != null:
  print("SHOT star=true pos=", st.position, " alpha=", snappedf(st.modulate.a, 0.01))
 else:
  print("SHOT star=false")
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
