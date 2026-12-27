extends SceneTree
# C2227 probe: how far apart two hazards in one lane must sit before their
# action words stop overprinting. Prints the vertical overlap (px) of the two
# words against the gap in metres, at portrait and landscape sizes. The extent
# is measured the same way scale_hazard_cue measures a word, so the numbers
# are the game's own reading of cue size.
func _init(): call_deferred("run")
func word_box(g, label) -> Vector2:
 var base: Vector2 = g.camera.unproject_position(label.global_position)
 var top: Vector2 = g.camera.unproject_position(label.global_position + Vector3.UP * label.font_size * label.pixel_size)
 var pixels: float = base.distance_to(top) * label.scale.x
 return Vector2(base.y - pixels * 0.5, base.y + pixels * 0.5)
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=0; g.pieces=g.PIECES.slice(0,1)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(96): g._process(1.0/60.0)
 await process_frame
 for size in [Vector2i(320,568), Vector2i(844,390)]:
  root.size = size
  for i in range(6): await process_frame
  var near=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-9.0),Color.WHITE)
  g.decorate_hazard(near,"low"); g.add_cue(near,"low"); near.set_meta("kind","low"); near.set_meta("lane",0)
  g.entities.append(near)
  var far=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-9.0),Color.WHITE)
  g.decorate_hazard(far,"beam"); g.add_cue(far,"beam"); far.set_meta("kind","beam"); far.set_meta("lane",0)
  g.entities.append(far)
  g.running = true
  for step in range(1, 31):
   var gap := 0.4 * float(step)
   far.position.z = near.position.z - gap
   g.refresh_hazard_cues()
   var nb: Vector2 = word_box(g, near.get_meta("action_cue"))
   var fb: Vector2 = word_box(g, far.get_meta("action_cue"))
   var overlap: float = minf(nb.y, fb.y) - maxf(nb.x, fb.x)
   print("GAP %dx%d gap=%.1f overlap_px=%.1f far_word_visible=%s" % [size.x, size.y, gap, maxf(overlap, 0.0), str(far.get_meta("action_cue").visible)])
  near.queue_free(); far.queue_free()
  g.entities.clear()
 quit(0)
