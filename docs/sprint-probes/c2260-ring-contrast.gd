extends SceneTree
# C2260 probe: how strongly the catchable star's ring reads against the track.
# Two identical frames, differing only in which lane the player stands in, so
# the pixel difference between them is exactly the "this one is yours" cue.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0]
 var mine_lane: int = int(args[1])
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 g.lane = mine_lane
 g.player.position.x = g.LANES[mine_lane]
 var stars: Array = []
 for lane in [1, 2]:
  var star = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[lane], 5.0, -11.0), Color("ffb347"))
  g.falling_star.build(star)
  star.set_meta("kind","star"); star.set_meta("lane",lane)
  g.entities.append(star)
  stars.append(star)
 for i in range(6): g._process(1.0/60.0)
 await process_frame
 var cam: Camera3D = g.camera
 for star in stars:
  var mk = star.get_meta("marker") if star.has_meta("marker") else null
  if mk == null:
   print("RING lane=%s no_marker" % str(star.get_meta("lane")))
  else:
   var p: Vector2 = cam.unproject_position(mk.global_position)
   print("RING lane=%s mine=%s colour=%s scale=%s screen=%.1f,%.1f" % [str(star.get_meta("lane")), str(absf(star.position.x - g.player.position.x) < 1.3), str(mk.material_override.albedo_color), str(mk.scale), p.x, p.y])
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
