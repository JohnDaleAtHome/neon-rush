extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "normal"
 g.start_level()
 var opening: int = roundi(g.music_player.volume_db * 100)
 g.update_feel(0.3)
 var settled: int = roundi(g.music_player.volume_db * 100)
 g.level = 1
 g.mode = "story"
 g.start_level()
 var new_track: int = roundi(g.music_player.volume_db * 100)
 var correct_track: bool = g.music_player.stream.resource_path.ends_with("music_dunes.wav")
 g.options.sound = false
 g.stop_audio()
 g.start_level()
 var mute_ok: bool = not g.music_player.playing
 print("RUN MUSIC: opening=", opening, " settled=", settled, " new world=", new_track, " correct=", correct_track, " mute=", mute_ok)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if opening == -2176 and settled == -1600 and new_track == -4000 and correct_track and mute_ok else 1)
