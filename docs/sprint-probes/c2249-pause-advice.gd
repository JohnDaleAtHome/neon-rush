extends SceneTree
# C2249 probe: the Starlight pause card, which now names the ring cue.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2249"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 g.finale_stars=3; g.score=420
 for i in range(6): g._process(1.0/60.0)
 g.toggle_pause()
 for i in range(8): await process_frame
 print("ADVICE " + g.message.text.replace("\n"," | "))
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
