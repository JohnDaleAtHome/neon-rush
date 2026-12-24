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
 # Inside the TOO CLOSE band: the card tells the player to grab treats but not
 # how many it takes to get out.
 g.shadow_gap = 3.0
 g._process(0.01)
 g.score = 480
 g.distance = 148.0
 g.collected = 6
 g.elapsed = 23.0
 g.toggle_pause()
 var card: String = g.message.text
 print("CARD=", card.replace("\n"," | "))
 print("HAS_ESCAPE=", card.contains("3 more treats to clear TOO CLOSE."))
 g.toggle_pause()
 # One treat away from the edge.
 g.shadow_gap = 5.4
 g._process(0.01)
 g.toggle_pause()
 print("NEAR_CARD=", g.message.text.replace("\n"," | "))
 print("HAS_ONE=", g.message.text.contains("1 more treat to clear TOO CLOSE."))
 g.toggle_pause()
 # Outside the band the line stays away.
 g.shadow_gap = 9.2
 g._process(0.01)
 g.toggle_pause()
 print("SAFE_QUIET=", not g.message.text.contains("clear TOO CLOSE"))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.toggle_pause()
  g.start_level()
  g.spawn_time = 999.0
  g.shadow_gap = 3.0
  g._process(0.01)
  g.score = 480; g.distance = 148.0; g.collected = 6; g.elapsed = 23.0
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
