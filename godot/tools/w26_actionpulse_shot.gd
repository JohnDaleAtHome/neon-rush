extends SceneTree
# Action-pulse capture: open a beat card, screenshot the breathing action button.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_actionpulse_shot.gd -- <out.png>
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
 for i in range(40): g._process(dt)
 var mod_a = g.action.self_modulate
 for i in range(16): g._process(dt)
 var mod_b = g.action.self_modulate
 await process_frame
 print("SHOT mod_t0=", mod_a, " mod_t1=", mod_b, " changed=", mod_a != mod_b)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
