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
 g.hearts = 1
 for t in range(80):
  g._process(1.0/60.0)
  if not g.running: break
 if g.running or g.hearts != 0 or g.last_hit_kind != "ring" or g.action.text != "RETRY MISSION": quit(1); return
 for t in range(150):
  g._process(1.0/60.0)
  await process_frame
 print("MISSION RESULT: frame=",g.elapsed," hearts=",g.hearts," action=",g.action.text," reason=",g.message.text.replace("\n", " | "))
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
