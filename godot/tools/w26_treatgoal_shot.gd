extends SceneTree
# Treat-goal capture: collect the 10th treat, screenshot the TREAT GOAL! pop.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_treatgoal_shot.gd -- <out.png>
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
 g.collected = 9
 var dt = 1.0 / 60.0
 for i in range(10): g._process(dt)
 var orb = g.box(Vector3(0.5, 0.5, 0.5), Vector3(0, 0.5, -7), Color("9fd8ff"))
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 for i in range(120):
  g._process(dt)
  var found = false
  for p in g.score_pops:
   if p.node.text == "TREAT GOAL!": found = true
  if found: break
 for i in range(3): g._process(dt)
 await process_frame
 print("SHOT collected=", g.collected, " announced=", g.get("treat_goal_announced"), " pops=", g.score_pops.map(func(p): return p.node.text))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
