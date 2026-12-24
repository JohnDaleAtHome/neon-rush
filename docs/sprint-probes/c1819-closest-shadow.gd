extends SceneTree
func _init(): call_deferred("run")
func closest(g):
 var v = g.get("closest_shadow_gap")
 return -1.0 if v == null else float(v)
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
 # The Shadow creeps in 1.1 m/s; let it get to 8.4m, then end the run on a hazard.
 g.shadow_gap = 8.4
 g._process(0.01)
 var tracked: float = closest(g)
 g.hearts = 1
 g.score = 410
 g.distance = 132.0
 g.collected = 5
 g.elapsed = 17.0
 g.finish_run("A tall block took your last heart.")
 var card: String = g.message.text
 print("TRACKED=", tracked, " HAS_LINE=", card.contains("Closest Shadow 8.3m") or card.contains("Closest Shadow 8.4m"))
 print("CARD=", card.replace("\n"," | "))
 # A catch already says the Shadow reached you, so it takes no closest line.
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 3.0
 g._process(0.01)
 g.shadow_gap = 2.4
 g._process(0.01)
 var caught: String = g.message.text
 print("CAUGHT_LINE=", caught.contains("Closest Shadow"), " CAUGHT_TITLE=", caught.contains("CAUGHT"))
 print("CAUGHT_CARD=", caught.replace("\n"," | "))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.start_level()
  g.spawn_time = 999.0
  g.shadow_gap = 8.4
  g._process(0.01)
  g.hearts = 1
  g.score = 410; g.distance = 132.0; g.collected = 5; g.elapsed = 17.0
  g.finish_run("A tall block took your last heart.")
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
