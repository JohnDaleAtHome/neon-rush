extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate(); g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 g.boss_clock = 9.62
 var ring = g.box(Vector3(6.8, 0.8, 0.9), Vector3(0, 0.4, -1.2), Color.WHITE)
 ring.set_meta("kind", "ring")
 g.entities.append(ring)
 g.height = 1.0
 g._process(0.03)
 g._process(0.03)
 var pitches: Array[int] = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("coin.wav"): pitches.append(roundi(p.pitch_scale * 100))
 print("RING CLEAR: pitches=", pitches, " bonus=", g.jump_bonus, " hearts=", g.hearts, " feedback=", g.pickup_feedback)
 var ok: bool = pitches == [142] and g.jump_bonus == 20 and g.hearts == 3 and g.pickup_feedback == "+20 RING CLEAR"
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
