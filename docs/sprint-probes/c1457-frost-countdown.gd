extends SceneTree
func _init(): call_deferred("run")
func still(path: String) -> void:
 for i in range(3): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run():
 var tag = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.options.sound = false
 g.options.buttons = true
 g.start_level()
 g.spawn_time = 999.0
 for i in range(48): g._process(1.0/60.0)
 g.mission_cores = 5
 var sixth = g.box(Vector3.ONE, Vector3(0,1,0), Color.WHITE)
 sixth.set_meta("kind", "orb")
 g.entities.append(sixth)
 g._process(1.0/60.0)
 assert(g.mission_cores == 6 and g.mission_phase == 0)
 g._process(1.0/60.0)
 assert(g.mission_time == 0.0 and g.mission_phase == 1)
 assert(g.status_label.text == "SIX MOCHI FOUND · CROSSING OPEN")
 assert(g.progress_label.text == "FROST CROSSING · GUARDIAN IN 18s")
 await still("/downloads/c1457-frost-" + tag + "-open.png")
 var halfway_text := ""
 var late_text := ""
 var frames := 0
 while g.mission_phase == 1 and frames < 1082:
  g._process(1.0/60.0)
  frames += 1
  if g.status_label.text == "HALFWAY TO THE GUARDIAN" and halfway_text.is_empty():
   halfway_text = "%s at %.3fs" % [g.status_label.text,g.mission_time]
   assert(absf(g.mission_time - 9) < 0.02)
  if g.progress_label.text == "GUARDIAN WAKES IN 3s" and late_text.is_empty():
   late_text = "%s at %.3fs" % [g.progress_label.text,g.mission_time]
 assert(frames >= 1080 and frames <= 1081 and g.mission_phase == 2 and g.boss != null and g.hearts == 3)
 assert(g.status_label.text == "THE GUARDIAN WAKES" and not halfway_text.is_empty() and not late_text.is_empty())
 print("FROST ",tag," open=18s; ",halfway_text,"; ",late_text,"; ",g.status_label.text," at ",g.mission_time," gameplay frames=",frames," hearts=",g.hearts)
 await still("/downloads/c1457-frost-" + tag + "-wake.png")
 quit()
