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
 g.shield = true
 for i in range(30): g._process(dt)
 print("HELD: bubble=", g.shield_bubble != null, " visible=", g.shield_bubble.visible)
 g.hurt()
 for i in range(10): g._process(dt) # ~0.18s into the 0.35s pop
 print("POP: t=", g.shield_pop_t, " visible=", g.shield_bubble.visible, " alpha=", g.shield_bubble.material_override.albedo_color.a, " scale=", g.shield_bubble.scale.x)
 await process_frame
 await snap("/tmp/c206_pop.png")
 for i in range(20): g._process(dt)
 print("DONE: t=", g.shield_pop_t, " visible=", g.shield_bubble.visible, " scale=", g.shield_bubble.scale.x)
 quit(0)
