extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 0
 g.options.sound = true
 g.start_level()
 g.begin_unlock()
 g.stop_audio()
 var highest := 0.0
 for frame in range(220):
  g.update_unlock(1.0 / 60.0)
  highest = maxf(highest, g.height)
 var clips: Array[String] = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("/shield_absorb.wav"): clips.append(p.stream.resource_path.get_file())
 print("CROSSING LANDING: peak=", highest, " landed=", g.height == 0, " cues=", clips)
 var passed: bool = highest > 1.0 and g.height == 0 and clips == ["shield_absorb.wav"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if passed else 1)
