extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "mission"
 g.options.sound = false
 g.options.buttons = true
 g.options.reduced_motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(0.016)
 for t in range(125): g._process(1.0/60.0)
 g.mission_time = 18.0
 g._process(0.016)
 for t in range(585): g._process(1.0/60.0)
 if g.mission_phase != 2 or g.eclipse_ring_event != "telegraph" or g.last_open: quit(1); return
 var ring = null
 for t in range(115):
  g._process(1.0/60.0)
  for item in g.entities:
   if item.get_meta("eclipse_ring", false): ring = item
  if ring != null and ring.position.z >= -4.5: break
 if ring == null: quit(1); return
 g.input_action(0)
 for t in range(40):
  g._process(1.0/60.0)
  if not is_instance_valid(ring): quit(1); return
  if ring.get_meta("ring_judged", false): break
 if g.jump_bonus != 20 or g.hearts != 3: quit(1); return
 var cue: Label3D = ring.get_meta("action_cue")
 print("RING CLEAR: cue=",cue.visible," z=",ring.position.z," hearts=",g.hearts," bonus=",g.jump_bonus," feedback=",g.status_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
