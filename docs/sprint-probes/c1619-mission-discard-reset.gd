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
 g.options.buttons = false
 g.mode = "mission"
 g.start_level()
 g.mission_phase = 1
 g.mission_cores = 6
 g.mission_time = 11.0
 g.update_hud()
 g.toggle_pause()
 var args := OS.get_cmdline_user_args()
 g.request_discard(args[1])
 for i in range(8): await process_frame
 assert(g.running and g.paused and g.mission_phase == 1 and g.mission_cores == 6 and g.action.text == "KEEP RUN")
 assert(args[2] in g.message.text)
 print("MISSION DISCARD ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
