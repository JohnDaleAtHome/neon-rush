extends SceneTree
func _init(): call_deferred("run")
func begin_crossing(g, chapter: int) -> Array:
 g.level = chapter
 g.pieces = g.PIECES.slice(0, chapter)
 g.start_level()
 g.stop_audio()
 g.begin_unlock()
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100), roundi(p.volume_db)])
 return [clips, g.playable_sea_exit(), g.entities.size(), g.music_player.playing]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 var meadow := begin_crossing(g, 0)
 var sea := begin_crossing(g, 3)
 print("CROSSING CUE: Meadow=",meadow," Sea=",sea)
 var ok: bool = meadow == [[["star.wav",100,-8]],false,0,true] and sea == [[["star.wav",74,-13]],true,2,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
