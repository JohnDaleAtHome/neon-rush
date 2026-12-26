extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 var args := OS.get_cmdline_user_args()
 var use_mission := args[1] == "mission"
 g.options.buttons = not use_mission
 g.mode = "mission" if use_mission else "story"
 g.level = 0 if use_mission else 5
 g.pieces = [] if use_mission else g.PIECES.duplicate()
 g.start_level()
 g.set_process(false)
 if use_mission:
  g.mission_cores = 6
  g._process(0.016)
  g.mission_time = g.FROST_CROSSING_SECONDS - 0.01
  g._process(0.016)
  assert(g.mission_phase == 2)
 g.spawn_time = 999.0
 g.boss_clock = 9.6
 for i in range(120):
  g._process(1.0 / 60.0)
  if g.eclipse_ring_event == "telegraph" and g.eclipse_rings.telegraph_age >= 0.33:
   var charge_age: float = g.eclipse_rings.telegraph_age
   var live_status: String = g.status_label.text
   g.toggle_pause()
   g.panel.modulate.a = 1.0
   g._process(0.4)
   assert(g.paused and g.eclipse_rings.telegraph_age == charge_age)
   print("CHARGE t=", charge_age, " LIVE=", live_status, " PAUSE=",g.message.text.replace("\n", " | "))
   for n in range(10): await process_frame
   await RenderingServer.frame_post_draw
   assert(root.get_texture().get_image().save_png("/downloads/c2100-ring-pause-charge-%s.png" % "-".join(args)) == OK)
   quit()
   return
 push_error("Expected an active ring charge")
 quit(1)
