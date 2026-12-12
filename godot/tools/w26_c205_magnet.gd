extends SceneTree
func _init(): call_deferred("run")
func snap(out):
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SNAP ", out)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = false
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 var dt = 1.0/60.0
 g.magnet_time = 5.0
 for i in range(30): g._process(dt)
 print("ACTIVE: ring=", g.magnet_ring != null, " visible=", g.magnet_ring.visible)
 g.magnet_time = 0.01
 g._process(dt) # expiry frame -> fade starts
 for i in range(9): g._process(dt) # ~0.16s into fade
 print("FADE: t=", g.magnet_fade_t, " visible=", g.magnet_ring.visible, " alpha=", g.magnet_ring.material_override.albedo_color.a, " scale=", g.magnet_ring.scale.x)
 await process_frame
 await snap("/tmp/c205_fade.png")
 for i in range(30): g._process(dt) # fade over
 print("DONE: t=", g.magnet_fade_t, " visible=", g.magnet_ring.visible, " alpha=", g.magnet_ring.material_override.albedo_color.a)
 quit(0)
