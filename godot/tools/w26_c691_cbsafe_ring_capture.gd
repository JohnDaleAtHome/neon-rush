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
 g.options.motion_system = false
 g.options.cbsafe = true
 g.options.motion = true
 g.start_level()
 g.rng.seed = 104729
 g.spawn_time = 999.0
 for t in range(760):
  if g.guardian_aim_event == "warning" and g.lane == g.guardian_aim.target_lane:
   g.input_action(1 if g.lane < 2 else -1)
  g._process(1.0/60.0)
  if g.eclipse_ring_event == "incoming": break
 for t in range(80): g._process(1.0/60.0)
 if not g.running or g.hearts != 3 or g.eclipse_ring_event != "incoming": quit(1); return
 var ring: Node3D
 for item in g.entities:
  if item.get_meta("eclipse_ring", false): ring = item; break
 if ring == null or ring.position.z >= -1.1 or ring.position.z <= -6.0: quit(1); return
 print("RING APPROACHING: frame=",g.elapsed," z=",ring.position.z," hearts=",g.hearts," | ",g.message.text," | ",g.progress_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
