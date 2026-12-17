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
 g.input_action(-1)
 for t in range(39): g._process(1.0/60.0)
 if g.guardian_aim.target_lane != 0: quit(1); return
 if OS.get_cmdline_user_args()[1] == "844x390":
  g.input_action(1)
  for t in range(106): g._process(1.0/60.0)
  assert(g.last_open and g.approaching_guardian_bolt_lane() == 0 and g.lane == 1)
 else:
  assert(g.guardian_aim_event == "warning" and g.lane == 0)
 g.toggle_pause()
 print("PAUSE ", g.message.text.replace("\n", " | "))
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
