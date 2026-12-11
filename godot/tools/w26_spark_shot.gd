extends SceneTree
# Spark capture: stage an orb collect, screenshot the gold mote mid-flight to the HUD.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_spark_shot.gd -- <out.png>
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
 for i in range(30): g._process(dt)
 var orb = g.box(Vector3(0.5, 0.5, 0.5), Vector3(0, 0.5, -7), Color("9fd8ff"))
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 # run until collected, then a few frames so the spark is mid-flight
 var collected_frame = -1
 for i in range(120):
  g._process(dt)
  var sparks = g.get("collect_sparks")
  if sparks != null and sparks.size() > 0:
   collected_frame = i
   break
 for i in range(9): g._process(dt)
 await process_frame
 var sparks = g.get("collect_sparks")
 if sparks != null and sparks.size() > 0:
  var sp = sparks[0]
  print("SHOT sparks=", sparks.size(), " pos=", sp.node.position, " from=", sp.from, " alpha=", snappedf(sp.node.modulate.a, 0.01))
 else:
  print("SHOT sparks=0")
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
