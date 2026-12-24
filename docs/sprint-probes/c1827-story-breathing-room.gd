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
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 g.shadow_gap = 5.0
 g._process(0.01)
 treat(g)
 print("RELIEFS=", g.get("shadow_reliefs"), " GAP=", g.shadow_gap)
 g.shadow_gap = 2.4
 g._process(0.01)
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_RELIEF=", g.message.text.contains("Breathing room earned 1 time"))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
