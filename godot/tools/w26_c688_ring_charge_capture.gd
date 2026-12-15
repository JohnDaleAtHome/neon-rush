extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.buttons = true
 g.start_level()
 g.rng.seed = 104729
 g.spawn_time = 999.0
 for t in range(760):
  if g.guardian_aim_event == "warning" and g.lane == g.guardian_aim.target_lane:
   g.input_action(1 if g.lane < 2 else -1)
  g._process(1.0/60.0)
  if g.eclipse_ring_event == "telegraph": break
 if not g.running or g.last_open or g.hearts != 3 or g.eclipse_ring_event != "telegraph": quit(1); return
 var guard = 0
 while g.eclipse_ring_event == "telegraph" and g.eclipse_rings.telegraph_age < 0.9 and guard < 120:
  g._process(1.0/60.0)
  guard += 1
 if g.eclipse_ring_event != "telegraph": quit(1); return
 print("RING CHARGING: frame=",g.elapsed," age=",g.eclipse_rings.telegraph_age," hearts=",g.hearts," ghost=",g.ring_ghost!=null," | ",g.status_label.text," | ",g.message.text," | ",g.progress_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
