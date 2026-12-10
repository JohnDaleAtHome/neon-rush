extends SceneTree
# Guardian-hit capture: align, fire, screenshot the impact burst at the boss.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_bosshit_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = []
 for i in range(5): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.hearts = 99
 g.lane = 1
 g.boss_clock = 3.0
 g.fire_time = 0
 g.input_action(3)
 var dt = 1.0 / 60.0
 for i in range(60):
  g._process(dt)
  if g.boss_hits > 0: break
 for i in range(4): g._process(dt)
 await process_frame
 print("SHOT hits=", g.boss_hits, " hp=", g.boss_hp, " bursts=", g.feel_bursts.size())
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
