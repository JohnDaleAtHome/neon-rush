extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.options.sound = false; g.options.motion = false; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 g.stats["mission"] = {"best": 900, "distance": 0, "treats": 0, "seconds": 0, "runs": 3, "completions": 0}
 g.mode = "mission"; g.start_level()
 g.mission_cores = 6; g.mission_phase = 1; g.mission_time = 0.0
 g.hearts = 3; g.score = 640
 for i in range(40): await process_frame
 g.set_process(false)
 var args = OS.get_cmdline_user_args()
 for pair in [["LOW", 1.0], ["HIGH", 1.8]]:
  for p in g.score_pops.duplicate():
   if is_instance_valid(p.node): p.node.queue_free()
  g.score_pops.clear()
  g.spawn_score_pop(g.player.position + Vector3(0, pair[1], 0), "+25 CHAIN", Color("ffe9a8"))
  for i in range(6): await process_frame
  var pop = g.score_pops[-1].node
  var py: float = g.camera.unproject_position(pop.position).y
  var head: float = g.camera.unproject_position(g.player.position + Vector3(0, 1.0, 0)).y
  print(pair[0], " offset=", pair[1], " pop_y=", snappedf(py, 0.1), " head_y=", snappedf(head, 0.1), " gap=", snappedf(head - py, 0.1))
  if args.size() > 1:
   assert(root.get_viewport().get_texture().get_image().save_png(args[0] if pair[1] == 1.0 else args[1]) == OK)
 quit()
