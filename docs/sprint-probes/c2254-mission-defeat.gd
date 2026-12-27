extends SceneTree
# C2254 probe: the Mission defeat card with the Guardian still standing, at two
# different hit counts, plus the cleared case where the line must not appear.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2254"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 for hp in [3, 1]:
  g.mode="mission"; g.start_level(); g.set_process(false)
  g.mission_phase=2; g.boss_hp=hp; g.hearts=0; g.score=1820; g.distance=380.0; g.elapsed=64.0
  g.finish_run("The Guardian's bolt caught you.", "RUN OVER", "Jump the rings.")
  for i in range(4): await process_frame
  print("DEFEAT hp=%d :: %s" % [hp, g.message.text.replace("\n"," | ")])
  if hp == 3:
   root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
  for c in g.popup_stack.duplicate(): c.queue_free()
  for i in range(4): await process_frame
 # Story Palace defeat names the same count.
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6); g.start_level(); g.set_process(false)
 g.finale=false; g.boss_hp=2; g.score=2600; g.elapsed=90.0
 g.finish_run("The Guardian's bolt caught you.", "RUN OVER", "Jump the rings.")
 for i in range(4): await process_frame
 print("PALACE hp=2 :: %s" % g.message.text.replace("\n"," | "))
 for c in g.popup_stack.duplicate(): c.queue_free()
 for i in range(4): await process_frame
 g.mode="mission"; g.start_level(); g.set_process(false)
 g.mission_phase=2; g.boss_hp=0; g.score=2100; g.elapsed=70.0
 g.finish_run("Guardian calmed.", "", "Mission complete!")
 for i in range(4): await process_frame
 print("CLEAR :: %s" % g.message.text.replace("\n"," | "))
 quit(0)
