extends SceneTree
# C2016: clearing a Story level puts up the clear card and hides the live HUD.
# A pickup spark still in the air kept flying to the hidden chip, over the
# dimmed world beside the card. The card clears it like pause and run end do.
# Usage: -- before | after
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
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.spawn_time = 9999.0
 for i in range(30): g._process(1.0 / 60.0)
 g.distance = 122.0
 g.score = 63.0
 g.collected = 2
 g.spawn_collect_spark(g.player.position)
 for i in range(4): g._process(1.0 / 60.0)
 var spark := g.collect_sparks.back().node as ColorRect
 var mid := spark.position
 # Fill the vial now, so the clear card goes up with the spark still in flight.
 g.dew = 6
 g._process(1.0 / 60.0)
 print(tag, ": pending ", g.pending_advance, " hud visible ", g.hud.visible, " card action ", g.action.text)
 for i in range(6): g._process(1.0 / 60.0)
 var live := 0
 var pos := Vector2.ZERO
 var alpha := 0.0
 for s in g.collect_sparks:
  if is_instance_valid(s.node) and s.node.visible:
   live += 1; pos = s.node.position; alpha = s.node.modulate.a
 print(tag, ": visible sparks ", live, " at ", pos, " alpha ", "%.2f" % alpha, " | in flight at ", mid)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2016-clear-card-%s.png" % tag) == OK)
 quit()
