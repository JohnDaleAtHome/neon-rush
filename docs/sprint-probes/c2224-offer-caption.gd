extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound=false
 g.mode="story"; g.level=4; g.pieces=g.PIECES.slice(0,4)
 g.start_level(); g.stop_audio()
 g.spawn_time=9999
 g.score=168
 g.hearts=9
 for i in range(1760):
  g.spawn_time=9999; g.shadow_gap=60.0
  g._process(1.0/60.0)
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("OFFER text=%s" % [g.message.text.replace("\n"," | ")])
 quit(0)
