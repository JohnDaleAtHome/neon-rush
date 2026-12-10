extends SceneTree
# Near-miss whoosh capture: stage a tall hazard in the adjacent lane, run it
# past the player, screenshot right as the near miss pays. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_whoosh_shot.gd -- <out.png>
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
 var hz = g.box(Vector3(0.8, 2.6, 0.8), Vector3(1.4, 1.3, -6.0), Color("b84569"))
 hz.set_meta("kind", "tall")
 g.entities.append(hz)
 var dt = 1.0 / 60.0
 var pay_frame = -1
 for i in range(150):
  g._process(dt)
  if pay_frame < 0 and ("whooshes" in g) and g.whooshes.size() > 0: pay_frame = i
  if pay_frame >= 0 and i >= pay_frame + 2: break
 await process_frame
 print("SHOT whooshes=", g.whooshes.size() if "whooshes" in g else -1, " score=", g.score)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
