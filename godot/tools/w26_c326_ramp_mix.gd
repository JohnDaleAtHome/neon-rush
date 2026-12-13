extends SceneTree
func _init(): call_deferred("run")
func cross(g, mode_name: String, speed_before: float, previous_mark: int) -> Array[String]:
 g.mode = mode_name
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.speed = speed_before
 g.speed_mark = previous_mark
 g._process(0.01)
 var pitches: Array[String] = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("whoosh.wav"): pitches.append(str(roundi(p.pitch_scale * 100)) + ":" + str(roundi(p.volume_db)))
 return pitches
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 var early = cross(g, "normal", 19.999, 0)
 var middle = cross(g, "normal", 25.999, 20)
 var normal = cross(g, "normal", 31.999, 26)
 var hard = cross(g, "hard", 37.999, 32)
 var easy = cross(g, "easy", 22.999, 20)
 print("SPEED CUES: early=", early, " middle=", middle, " caps=", [normal, hard, easy])
 var ok: bool = early == ["100:-14"] and middle == ["113:-11"] and normal == ["128:-8"] and hard == normal and easy == normal
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
