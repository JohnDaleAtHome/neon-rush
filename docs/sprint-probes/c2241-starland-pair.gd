extends SceneTree
# C2241 matched pair: one scripted falling star in the Palace chapter, rendered
# at a fixed 60fps step (--fixed-fps 60) so both builds reach the landing on the
# same frame with the same camera. The runner is held off the ground so the
# walking dust cannot add puffs of its own. Labelled a probe: one scripted star,
# not a played run.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2241-pair"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(6): await process_frame
 var star = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[0]+6.0, 9.0, -25.0), Color("ffb347"))
 g.falling_star.build(star)
 star.set_meta("kind","star"); star.set_meta("lane",0)
 g.entities.append(star)
 var landed := -1
 var ground := Vector3.ZERO
 for f in range(400):
  g.height = 0.5
  if is_instance_valid(star): ground = Vector3(star.position.x, 0.12, star.position.z)
  await process_frame
  if not is_instance_valid(star):
   landed = f
   break
 # Where that landing point sits on screen, so the evidence can be cropped to it.
 var screen_pt: Vector2 = g.camera.unproject_position(ground) if g.camera != null else Vector2.ZERO
 print("LANDED frame=%d puffs=%d ground=%s screen=%s" % [landed, g.dust_puffs.size(), str(ground), str(screen_pt)])
 await process_frame
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
