extends SceneTree
# Render the status strip after the fifth Mission mochi.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 g.running = true
 g.mission_cores = 4
 var orb = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 g._process(0.01)
 g.update_hud()
 g.set_process(false)
 await process_frame
 await process_frame
 print("MOCHI cores=", g.mission_cores, " status=", g.status_label.text, " progress=", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
