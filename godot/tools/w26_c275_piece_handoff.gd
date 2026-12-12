extends SceneTree
func _init(): call_deferred("run")
func clips(g) -> Array[String]:
 var out: Array[String] = []
 for p in g.audio_players: out.append(p.stream.resource_path.get_file())
 return out
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.start_level()
 var fresh := clips(g)
 g.begin_unlock()
 g.stop_audio()
 g.unlock_time = 4.99
 g.update_unlock(0.02)
 var handoff := clips(g)
 print("PIECE HANDOFF: fresh=", fresh, " crossing=", handoff, " level=", g.level, " pieces=", g.pieces.size(), " music=", g.music_player.playing)
 var ok: bool = fresh == ["whoosh.wav"] and handoff == ["piece.wav"] and g.level == 1 and g.pieces.size() == 1 and g.music_player.playing
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
