extends SceneTree
# C2015: a pickup spark in flight when the run stops froze on the screen the
# player is now reading - over the dimmed world at the pause card's top edge,
# and on the results card's text. Pausing and ending a run now clear it, like
# the hit flashes and the ambient streak.
# Usage: -- pause-before | pause-after | finish-before | finish-after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.stars = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(40): g._process(1.0 / 60.0)
 g.distance = 122.0
 g.score = 63.0
 g.collected = 2
 g.update_hud()
 g.spawn_collect_spark(g.player.position)
 for i in range(5): g._process(1.0 / 60.0)
 var spark := g.collect_sparks.back().node as ColorRect
 var mid := spark.position
 if tag.begins_with("pause"):
  g.toggle_pause()
  for i in range(30): g._process(1.0 / 60.0)
 else:
  g.finish_run("crash")
  for i in range(8): g._process(1.0 / 60.0)
 var live := 0
 var pos := Vector2.ZERO
 var alpha := 0.0
 for s in g.collect_sparks:
  if is_instance_valid(s.node) and s.node.visible:
   live += 1; pos = s.node.position; alpha = s.node.modulate.a
 var idx := -1
 if is_instance_valid(spark): idx = spark.get_index()
 print(tag, ": visible sparks ", live, " at ", pos, " alpha ", "%.2f" % alpha, " | in flight at ", mid, " | dimmer ", g.dimmer.get_index(), " spark ", idx, " hud ", g.hud.get_index())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2015-%s.png" % tag) == OK)
 quit()
