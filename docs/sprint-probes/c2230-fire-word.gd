extends SceneTree
# C2230 probe: the guardian's fire instruction with touch buttons on (phone)
# and off (keyboard), on the same staged opening.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(20): g._process(1.0/60.0)
 for buttons in [true, false]:
  g.options.buttons = buttons
  g.last_open = true
  g.boss_hits = 0
  g.boss_hp = 3
  g.boss_clock = 5.0
  g.boss_lane = 0
  g.lane = 2
  print("FIRE buttons=%s ready=%s lineup=%s" % [str(buttons), g.guardian_ready_cue("SHIELD OPEN"), g.guardian_lineup_fire_cue("SHIELD OPEN")])
  if args.size() > 0:
   for i in range(4): await process_frame
   root.get_viewport().get_texture().get_image().save_png("%s-buttons-%s.png" % [args[0], str(buttons)])
 g.options.buttons = true
 g.lane = g.boss_lane
 if is_instance_valid(g.boss): g.player.position.x = g.boss.position.x
 g.update_hud()
 print("FIRE lined-up buttons=true status=%s" % g.progress_label.text)
 quit(0)
