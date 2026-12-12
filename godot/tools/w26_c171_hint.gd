extends SceneTree
# Endless start banner capture.
# usage: -s tools/w26_c171_hint.gd -- <out.png> <mode>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var m = args[1]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = m
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.run_fade_t = 0.0
 await process_frame
 print("BANNER=", g.message.text.replace("\n", " | "))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
