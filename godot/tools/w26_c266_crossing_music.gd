extends SceneTree
func _init(): call_deferred("run")
func crossing(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.dew = 6
 g.spawn_time = 999
 g._process(0.01)
 var card_silent: bool = not g.music_player.playing
 g.on_action()
 var track: String = g.music_player.stream.resource_path.get_file()
 return [card_silent, g.running and g.unlock, g.music_player.playing, track]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 0
 var audible = crossing(g, true)
 g.stop_audio()
 var muted = crossing(g, false)
 print("CROSSING AUDIO: sound on=", audible, " muted=", muted)
 var ok: bool = audible == [true,true,true,"music.wav"] and muted == [true,true,false,"music.wav"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
