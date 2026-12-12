extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var pitches: Array[Array] = []
 for timing in [[0.005, 0.005], [0.005, 1.0], [1.0, 0.005]]:
  g.magnet_time = timing[0]
  g.chain_time = timing[1]
  g.chain = 2
  g._process(0.01)
  var frame_pitches: Array[int] = []
  for p in g.audio_players:
   if p.stream.resource_path.ends_with("powerdown.wav"): frame_pitches.append(roundi(p.pitch_scale * 100))
  pitches.append(frame_pitches)
  g.stop_audio()
 print("LOSS CUES: simultaneous, magnet only, chain only = ", pitches)
 g.queue_free()
 await process_frame
 quit(0 if pitches == [[80], [80], [100]] else 1)
