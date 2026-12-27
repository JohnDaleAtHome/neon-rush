extends SceneTree
# C2241 matched pair: the same injected falling star in the starlight finale,
# stepped to the landing frame, shot at 320x568 on both builds. Fixed seed and
# fixed frame count so the only difference between the two shots is the
# landing puff. Labelled a probe: this is the finale with one scripted star,
# not a hand-played run.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2241-shot"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 var star = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[0]+6.0, 9.0, -25.0), Color("ffb347"))
 g.falling_star.build(star)
 star.set_meta("kind","star"); star.set_meta("lane",0)
 g.entities.append(star)
 var landed := -1
 for f in range(300):
  g.height = 0.5
  g._process(1.0/60.0)
  await process_frame
  if not is_instance_valid(star):
   landed = f
   break
 # One more frame so the landing puff of this frame is drawn.
 await process_frame
 print("SHOT landed_frame=%d puffs=%d" % [landed, g.dust_puffs.size()])
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
