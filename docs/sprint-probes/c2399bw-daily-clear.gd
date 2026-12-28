extends SceneTree
func _init(): call_deferred("run")
var g
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots/dclear")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="daily"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(90): g._process(1.0/60.0); await process_frame
 print("start dist=", int(g.distance), " running=", g.running)
 g.distance = 302.0
 for f in range(90): g._process(1.0/60.0); await process_frame
 print("after dist=", int(g.distance), " running=", g.running)
 print("MESSAGE:\n", g.message.text)
 print("ACTION=", g.action.text)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/dclear/clear1.png")
 # second run the same day
 g.action.emit_signal("pressed")
 for f in range(120): g._process(1.0/60.0); await process_frame
 print("second run running=", g.running, " dist=", int(g.distance))
 g.distance = 302.0
 for f in range(90): g._process(1.0/60.0); await process_frame
 print("second MESSAGE:\n", g.message.text)
 print("second ACTION=", g.action.text)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/dclear/clear2.png")
 quit(0)
