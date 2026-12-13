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
 g.last_hit_kind = "low"
 g.hurt()
 var cues: Array[String] = []
 for p in g.audio_players: cues.append(p.stream.resource_path + ":" + str(roundi(p.pitch_scale * 100)))
 var ended: bool = not g.running and "Jump low blocks." in g.message.text
 g.options.sound = false
 g.start_level()
 g.hurt()
 var muted: bool = g.audio_players.is_empty() and not g.running
 print("DEFEAT: ended=", ended, " cues=", cues, " muted=", muted)
 g.stop_audio()
 g.queue_free()
 await process_frame
 await process_frame
 quit(0 if ended and muted and cues == ["res://assets/hurt.wav:82"] else 1)
