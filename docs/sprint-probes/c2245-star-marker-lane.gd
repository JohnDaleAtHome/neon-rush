extends SceneTree
# C2245 probe: the ring under a falling star, for a star in the runner's lane
# and one in a neighbouring lane. Prints each ring's colour and alpha and saves
# the frame, so the difference is measured, not just eyeballed.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2245"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 g.lane = 1
 var stars: Array = []
 for lane in [1, 0]:
  var star = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[lane], 6.0, -12.0), Color("ffb347"))
  g.falling_star.build(star)
  star.set_meta("kind","star"); star.set_meta("lane",lane)
  g.entities.append(star)
  stars.append(star)
 for i in range(6): g._process(1.0/60.0)
 await process_frame
 for star in stars:
  var mk = star.get_meta("marker") if star.has_meta("marker") else null
  if mk == null: print("MARK lane=%s no_marker" % str(star.get_meta("lane")))
  else: print("MARK lane=%s x=%.2f colour=%s scale=%s" % [str(star.get_meta("lane")), star.position.x, str(mk.material_override.albedo_color), str(mk.scale)])
 print("PLAYER x=%.2f" % g.player.position.x)
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
