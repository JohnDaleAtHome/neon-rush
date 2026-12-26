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
 for i in range(190):
  g.lane = g.boss_lane
  g._process(1.0 / 60.0)
  if g.last_open and g.eclipse_ring_event == "incoming" and g.lane == g.boss_lane:
   print("RING FIRE: t=", g.boss_clock, " speed=", g.speed, " shield_open=", g.last_open, " fire=", g.fire_button.modulate, " disabled=", g.fire_button.disabled, " cue=", g.progress_label.text)
   for n in range(10): await process_frame
   await RenderingServer.frame_post_draw
   assert(root.get_texture().get_image().save_png("/downloads/c2061-ring-fire-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
   quit()
   return
 push_error("No live open-shield ring overlap in the fixture.")
 quit(1)
