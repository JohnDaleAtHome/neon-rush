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
 g.toggle_pause()
 var silent: bool = not g.music_player.playing
 g.toggle_pause()
 var immediate: float = g.music_player.volume_db
 g.update_feel(0.12)
 var midway: float = g.music_player.volume_db
 g.update_feel(0.25)
 var settled: float = g.music_player.volume_db
 print("MUSIC RETURN: silence=", silent, " dB=", [immediate, midway, settled])
 var ok: bool = silent and immediate <= -20.0 and midway > immediate and midway < -16.0 and is_equal_approx(settled, -16.0) and g.music_player.playing
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
