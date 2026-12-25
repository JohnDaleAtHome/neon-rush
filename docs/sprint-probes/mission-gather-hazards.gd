extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.buttons = false
 g.mode = "mission"
 g.start_level()
 g.set_process(false)
 g.rng.seed = 1949
 var counts := [{"low": 0, "beam": 0}, {"low": 0, "beam": 0}]
 for phase in [0, 1]:
  g.mission_phase = phase
  for i in range(40):
   g.spawn_wave()
   var kind = g.entities[-3].get_meta("kind")
   counts[phase][kind] += 1
 print("MISSION HAZARDS: ", counts)
 assert(counts[0] == {"low": 40, "beam": 0} and counts[1]["beam"] > 0 and counts[1]["low"] > 0)
 g.start_level()
 g.set_process(false)
 g.mission_cores = 5
 g.toggle_pause()
 print("MISSION PAUSE: ", g.message.text.replace("\n", " | "))
 for frame in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/mission-gather-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
