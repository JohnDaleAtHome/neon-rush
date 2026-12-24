extends SceneTree
func _init(): call_deferred("run")
func treat(g):
 var orb = g.box(Vector3.ONE, Vector3(0,1,0), Color.WHITE)
 orb.set_meta("kind","orb")
 g.entities.append(orb)
 g._process(0.01)
func near(g, x):
 var h = g.box(Vector3.ONE, Vector3(x,0,0), Color.WHITE)
 h.set_meta("kind","tall")
 g.entities.append(h)
 g._process(0.08)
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
 # Everything the card can now carry at once: a near-miss streak, a breathing
 # room escape, a close Shadow and a gold leg still short.
 near(g, 1.4); near(g, 1.4)
 g.shadow_gap = 5.0
 g._process(0.01)
 treat(g)
 g.shadow_gap = 5.2
 g._process(0.01)
 g.hearts = 1
 g.score = 480
 g.distance = 240.0
 g.collected = 4
 g.elapsed = 31.0
 g.finish_run("A tall block took your last heart.")
 print("CARD=", g.message.text.replace("\n"," | "))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
