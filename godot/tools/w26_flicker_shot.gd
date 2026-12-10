extends SceneTree
# Guard-flicker capture: hurt the bunny, then screenshot a hidden flicker frame.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_flicker_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "chase"
 g.level = 0
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.hearts = 3
 var hz = g.box(Vector3(1.4, 0.8, 1.2), Vector3(g.LANES[1], 0.4, -1.0), g.hazard_color("low"))
 hz.set_meta("kind", "low")
 hz.set_meta("lane", 1)
 g.entities.append(hz)
 var dt = 1.0 / 60.0
 for i in range(200):
  g._process(dt)
  if g.guard > 0 and not g.player.visible: break
 await process_frame
 print("SHOT guard=", g.guard, " visible=", g.player.visible)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
