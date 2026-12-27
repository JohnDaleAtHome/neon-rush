extends SceneTree
# C2242 probe: the Meadow's HUD and pause card. Same staged Meadow state on both
# builds (3 dew, 140 points, 14s in) so the only difference is the cell that
# used to read "Bridge 0 / 5". Prints both strings and saves both frames.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2242"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=0; g.pieces=[]
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.score=140; g.dew=3; g.distance=88.0; g.elapsed=14.0
 for i in range(6): g._process(1.0/60.0)
 await process_frame
 print("HUD: " + g.hud.text.replace("\n"," | "))
 root.get_viewport().get_texture().get_image().save_png("%s-play.png" % out)
 g.toggle_pause()
 for i in range(6): await process_frame
 print("PAUSE: " + g.message.text.replace("\n"," | "))
 root.get_viewport().get_texture().get_image().save_png("%s-pause.png" % out)
 quit(0)
