extends SceneTree
func _init(): call_deferred("run")
func near(g, x):
 var h = g.box(Vector3.ONE, Vector3(x,0,0), Color.WHITE)
 h.set_meta("kind","tall")
 g.entities.append(h)
 g._process(0.08)
func pops(g):
 var out := PackedStringArray()
 for pop in g.score_pops:
  if is_instance_valid(pop.node): out.append(pop.node.text)
 return out
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 # Full motion: the score pop only spawns when effects are allowed.
 g.options.light = false
 g.options.motion_system = true
 g.options.motion = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 near(g, 1.4)
 var first: String = " ".join(pops(g))
 near(g, 1.4)
 var second: String = " ".join(pops(g))
 print("FEEL=", g.feel_allowed(), " FIRST_POPS=", first, " SECOND_POPS=", second)
 print("HAS_X2=", second.contains("+15 x2"), " STRIP=", g.pickup_feedback)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(2): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
