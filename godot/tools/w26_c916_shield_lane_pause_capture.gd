extends SceneTree
# Render the first real shield opening, both aligned and off lane.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 var portrait := OS.get_cmdline_user_args()[1] == "390x844"
 if portrait:
  g.mode = "story"
  g.level = 5
  g.pieces = g.PIECES.duplicate()
  g.start_level()
  g.spawn_time = 99.0
  for i in range(185): g._process(1.0 / 60.0)
  assert(g.lane == 1 and not g.guardian_bolt_approaching())
 else:
  g.mode = "mission"
  g.start_level()
  g.spawn_time = 99.0
  g.mission_cores = 6
  g._process(1.0 / 60.0)
  for i in range(1081): g._process(1.0 / 60.0)
  assert(g.mission_phase == 2)
  g.input_action(-1)
  g.spawn_time = 99.0
  for i in range(185): g._process(1.0 / 60.0)
  assert(g.lane == 0)
 g.stop_audio()
 assert(g.last_open and g.boss_hits == 0 and g.boss_lane == 0 and g.eclipse_ring_event == "none")
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
