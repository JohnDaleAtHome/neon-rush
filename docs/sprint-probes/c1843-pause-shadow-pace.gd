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
 # Warning band, outside TOO CLOSE: the card named the gap but not the rate.
 g.shadow_gap = 9.0
 g._process(0.01)
 g.score = 480; g.distance = 148.0; g.collected = 6; g.elapsed = 23.0
 g.toggle_pause()
 var card: String = g.message.text
 print("CARD=", card.replace("\n"," | "))
 print("HAS_PACE=", card.contains("Shadow closes 1.1m a second. A treat buys 1.4m."))
 print("HAS_ESCAPE=", card.contains("clear TOO CLOSE"))
 g.toggle_pause()
 # Inside TOO CLOSE the old advice still wins - no duplicate rate line.
 g.shadow_gap = 5.0
 g._process(0.01)
 g.toggle_pause()
 print("CLOSE_CARD=", g.message.text.replace("\n"," | "))
 print("CLOSE_QUIET=", not g.message.text.contains("1.1m a second"))
 g.toggle_pause()
 # Past the band the card stays quiet.
 g.shadow_gap = 15.0
 g._process(0.01)
 g.toggle_pause()
 print("SAFE_QUIET=", not g.message.text.contains("1.1m a second"))
 g.toggle_pause()
 # Shadow Comet runs the same Shadow.
 g.mode = "story"; g.level = 4; g.start_level(); g.spawn_time = 999.0
 g.shadow_gap = 10.0
 g._process(0.01)
 g.toggle_pause()
 print("STORY_HAS_PACE=", g.message.text.contains("1.1m a second"))
 g.toggle_pause()
 # Endless has no Shadow at all.
 g.mode = "normal"; g.start_level(); g.spawn_time = 999.0
 g._process(0.01)
 g.toggle_pause()
 print("ENDLESS_QUIET=", not g.message.text.contains("1.1m a second"))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.toggle_pause()
  g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
  g.shadow_gap = 9.0
  g._process(0.01)
  g.score = 480; g.distance = 148.0; g.collected = 6; g.elapsed = 23.0
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
