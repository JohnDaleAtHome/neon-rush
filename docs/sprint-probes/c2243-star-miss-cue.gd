extends SceneTree
# C2243 probe: where a missed starlight star's cue actually appears on screen.
# One scripted star off the runner's lane, stepped at a fixed 60fps. Prints the
# puff's world position, its screen position and whether that is inside the
# 320x568 viewport, then saves the frame.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2243"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 var star = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[2], 9.0, -25.0), Color("ffb347"))
 g.falling_star.build(star)
 star.set_meta("kind","star"); star.set_meta("lane",2)
 g.entities.append(star)
 var star_x: float = star.position.x
 var seen := -1
 for f in range(400):
  g.height = 0.5
  await process_frame
  for puff in g.dust_puffs:
   var n = puff.get("node")
   if n != null and is_instance_valid(n) and absf(n.position.x - star_x) < 0.9:
    var vp: Vector2 = root.get_visible_rect().size
    var sp: Vector2 = g.camera.unproject_position(n.position)
    # The capture image is 320x568 but the viewport is the project's own size;
    # judge on-screen-ness against the viewport and report the image fraction.
    var in_view: bool = sp.x >= 0.0 and sp.x <= vp.x and sp.y >= 0.0 and sp.y <= vp.y
    print("CUE frame=%d world=%s screen=%s vp=%s frac=(%.2f,%.2f) in_view=%s" % [f, str(n.position), str(sp), str(vp), sp.x / vp.x, sp.y / vp.y, str(in_view)])
    seen = f
    break
  if seen >= 0: break
 if seen < 0: print("CUE none")
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
