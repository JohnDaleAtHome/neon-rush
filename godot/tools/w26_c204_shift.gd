extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "mission"; g.options.sound = false
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 var dt = 1.0/60.0
 for i in range(30): g._process(dt)
 g.mission_cores = 6
 g._process(dt)
 for i in range(6): g._process(dt)
 await process_frame
 print("PHASE=", g.mission_phase, " FLASH_T=", g.get("phase_flash_t"))
 var img = root.get_viewport().get_texture().get_image()
 img.save_png("/tmp/c204_after.png")
 print("CAPTURE-OK")
 quit(0)
