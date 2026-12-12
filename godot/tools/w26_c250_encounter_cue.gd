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
 g.spawn_time = 999
 g.dew = 6
 g._process(0.01)
 var cues: Array[String] = []
 for p in g.audio_players: cues.append(p.stream.resource_path.get_file())
 var ready: bool = g.pending_advance and not g.running and g.action.text == "TAKE MOON DEW VIAL"
 print("ENCOUNTER: ready=", ready, " cues=", cues, " music_playing=", g.music_player.playing)
 var ok: bool = ready and not g.music_player.playing and cues == ["star.wav"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
