extends SceneTree
# Magnet-drift capture: stage three orbs ahead (left/right adjacent lanes plus
# a far one), run the magnet for ~1.4s, screenshot the pull toward Mochi.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_magnetdrift_shot.gd -- <out.png>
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
 g.magnet_time = 8.0
 var dt = 1.0 / 60.0
 var xs = [-2.2, 2.2, -2.2]
 var zs = [-15.0, -18.0, -21.0]
 for k in range(3):
  var orb = MeshInstance3D.new()
  var shape = SphereMesh.new()
  shape.radius = 0.23
  shape.height = 0.35
  orb.mesh = shape
  orb.position = Vector3(xs[k], 1.0, zs[k])
  orb.material_override = g.material(Color("ffe4b8"), true)
  g.add_child(orb)
  orb.set_meta("kind", "orb")
  g.entities.append(orb)
 for i in range(20): g._process(dt)
 await process_frame
 var px = g.player.position.x
 var xs_now = []
 for e in g.entities:
  if e.get_meta("kind") == "orb": xs_now.append(snappedf(e.position.x - px, 0.01))
 print("SHOT player_x=", px, " orb_dx=", xs_now)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
