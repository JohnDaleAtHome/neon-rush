extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.options.sound = false; g.options.motion = false; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"; g.start_level()
 for i in range(150): await process_frame
 var pop = null
 for p in g.score_pops:
  if is_instance_valid(p.node) and p.node.text.begins_with("100m"): pop = p.node
 if pop != null:
  var py: float = g.camera.unproject_position(pop.position).y
  var head: float = g.camera.unproject_position(g.player.position + Vector3(0, 1.0, 0)).y
  print("MILESTONE_POP y=", snappedf(py, 0.1), " head=", snappedf(head, 0.1), " above_head=", snappedf(head - py, 0.1))
 else:
  print("NO_POP_IN_FLIGHT")
 print("RUNNING=", g.running, " elapsed=", g.elapsed, " status=", g.status_label.text)
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
