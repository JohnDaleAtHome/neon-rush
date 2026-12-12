extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = false
 g.start_level(); g.stop_audio()
 g.spawn_time = 999
 var base = g.base_fov
 g.speed = 38.0
 for i in range(120): g._process(1.0/60.0)
 print("FAST: base=", base, " fov=", g.camera.fov, " expected~", base*1.055)
 g.options.light = true
 for i in range(120): g._process(1.0/60.0)
 print("LIGHT: fov=", g.camera.fov, " base=", g.base_fov)
 quit(0)
