extends SceneTree
# C2248 probe: the star landing ring in light mode, where it used to be hidden.
# Prints whether the ring draws and its colour, and saves the frame so the
# contrast against the pale track can be inspected.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2248"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.options.light = true
 g.apply_options()
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 g.lane = 1
 var stars: Array = []
 for lane in [1, 0]:
  var star = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[lane], 5.0, -11.0), Color("ffb347"))
  g.falling_star.build(star)
  star.set_meta("kind","star"); star.set_meta("lane",lane)
  g.entities.append(star)
  stars.append(star)
 for i in range(6): g._process(1.0/60.0)
 await process_frame
 for star in stars:
  var mk = star.get_meta("marker") if star.has_meta("marker") else null
  if mk == null: print("LIGHT lane=%s no_marker" % str(star.get_meta("lane")))
  else: print("LIGHT lane=%s visible=%s colour=%s scale=%s" % [str(star.get_meta("lane")), str(mk.visible), str(mk.material_override.albedo_color), str(mk.scale)])
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
