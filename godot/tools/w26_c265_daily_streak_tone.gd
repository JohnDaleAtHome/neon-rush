extends SceneTree
func _init(): call_deferred("run")
func clear(g, previous: String, streak: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.stats["daily_last_date"] = previous
 g.stats["daily_streak"] = streak
 g.distance = g.DAILY_GOAL - 0.1
 g._process(0.025)
 var pitches: Array[int] = []
 for cue in g.audio_players:
  if cue.stream.resource_path.ends_with("/star.wav"): pitches.append(roundi(cue.pitch_scale * 100))
 return [pitches, int(g.stats["daily_streak"]), g.running]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "daily"
 g.options.sound = true
 var first = clear(g, "", 0)
 var continued = clear(g, g.date_days_ago(1), 1)
 var replay = clear(g, g.daily_date(), 2)
 print("DAILY CUE: first=", first, " continued=", continued, " replay=", replay)
 var passed: bool = first == [[100],1,false] and continued == [[119],2,false] and replay == [[100],2,false]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if passed else 1)
