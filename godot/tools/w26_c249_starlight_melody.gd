extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 g.start_level()
 g.begin_finale()
 g.stop_audio()
 var pitches: Array[int] = []
 for i in range(5):
  var star = g.box(Vector3.ONE, Vector3(0, 1.0, -0.5), Color.WHITE)
  star.set_meta("kind", "star")
  g.entities.append(star)
  g._process(0.01)
  for p in g.audio_players:
   if p.stream.resource_path.ends_with("/star.wav"): pitches.append(roundi(p.pitch_scale * 100))
  g.stop_audio()
 print("STARLIGHT: pitches=", pitches, " count=", g.finale_stars, " feedback=", g.pickup_feedback)
 var ok: bool = pitches == [100,112,126,150,100] and g.finale_stars == 5 and g.pickup_feedback == "+10 STARLIGHT"
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
