extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var chase := args[1] == "restart"
 var pts := 3567.0
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 5
 g.stats[g.mode] = {"best": 3300, "distance": 300, "treats": 20, "seconds": 18, "runs": 3}
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.finale = true
 g.boss_hp = 0
 g.finale_stars = 3
 g.elapsed = 17.0
 g.distance = 120.0
 g.collected = 6
 g.pieces = g.PIECES.slice(0, 5)
 g.score = pts if chase else 3299.0
 g.update_hud()
 g.toggle_pause()
 for i in range(8): await process_frame
 assert(("267 pts over best." in g.message.text) == (chase and args[2] == "after"), g.message.text)
 assert(g.stats[g.mode].best == 3300 and g.running and g.paused)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED pause only; saved best unchanged")
 quit()
