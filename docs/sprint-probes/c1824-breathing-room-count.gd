extends SceneTree
func _init(): call_deferred("run")
func treat(g):
 var orb = g.box(Vector3.ONE, Vector3(0,1,0), Color.WHITE)
 orb.set_meta("kind","orb")
 g.entities.append(orb)
 g._process(0.01)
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
 # Two escapes from the TOO CLOSE band, one treat each.
 g.shadow_gap = 5.0
 g._process(0.01)
 treat(g)
 g.shadow_gap = 5.5
 g._process(0.01)
 treat(g)
 print("RELAPSES=", g.get("shadow_reliefs"), " GAP=", g.shadow_gap)
 g.hearts = 1
 g.score = 520
 g.distance = 160.0
 g.collected = 8
 g.elapsed = 26.0
 g.finish_run("A tall block took your last heart.")
 var card: String = g.message.text
 print("CARD=", card.replace("\n"," | "))
 print("HAS_RELIEF=", card.contains("Breathing room earned 2 times"))
 # A run with no escape keeps the old card.
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 9.0
 g._process(0.01)
 g.score = 90; g.distance = 30.0; g.collected = 2; g.elapsed = 8.0
 g.finish_run("Run ended.")
 print("QUIET=", not g.message.text.contains("Breathing room"))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.start_level()
  g.spawn_time = 999.0
  g.shadow_gap = 5.0
  g._process(0.01)
  treat(g)
  g.shadow_gap = 5.5
  g._process(0.01)
  treat(g)
  g.hearts = 1
  g.score = 520; g.distance = 160.0; g.collected = 8; g.elapsed = 26.0
  g.finish_run("A tall block took your last heart.")
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
