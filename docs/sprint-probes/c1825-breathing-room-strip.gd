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
 g.shadow_gap = 5.0
 g._process(0.01)
 treat(g)
 g.update_hud()
 print("GAP=", g.shadow_gap, " STRIP=", g.status_label.text)
 print("HAS_ROOM=", g.status_label.text.contains("6.4m") or g.status_label.text.contains("6.3m"))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(3): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
