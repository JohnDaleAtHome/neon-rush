extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "daily"
 g.return_menu()
 var prefix := OS.get_cmdline_user_args()[0]
 print("MENU ", g.message.text.replace("\n", " | "))
 await capture(prefix + "-menu")
 g.on_action()
 assert(g.running and not g.shield)
 print("OPENING ", g.message.text.replace("\n", " | "))
 if prefix == "after": assert("One hit ends the run." in g.message.text and "shield" not in g.message.text.to_lower())
 await capture(prefix + "-run")
 # Cross the standard spawn clock in each mode using the real update loop.
 g.spawn_time = 999.0
 g.shield_time = 0.001
 g._process(0.016)
 assert(not g.entities.any(func(item): return item.get_meta("kind", "") == "shield"))
 var block = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 0.3, 0.65), Color.WHITE)
 block.set_meta("kind", "low")
 block.set_meta("lane", g.lane)
 g.entities.append(block)
 g._process(0.016)
 assert(not g.running)
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g.shield_time = 0.001
 g._process(0.016)
 assert(g.entities.any(func(item): return item.get_meta("kind", "") == "shield"))
 print("Daily: no shield at spawn threshold, first low-block hit ended run. Classic: shield spawned.")
 quit()
func capture(name: String):
 for n in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2106-daily-%s.png" % name) == OK)
