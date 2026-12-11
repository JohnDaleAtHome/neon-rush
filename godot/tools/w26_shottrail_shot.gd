extends SceneTree
# Shot-trail capture: stage the guardian fight, fire one shot, screenshot mid-flight.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_shottrail_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = ["a", "b", "c", "d", "e"]
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 for i in range(60): g._process(dt)
 var shot = g.box(Vector3(0.1, 0.1, 0.9), Vector3(g.player.position.x, 1.4, -1), Color("aaffdd"))
 shot.set_meta("kind", "shot")
 g.entities.append(shot)
 for i in range(4): g._process(dt)
 await process_frame
 var sh = null
 for e in g.entities:
  if e.get_meta("kind") == "shot": sh = e
 print("SHOT shot_z=", snappedf(sh.position.z, 0.1) if sh else null, " trail=", sh.has_meta("trail") if sh else null)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
