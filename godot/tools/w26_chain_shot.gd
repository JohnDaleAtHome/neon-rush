extends SceneTree
# "1 MORE!" chain-telegraph capture: spawn two orbs onto the player, capture the
# pop a few frames after the second pickup. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_chain_shot.gd -- <out.png> [no_collect]
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var skip = args.size() > 1 and args[1] == "no_collect"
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
 var dt = 1.0 / 60.0
 if not skip:
  for k in [0, 1]:
   var orb = MeshInstance3D.new()
   var shape = SphereMesh.new()
   shape.radius = 0.23
   shape.height = 0.35
   orb.mesh = shape
   orb.position = g.player.position + Vector3(0, 1.0, -0.5)
   orb.material_override = g.material(Color("ffe4b8"), true)
   g.add_child(orb)
   orb.set_meta("kind", "orb")
   g.entities.append(orb)
   g._process(dt)
 for i in range(6): g._process(dt)
 await process_frame
 print("SHOT chain=", g.chain, " pops=", g.pops.size() if "pops" in g else -1)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
