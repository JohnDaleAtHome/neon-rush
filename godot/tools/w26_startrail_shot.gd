extends SceneTree
# Star-trail capture: spawn a finale star, let it fall a moment, screenshot it.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_startrail_shot.gd -- <out.png>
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
 # Spawn a star the same way the finale storm does.
 var star = g.box(Vector3(0.5, 0.5, 0.5), Vector3(0, 7.0, -18.0), Color("ffb347"))
 g.falling_star.build(star)
 star.set_meta("kind", "star")
 star.set_meta("lane", 1)
 g.entities.append(star)
 var dt = 1.0 / 60.0
 for i in range(50): g._process(dt)
 await process_frame
 var st = null
 for e in g.entities:
  if e.get_meta("kind") == "star": st = e
 print("SHOT star_y=", snappedf(st.position.y, 0.1) if st else null, " trail=", st.has_meta("trail") if st else null)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
