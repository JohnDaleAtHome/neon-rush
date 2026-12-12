extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "mission"
 g.start_level()
 var tracks: Array[String] = [g.music_player.stream.resource_path.get_file()]
 g.mission_cores = 6
 g._process(0.01)
 tracks.append(g.music_player.stream.resource_path.get_file())
 var frost_fade: bool = g.music_player.playing and g.music_player.volume_db == -40.0
 g.mission_time = 18.0
 g._process(0.01)
 tracks.append(g.music_player.stream.resource_path.get_file())
 var palace_fade: bool = g.music_player.playing and g.music_player.volume_db == -40.0
 g.start_level()
 tracks.append(g.music_player.stream.resource_path.get_file())
 print("MISSION_MUSIC: ", tracks, " phase fades=", [frost_fade, palace_fade])
 g.stop_audio()
 g.music_player.stream = null
 g.queue_free()
 await process_frame
 quit(0 if tracks == ["music.wav", "music_dunes.wav", "music_palace.wav", "music.wav"] and frost_fade and palace_fade else 1)
