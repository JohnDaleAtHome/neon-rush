extends SceneTree
# Bolt-warning capture: closed shield window warns, screenshot the lane strip.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_boltwarn_shot.gd -- <out.png>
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
 g.boss_clock = 0.5
 var dt = 1.0 / 60.0
 for i in range(12): g._process(dt)
 await process_frame
 print("SHOT aim=", g.guardian_aim_event, " strip=", g.bolt_warn_strip != null if "bolt_warn_strip" in g else -99)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
