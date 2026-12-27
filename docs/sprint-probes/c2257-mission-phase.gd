extends SceneTree
# C2257 probe: Mission defeats in the mochi phase and the crossing, where the
# run never reached the Guardian.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2257"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 var shots := 0
 for spec in [[0, 2, 4], [1, 5, 9]]:
  g.mode="mission"; g.start_level(); g.set_process(false)
  g.mission_phase=spec[0]; g.mission_cores=spec[1]; g.mission_time=spec[2]
  g.hearts=0; g.score=640; g.elapsed=26.0
  g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
  for i in range(4): await process_frame
  print("P%d :: %s" % [spec[0], g.message.text.replace("\n"," | ")])
  if shots == 0:
   root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
  shots += 1
  for c in g.popup_stack.duplicate(): c.queue_free()
  for i in range(4): await process_frame
 quit(0)
