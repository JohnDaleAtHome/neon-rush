extends SceneTree
# Compare compact large-text and landscape Mission Guardian opening instructions.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.large = OS.get_cmdline_user_args()[1] == "320x568"
 g.mode = "mission"
 g.start_level()
 g.mission_cores = 6
 g.spawn_time = 999.0
 g._process(1.0 / 60.0)
 g.mission_time = 18.0
 g._process(1.0 / 60.0)
 var aligned: bool = OS.get_cmdline_user_args()[1] == "844x390"
 for i in range(178):
  if aligned and i == 134: g.input_action(-1)
  g._process(1.0 / 60.0)
 assert(g.mission_phase == 2 and g.last_open and g.boss_lane == 0 and (g.lane == g.boss_lane) == aligned)
 for i in range(3): await process_frame
 print("FIRING ", g.lane, " / ", g.boss_lane, " | ", g.message.text.replace("\n", " | "), " | ", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
