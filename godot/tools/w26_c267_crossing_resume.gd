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
 g.music_player.seek(12.0)
 await create_timer(0.35).timeout
 var before: float = g.music_player.get_playback_position()
 g.dew = 6
 g.spawn_time = 999
 g._process(0.01)
 var silent: bool = not g.music_player.playing
 await create_timer(0.15).timeout
 g.on_action()
 await create_timer(0.25).timeout
 var after: float = g.music_player.get_playback_position()
 var ok: bool = silent and g.unlock and before >= 12.0 and after >= before - 0.1 and after < before + 1.0
 print("CROSSING RESUME before=", before, " after=", after, " silent while deciding=", silent)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
