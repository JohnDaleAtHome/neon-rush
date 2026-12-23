extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = args[1]
 g.stats[g.mode] = {"best": int(args[2]), "distance": 0, "treats": 0, "seconds": 0, "runs": 1}
 g.start_level()
 g.set_process(false)
 g.score = float(args[4])
 g.distance = g.score
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = "low"
 g.hurt()
 for i in range(30): await process_frame
 print("STATUS ", g.message.text.replace("\n", " | "), " // ", g.action.text)
 assert(not g.running and g.stats[g.mode].best == maxi(int(args[2]), int(g.score)) and g.stats[g.mode].runs == 2)
 assert(args[3] in g.message.text and g.action.visible)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
