extends SceneTree
func _init(): call_deferred("run")
func check(g, both: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.guard = 0.01
 if both: g.magnet_time = 0.01
 g._process(0.02)
 var tones: Array[int] = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("powerdown.wav"): tones.append(roundi(p.pitch_scale*100))
 return [tones, roundi(g.magnet_time * 100), roundi(g.guard * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var safe := check(g, false)
 var danger := check(g, true)
 print("GUARD AND MAGNET: safe=",safe," danger=",danger)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if safe == [[152],0,0] and danger == [[152],0,0] else 1)
