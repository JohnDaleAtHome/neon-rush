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
 var counts: Array[int] = []
 for timing in [[0.005, 0.005], [0.005, 1.0], [1.0, 0.005]]:
  g.magnet_time = timing[0]
  g.chain_time = timing[1]
  g.chain = 2
  g._process(0.01)
  var count := 0
  for p in g.audio_players:
   if p.stream.resource_path.ends_with("powerdown.wav"): count += 1
  counts.append(count)
  g.stop_audio()
 print("LOSS CUES: simultaneous, magnet only, chain only = ", counts)
 g.queue_free()
 await process_frame
 quit(0 if counts == [1, 1, 1] else 1)
