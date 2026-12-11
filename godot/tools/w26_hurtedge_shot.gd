extends SceneTree
# Hurt-edge capture: take a hit from the left, screenshot the edge flash.
# usage: xvfb-run Godot ... -s tools/w26_hurtedge_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 1
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 g.hurt(-1.0)
 for i in range(8): g._process(dt)
 await process_frame
 var he = g.get("hurt_edge")
 print("SHOT hearts=", g.hearts, " edge=", he != null, " edge_visible=", he.visible if he != null else false, " alpha=", snappedf(he.color.a, 0.01) if he != null else -1, " anchor_r=", he.anchor_right if he != null else -1)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
