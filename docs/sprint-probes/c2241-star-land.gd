extends SceneTree
# C2241 probe: a starlight star that reaches the ground used to vanish with no
# signal. Measure the landing: dust puffs alive at the frame it lands, the
# landing point, and the star count unchanged (the miss still costs nothing).
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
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
 # Lift the runner off the ground so the ambient walking dust stays quiet -
 # the only puffs left in this probe are the star's landing.
 g.height = 0.5
 for i in range(6): g._process(1.0/60.0)
 var stars_before: int = g.finale_stars
 var star_x: float = star.position.x
 var dust_before: int = g.dust_puffs.size()
 var hit_frame := -1
 var hit_y := 0.0
 var hit_puffs := 0
 var freed_frame := -1
 for f in range(400):
  g.height = 0.5
  g._process(1.0/60.0)
  await process_frame
  # Count puffs near the star's lane even on the frame the star is freed -
  # the landing puff appears in that same frame.
  var near := 0
  for puff in g.dust_puffs:
   var n = puff.get("node")
   if n != null and is_instance_valid(n) and absf(n.position.x - star_x) < 0.8:
    near += 1
  if near > 0 and hit_frame < 0:
   hit_frame = f
   hit_puffs = near
   if args.size() > 0:
    root.get_viewport().get_texture().get_image().save_png("%s.png" % args[0])
  if not is_instance_valid(star):
   freed_frame = f
   break
  hit_y = star.position.y
 print("LAND frame=%d star_y=%.2f near_puffs=%d" % [hit_frame, hit_y, hit_puffs])
 print("RESULT landed=%s dust_before=%d stars_before=%d stars_after=%d freed_frame=%d" % [str(hit_frame >= 0), dust_before, stars_before, g.finale_stars, freed_frame])
 quit(0)
