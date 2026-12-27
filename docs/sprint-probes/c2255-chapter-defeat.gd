extends SceneTree
# C2255 probe: a defeat on a timed story chapter, part-way through the timer.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2255"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 var shots := 0
 for spec in [[2, 14.0], [4, 21.0], [1, 24.0]]:
  g.mode="story"; g.level=spec[0]; g.pieces=g.PIECES.slice(0,spec[0]+1)
  g.start_level(); g.set_process(false)
  g.elapsed=spec[1]; g.hearts=0; g.score=980; g.distance=140.0
  g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
  for i in range(4): await process_frame
  print("L%d t=%ds :: %s" % [spec[0], int(spec[1]), g.message.text.replace("\n"," | ")])
  if shots == 0:
   root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
  shots += 1
  for c in g.popup_stack.duplicate(): c.queue_free()
  for i in range(4): await process_frame
 quit(0)
