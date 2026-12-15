extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.boss_clock = 2.5
 g._process(0.01)
 for shot in range(2):
  g.lane = g.boss_lane
  g.player.position.x = g.LANES[g.lane]
  g.fire_time = 0
  g.input_action(3)
  for tick in range(18): g._process(1.0/60.0)
 for tick in range(300):
  g._process(1.0/60.0)
  if g.guardian_aim_event == "warning" and g.lane == g.guardian_aim.target_lane:
   g.input_action(-1 if g.lane == 2 else 1)
  if g.last_open and g.boss_hits == 0: break
 if not g.running or not g.last_open or g.boss_hits != 0 or g.boss_hp != 1 or g.hearts != 3 or g.guardian_feedback_time > 0.0: quit(1); return
 print("FINAL HIT WINDOW: frame=",g.elapsed," hp=",g.boss_hp," hits=",g.boss_hits," hearts=",g.hearts," | ",g.progress_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
