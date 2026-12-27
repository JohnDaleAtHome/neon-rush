extends SceneTree
# C2256 probe: a defeat on the Meadow, with dew gathered and with none.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2256"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 var shots := 0
 for dew in [3, 0]:
  g.mode="story"; g.level=0; g.pieces=[]
  g.start_level(); g.set_process(false)
  g.dew=dew; g.hearts=0; g.score=420; g.distance=90.0; g.elapsed=18.0
  g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
  for i in range(4): await process_frame
  print("DEW%d :: %s" % [dew, g.message.text.replace("\n"," | ")])
  if shots == 0:
   root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
  shots += 1
  for c in g.popup_stack.duplicate(): c.queue_free()
  for i in range(4): await process_frame
 quit(0)
