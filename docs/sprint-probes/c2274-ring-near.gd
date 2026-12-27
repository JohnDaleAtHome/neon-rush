extends SceneTree
# C2274 probe: the catchable ring against the rings you cannot catch, at the far
# spawn and one step before touchdown, so the read can be measured and seen.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 g.lane = 1
 g.player.position.x = g.LANES[1]
 for z in [-11.0, -6.0, -2.0]:
  var mine = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[1], 3.0, z), Color("ffb347"))
  var other = g.box(Vector3(0.5,0.5,0.5), Vector3(g.LANES[2], 3.0, z), Color("ffb347"))
  for star in [mine, other]:
   g.falling_star.build(star)
   star.set_meta("kind","star"); star.set_meta("lane", 1 if star == mine else 2)
   g.entities.append(star)
  for i in range(3): g._process(1.0/60.0)
  var ma = mine.get_meta("marker").material_override.albedo_color.a
  var oa = other.get_meta("marker").material_override.albedo_color.a
  print("Z=%.1f mine=%.3f other=%.3f ratio=%.2f" % [z, ma, oa, ma/maxf(oa,0.001)])
  if z == -2.0:
   for i in range(3): await process_frame
   root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2274-near.png")
  for star in [mine, other]:
   g.entities.erase(star); star.queue_free()
 quit(0)
