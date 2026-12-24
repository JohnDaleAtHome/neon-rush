extends SceneTree
func _init(): call_deferred("run")
func add_treat(g):
 var item = g.box(Vector3.ONE, Vector3(0,0.8,-0.1), Color.WHITE)
 item.set_meta("kind", "orb")
 g.entities.append(item)
func frame(g, initial: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 249.9
 g.dist_mark = 2
 g.collected = initial
 g._process(0.025)
 var crossing: String = g.status_label.text
 add_treat(g)
 g._process(0.025)
 return [crossing, g.status_label.text, g.collected]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.reduced_motion = true
 g.options.sound = false
 var one := frame(g,9)
 var two := frame(g,8)
 print("SINGULAR TREAT HUD: one_left=",one," two_then_one=",two)
 var ok: bool = one[0] == "250M DONE - 1 TREAT TO GO" and two[0] == "250M DONE - 2 TREATS TO GO" and two[1] == "250M DONE - 1 TREAT TO GO"
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.start_level()
  g.stop_audio()
  g.spawn_time = 999.0
  g.run_best_at_start = 0
  g.best_tape_dist = 0
  g.distance = 249.9
  g.dist_mark = 2
  g.collected = 9
  g._process(0.025)
  for i in range(7): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
  print("CAPTURED ", g.status_label.text)
 print("VERDICT ", "improved" if ok else "not improved")
 g.queue_free()
 await process_frame
 quit(0 if ok or (args.size() > 1 and args[1] == "before") else 1)
