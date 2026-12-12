extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var warning_counts: Array[int] = []
 for gap in [6.2, 6.005, 5.9, 7.0, 6.005]:
  g.stop_audio()
  g.shadow_gap = gap
  g._process(0.02)
  var cues := 0
  for p in g.audio_players:
   if p.stream.resource_path.ends_with("powerdown.wav"): cues += 1
  warning_counts.append(cues)
 print("SHADOW WARNING safe, entry, held, safe, re-entry: ", warning_counts)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if warning_counts == [0,1,0,0,1] else 1)
