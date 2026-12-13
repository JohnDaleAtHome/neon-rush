extends SceneTree
func _init(): call_deferred("run")
func finish_crossing(g, chapter: int) -> Array:
 g.level = chapter
 g.pieces = g.PIECES.slice(0,chapter)
 g.start_level()
 g.begin_unlock()
 g.stop_audio()
 g.unlock_time = 4.99
 g.update_unlock(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.pitch_scale*100)])
 return [clips,g.pieces.size(),g.level,g.music_player.playing]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 var first := finish_crossing(g,0)
 var last := finish_crossing(g,4)
 print("BRIDGE PIECE: first=",first," final=",last)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if first == [[["piece.wav",100]],1,1,true] and last == [[["piece.wav",126]],5,5,true] else 1)
