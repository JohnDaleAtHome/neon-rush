extends SceneTree
# Render an actual paused ring telegraph in Story and incoming ring in Mission.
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
 g.mode = "story" if OS.get_cmdline_user_args()[1] == "390x844" else "mission"
 if g.mode == "story":
  g.level = 5
  g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.stop_audio()
 if g.mode == "mission":
  g.mission_cores = 6
  g._process(0.016)
  g._process(18.1)
  assert(g.mission_phase == 2)
 g.boss_clock = 9.62
 g._process(0.02)
 for i in range(6): g._process(1.0 / 60.0)
 assert(g.eclipse_ring_event == "telegraph")
 if g.mode == "mission":
  for i in range(76): g._process(1.0 / 60.0)
  assert(g.eclipse_ring_event == "incoming")
 g.running = true
 g.distance = 173.0
 g.hearts = 1
 g.score = 1284
 g.collected = 7
 g.elapsed = 16.0
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
