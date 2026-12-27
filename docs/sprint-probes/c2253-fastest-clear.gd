extends SceneTree
# C2253 probe: the Mission results card when a clear sets the fastest time, when
# it beats an existing one, and when it is slower than the record.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2253"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.stats.erase("mission")
 var shots := 0
 for spec in [[95.0, "first"], [80.0, "better"], [130.0, "slower"]]:
  g.mode="mission"; g.start_level(); g.set_process(false)
  g.mission_phase=2; g.boss_hp=0; g.elapsed=spec[0]
  g.finale_stars=2
  g.end_finale()
  for i in range(4): await process_frame
  print("CASE %s elapsed=%ds record=%d :: %s" % [spec[1], int(spec[0]), int(g.stats.mission.get("fastest",0)), g.message.text.replace("\n"," | ")])
  if shots == 1:
   root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
  shots += 1
  for c in g.popup_stack.duplicate(): c.queue_free()
  for i in range(4): await process_frame
 quit(0)
