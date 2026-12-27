extends SceneTree
# C2244 probe: where a star's ground marker sits on screen as the star comes in.
# Prints the projected position of the marker point in each lane at several
# depths, so the miss cue can be placed where a phone actually shows it.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(10): await process_frame
 var vp: Vector2 = root.get_visible_rect().size
 print("VP %s lanes=%s" % [str(vp), str(g.LANES)])
 for lane in [0, 1, 2]:
  var x: float = g.LANES[lane]
  for z in [-8.0, -6.0, -4.0, -3.0, -2.6, -2.0, -1.4, 0.0]:
   var sp: Vector2 = g.camera.unproject_position(Vector3(x, 0.12, z))
   var in_view: bool = sp.x >= 0.0 and sp.x <= vp.x and sp.y >= 0.0 and sp.y <= vp.y
   print("MARK lane=%d z=%.1f screen=(%.0f,%.0f) in_view=%s" % [lane, z, sp.x, sp.y, str(in_view)])
 quit(0)
