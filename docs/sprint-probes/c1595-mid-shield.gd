extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var case_index := int(OS.get_cmdline_user_args()[2])
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.mode = "story"
 g.level = 2 + case_index / 2
 g.pieces = g.PIECES.slice(0, g.level)
 g.start_level()
 g.distance = 82.0
 g.elapsed = 10.0
 g.guard = 0.0
 g.shield = true
 g.hearts = 3
 g.spawn_time = 999.0
 g.rng.seed = 40291
 var kind := "low" if case_index % 2 == 0 else "beam"
 var block = null
 for i in range(30):
  g.spawn_wave()
  for item in g.entities:
   if item.get_meta("kind", "") == kind: block = item; break
  if block != null: break
 assert(block != null)
 g.lane = int(block.get_meta("lane"))
 g.player.position.x = g.LANES[g.lane]
 block.position.z = -0.05
 g._process(1.0 / 60.0)
 for i in range(8): await process_frame
 assert(g.last_hit_kind == kind and g.running and g.hearts == 3 and not g.shield)
 var labels := ["ICE PATCH", "BRANCH", "WHIRLPOOL", "LIGHTNING GATE"]
 assert(g.status_label.text == labels[case_index] + " BLOCKED · SHIELD USED")
 print("HELP ", g.status_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
