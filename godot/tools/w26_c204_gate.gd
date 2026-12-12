extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "mission"; g.options.sound = false; g.options.light = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 for i in range(30): g._process(1.0/60.0)
 g.mission_cores = 6
 for i in range(10): g._process(1.0/60.0)
 print("LIGHT: phase=", g.mission_phase, " flash_t=", g.phase_flash_t, " flash_node=", g.phase_flash)
 quit(0)
