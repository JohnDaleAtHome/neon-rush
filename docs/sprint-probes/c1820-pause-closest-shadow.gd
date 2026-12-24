extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 # The Shadow gets to 8.4m, then treats push it back out to 12.6m; a pause there
 # shows a comfortable current gap and, now, the run's closest one beside it.
 g.shadow_gap = 8.4
 g._process(0.01)
 g.shadow_gap = 12.6
 g._process(0.01)
 g.score = 320
 g.distance = 96.0
 g.collected = 4
 g.elapsed = 21.0
 g.toggle_pause()
 var card: String = g.message.text
 print("CARD=", card.replace("\n"," | "))
 print("HAS_CLOSEST=", card.contains("Closest Shadow 8.4m"), " HAS_CURRENT=", card.contains("Shadow 12.6m"))
 # A run that never let the Shadow inside 14m keeps the card as it was.
 g.toggle_pause()
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 17.0
 g._process(0.01)
 g.score = 60; g.distance = 24.0; g.collected = 1; g.elapsed = 5.0
 g.toggle_pause()
 print("FAR_QUIET=", not g.message.text.contains("Closest Shadow"), " FAR_CARD=", g.message.text.replace("\n"," | "))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.toggle_pause()
  g.start_level()
  g.spawn_time = 999.0
  g.shadow_gap = 8.4
  g._process(0.01)
  g.shadow_gap = 12.6
  g._process(0.01)
  g.score = 320; g.distance = 96.0; g.collected = 4; g.elapsed = 21.0
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
