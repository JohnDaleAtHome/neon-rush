extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "daily"
 g.start_level()
 g.spawn_time = 999.0
 # The first frame over the goal can finish at an integer beyond it.
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.12)
 var saved: int = g.stats.daily.distance
 assert(not g.running and saved > g.DAILY_GOAL)
 g.start_level()
 g.spawn_time = 999.0
 g.distance = 292.0
 g._process(0.016)
 var target: Node3D = g.goal_tape
 var record: Node3D = g.best_tape
 var tag := OS.get_cmdline_user_args()[0]
 print("TAPES: recorded best ", saved, "; clear at ", g.DAILY_GOAL, "; mint z=", target.position.z if is_instance_valid(target) else "none", "; gold z=", record.position.z if is_instance_valid(record) else "none")
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2099-daily-tape-overlap-live-%s.png" % tag) == OK)
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 print("PAUSE: ", g.message.text.replace("\n", " | "))
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2099-daily-tape-overlap-pause-%s.png" % tag) == OK)
 g.toggle_pause()
 g.distance = g.DAILY_GOAL - 0.05
 g._process(0.016)
 assert(not g.running and g.stats.daily.distance == saved and g.stats.daily_streak == 1)
 quit()
