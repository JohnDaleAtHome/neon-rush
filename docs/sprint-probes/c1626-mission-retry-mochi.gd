extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.mode = "mission"
 g.start_level()
 g.mission_phase = 0
 g.mission_cores = 5
 g.mission_time = 11.0
 g.score = 810
 g.elapsed = 44.0
 g.distance = 178.0
 g.collected = 5
 g.hearts = 1
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 var args := OS.get_cmdline_user_args()
 for i in range(8): await process_frame
 assert(not g.running and g.mission_phase == 0 and g.mission_cores == 5 and g.action.text == "RETRY MISSION")
 assert(args[2] in g.message.text)
 print("STATUS ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
