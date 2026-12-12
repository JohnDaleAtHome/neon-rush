extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 1
 g.options.sound = true
 g.stop_audio()
 g.start_level()
 var path: String = g.music_player.stream.resource_path
 var first: float = g.music_player.volume_db
 var played: bool = g.music_player.playing
 for i in range(65): g.update_feel(1.0/60.0)
 var finish: float = g.music_player.volume_db
 g.stop_audio()
 g.start_level()
 var retry: float = g.music_player.volume_db
 print("WORLD START: track=", path, " playing=", played, " initial=", first, " settled=", finish, " same-world retry=", retry)
 g.stop_audio()
 g.music_player.stream = null
 g.queue_free()
 await process_frame
 quit(0 if played and path.ends_with("music_dunes.wav") and is_equal_approx(first, -40.0) and is_equal_approx(finish, -16.0) and is_equal_approx(retry, -16.0) else 1)
