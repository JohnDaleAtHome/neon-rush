extends SceneTree
# W24 lane framing capture: synchronous stepping (campaign_record pattern),
# parks Mochi left then right, one rendered frame each. Run:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w24_lane_capture.gd
func _init(): call_deferred("run")

func snap(out):
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("W24-CAPTURE-OK -> ", out)

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"; g.level = 0; g.pieces = []
 g.options.sound = false
 g.start_level(); g.stop_audio()
 var dt = 1.0 / 60.0
 for i in range(90): g._process(dt)
 g.lane = 0
 for i in range(60): g._process(dt)
 await process_frame
 print("left player_x=", g.player.position.x, " fov=", g.camera.fov)
 await snap("/tmp/w24cap_left.png")
 g.lane = 2
 for i in range(60): g._process(dt)
 await process_frame
 print("right player_x=", g.player.position.x)
 await snap("/tmp/w24cap_right.png")
 quit(0)
