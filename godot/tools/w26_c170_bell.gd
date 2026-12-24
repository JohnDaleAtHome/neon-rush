extends SceneTree
# Story death beat capture at a staged level/pieces state.
# usage: -s tools/w26_c170_bell.gd -- <out.png> <level>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var lv = int(args[1])
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "story"
 g.level = lv
 g.pieces = g.PIECES.slice(0, lv)
 g.start_level()
 g.stop_audio()
 g.hearts = 1
 g.hurt()
 await process_frame
 print("BELL=", g.message.text.replace("\n", " | "))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
