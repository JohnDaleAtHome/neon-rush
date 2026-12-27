extends SceneTree
# C2251 probe: the pause card in Classic, with a saved distance record and a run
# that is short of it. Prints the card before and after the change.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2251"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="normal"; g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.stats["normal"] = {"best": 4820, "distance": 812, "runs": 14}
 g.score=4780; g.distance=798.0; g.collected=7; g.elapsed=52.0
 for i in range(6): g._process(1.0/60.0)
 g.toggle_pause()
 for i in range(8): await process_frame
 print("CARD " + g.message.text.replace("\n"," | "))
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
