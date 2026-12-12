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
 g.music_player.seek(11.0)
 await create_timer(0.35).timeout
 var before: float = g.music_player.get_playback_position()
 g.toggle_sound()
 var silent: bool = not g.music_player.playing
 g.toggle_pause()
 g.toggle_sound()
 var paused_silent: bool = not g.music_player.playing
 g.toggle_pause()
 await create_timer(0.25).timeout
 var after: float = g.music_player.get_playback_position()
 g.toggle_sound()
 g.start_level()
 g.toggle_sound()
 await create_timer(0.25).timeout
 var retry: float = g.music_player.get_playback_position()
 print("MUTE MUSIC before=%.2fs after=%.2fs retry=%.2fs silent=%s paused_silent=%s" % [before, after, retry, silent, paused_silent])
 var ok: bool = before >= 11.0 and silent and paused_silent and after >= before - 0.1 and after < before + 1.0 and retry < 1.0
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
