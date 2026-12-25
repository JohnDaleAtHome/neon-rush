extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(8128)
 g.rng.seed = 104729
 g.mode = "normal"
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(48): g._process(1.0 / 60.0)
 g.distance = 122.0
 g.score = 63.0
 g.collected = 2
 g.update_hud()
 g.hud_pulse_score = 63.0
 g.spawn_collect_spark(g.player.position)
 var spark := g.collect_sparks.back().node as ColorRect
 while spark.position.y > 58.5: g.update_feel(1.0 / 300.0)
 var tag := OS.get_cmdline_user_args()[0]
 assert(spark.visible and g.hud.get_global_rect().has_point(spark.position + spark.size * 0.5))
 assert((spark.get_index() < g.hud.get_index()) == (tag == "after"))
 print("Pick-up spark inside HUD at ",spark.position,"; opacity ",spark.modulate.a,"; spark index ",spark.get_index(),"; HUD index ",g.hud.get_index())
 await RenderingServer.frame_post_draw
 var img := root.get_texture().get_image()
 assert(img.save_png("/downloads/c2014-collect-spark-hud-layer-%s.png" % tag) == OK)
 var crop := img.get_region(Rect2i(16,40,160,45))
 crop.resize(640,180,Image.INTERPOLATE_NEAREST)
 assert(crop.save_png("/downloads/c2014-collect-spark-hud-layer-crop-%s.png" % tag) == OK)
 quit()
