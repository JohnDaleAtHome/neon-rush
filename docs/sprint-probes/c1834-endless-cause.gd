extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 for mode in ["normal", "hard", "daily"]:
  g.mode = mode
  g.start_level()
  g.spawn_time = 999.0
  g.score = 240
  g.distance = 80.0
  g.collected = 3
  g.elapsed = 14.0
  g.last_hit_kind = "tall"
  var hazard = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.2), Color.WHITE)
  hazard.set_meta("kind", "tall")
  g.entities.append(hazard)
  g._process(0.05)
  print(mode.to_upper(), " CARD=", g.message.text.replace("\n"," | "))
  print(mode.to_upper(), " HAS_CAUSE=", g.message.text.contains("A tall block ended the run."))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.mode = "normal"
  g.start_level()
  g.spawn_time = 999.0
  g.score = 240
  g.distance = 80.0
  g.collected = 3
  g.elapsed = 14.0
  g.last_hit_kind = "tall"
  var h2 = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.2), Color.WHITE)
  h2.set_meta("kind", "tall")
  g.entities.append(h2)
  g._process(0.05)
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
