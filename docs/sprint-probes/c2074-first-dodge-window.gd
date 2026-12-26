extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 var hazard = g.box(Vector3.ONE, Vector3(1.4,0,0), Color.WHITE)
 hazard.set_meta("kind", "tall")
 g.entities.append(hazard)
 g._process(0.01)
 g._process(0.08)
 assert(g.near_miss_streak == 1 and g.risk_bonus == 15)
 g._process(0.26)
 g.toggle_pause()
 print("DODGE WINDOW: ", g.message.text.replace("\n", " | "))
 g.set_process(true)
 for i in range(30): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2074-dodge-window-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
