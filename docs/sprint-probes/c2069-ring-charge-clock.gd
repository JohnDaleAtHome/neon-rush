extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 g.boss_clock = 9.6
 for i in range(120):
  g._process(1.0 / 60.0)
  if g.eclipse_ring_event == "telegraph" and g.eclipse_rings.telegraph_age >= 0.33:
   print("CHARGE t=", g.eclipse_rings.telegraph_age, " status=", g.status_label.text, " action=", g.progress_label.text)
   for n in range(10): await process_frame
   await RenderingServer.frame_post_draw
   assert(root.get_texture().get_image().save_png("/downloads/c2069-ring-charge-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
   quit()
   return
 push_error("Expected an active ring charge")
 quit(1)
