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
 g.speed = 38.0
 for i in range(240): g._process(1.0/60.0)
 await process_frame
 var img = root.get_viewport().get_texture().get_image()
 img.save_png("/tmp/c219_fast.png")
 print("CAP-OK fov=", g.camera.fov)
 quit(0)
