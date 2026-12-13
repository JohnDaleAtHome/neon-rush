extends SceneTree
func _init(): call_deferred("run")
func clips(g) -> Array[String]:
 var names: Array[String] = []
 for p in g.audio_players: names.append(p.stream.resource_path.get_file())
 return names
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 g.start_level()
 g.hearts = 1
 g.hurt()
 var card := clips(g)
 g.on_fresh_pressed()
 var retry := clips(g)
 print("NEW JOURNEY AUDIO: card=",card," resumed=",retry," hearts=",g.hearts," playing=",g.music_player.playing)
 var ok: bool = card == ["bell.wav"] and retry == ["whoosh.wav"] and g.running and g.hearts == 3 and g.music_player.playing and g.level == 0 and g.pieces.is_empty()
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
