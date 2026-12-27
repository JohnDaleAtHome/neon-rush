extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var lvl=int(args[1])
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound=false
 g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl+1)
 g.start_level(); g.stop_audio()
 g.score=168; g.hearts=9
 var frames=int((float(g.STORY_DURATIONS[lvl])+0.6)*60.0)+20
 for i in range(frames):
  g.spawn_time=9999; g.shadow_gap=60.0; g.dew=999
  g._process(1.0/60.0)
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("CLEAR lvl=%d pending=%s text=%s" % [lvl, str(g.pending_advance), g.message.text.replace("\n"," | ")])
 quit(0)
