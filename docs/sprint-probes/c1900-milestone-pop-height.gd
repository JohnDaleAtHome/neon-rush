extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.options.sound = false; g.options.motion = false; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
 for i in range(6): await process_frame
 g.set_process(false)
 var args = OS.get_cmdline_user_args()
 for pair in [["LOW", 1.4], ["HIGH", 2.2]]:
  for p in g.score_pops.duplicate():
   if is_instance_valid(p.node): p.node.queue_free()
  g.score_pops.clear()
  var at: Vector3 = g.player.position + Vector3(0, pair[1], 0)
  g.spawn_score_pop(at, "100m", Color("d8ccff"))
  for i in range(6): await process_frame
  var pop = g.score_pops[-1].node
  var pop_screen: Vector2 = g.camera.unproject_position(pop.position)
  var head: Vector2 = g.camera.unproject_position(g.player.position + Vector3(0, 1.0, 0))
  var feet: Vector2 = g.camera.unproject_position(g.player.position)
  print(pair[0], " offset=", pair[1], " pop_screen_y=", snappedf(pop_screen.y, 0.1), " head_y=", snappedf(head.y, 0.1), " feet_y=", snappedf(feet.y, 0.1), " gap_above_head=", snappedf(head.y - pop_screen.y, 0.1))
  if args.size() > 0:
   shot(args[0] if pair[1] == 1.4 else args[1])
 quit()
