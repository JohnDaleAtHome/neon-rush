extends SceneTree
func _init(): call_deferred("run")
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
 for t in ["TREAT GOAL!", "+50", "MAGNET!", "+25 MAGNET"]:
  print("BEFORE ", t, " size=", g.score_pops.size())
  g.spawn_score_pop(g.player.position + Vector3(0, 2.4, 0), t, Color("ffe9a8"))
  print("AFTER  ", t, " size=", g.score_pops.size())
 for i in range(6): await process_frame
 var ys := []
 for p in g.score_pops:
  if is_instance_valid(p.node):
   ys.append([p.node.text, snappedf(g.camera.unproject_position(p.node.position).y, 0.1), snappedf(p.node.position.y, 0.01)])
 print("POPS=", ys)
 print("HEAD_Y=", snappedf(g.camera.unproject_position(g.player.position + Vector3(0, 1.0, 0)).y, 0.1))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
