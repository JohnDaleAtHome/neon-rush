extends SceneTree
# Capture placement of the meter below the chain or magnet countdown.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_hudpulse_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = (args.size() > 1 and args[1] == "reduced")
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 for n in range(3 if args.size() > 1 and args[1] == "magnet" else 1):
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
 for i in range(5): g._process(dt)
 await process_frame
 print("PICKUP METER: ", g.status_label.text, " position=", g.chain_bar.position)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
