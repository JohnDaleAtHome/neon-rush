extends SceneTree
# Beat-fade capture: open a beat card, step ~0.15s in, screenshot mid-fade.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_beatfade_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.mode = "normal"
 g.show_beat("THE MEADOW WAKES", "Lanterns burn for the Moon Festival.", "START NORMAL")
 var dt = 1.0 / 60.0
 for i in range(9): g._process(dt)
 await process_frame
 print("SHOT beat_fade_t=", snappedf(g.get("beat_fade_t") if g.get("beat_fade_t") != null else -1, 0.01), " panel_alpha=", snappedf(g.panel.modulate.a, 0.01))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
