extends SceneTree
# The treat that completes a chain and fires the magnet, in callout order.
# user args: <png>
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.mode = "chase"
 g.start_level()
 g.stop_audio()
 g.rng.seed = 104729
 for i in range(360): g._process(1.0 / 60.0)
 for pop in g.score_pops: pop.node.queue_free()
 g.score_pops.clear()
 var at: Vector3 = g.player.position
 g.spawn_score_pop(at + Vector3(0, 0.7, 0), "+50", Color("ffe9a8"))
 g.spawn_score_pop(at + Vector3(0, 1.8, 0), "+25 CHAIN", Color("ffe9a8"))
 g.spawn_score_pop(at + Vector3(0, 2.0, 0), "MAGNET!", Color("9fe8ff"))
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("POPS %d" % g.score_pops.size())
 quit(0)
