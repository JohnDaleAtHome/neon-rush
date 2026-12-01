extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"; g.level = 2; g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.start_level(); g.stop_audio()
 var h=null
 for tries in range(80):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  if g.entities.size()>0 and g.entities[0].get_meta("kind")=="low":
   h=g.entities[0];break
 if h==null: print("NO-LOW");quit(1);return
 var dt = 1.0 / 60.0
 for i in range(180):
  if is_instance_valid(h) and h.position.z>-9.0: break
  g._process(dt)
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("ICE-OK z=",h.position.z if is_instance_valid(h) else -99)
 quit(0)
