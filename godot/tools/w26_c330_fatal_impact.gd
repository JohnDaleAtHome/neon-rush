extends SceneTree

func _init(): call_deferred("run")

func cue(g, mode_name: String, heart_count: int, audible: bool) -> Dictionary:
 g.mode = mode_name
 g.level = 0
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.hearts = heart_count
 g.hurt()
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.pitch_scale * 100)))
 return {"running": g.running, "clips": clips}

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var chase = cue(g, "chase", 1, true)
 var mission = cue(g, "mission", 1, true)
 var story = cue(g, "story", 1, true)
 var surviving = cue(g, "chase", 2, true)
 var muted = cue(g, "mission", 1, false)
 print("LAST HEART: chase=", chase, " mission=", mission, " story=", story, " surviving=", surviving, " muted=", muted)
 var passed: bool = chase == {"running":false, "clips":["hurt.wav:82"]} and mission == chase
 passed = passed and story == {"running":false, "clips":["bell.wav:100"]}
 passed = passed and surviving == {"running":true, "clips":["hurt.wav:100", "powerdown.wav:95"]} and muted == {"running":false, "clips":[]}
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if passed else 1)
