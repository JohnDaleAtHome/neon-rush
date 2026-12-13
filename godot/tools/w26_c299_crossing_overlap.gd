extends SceneTree
func _init(): call_deferred("run")
func clips(g) -> Array:
 var notes: Array = []
 for p in g.audio_players: notes.append(roundi(p.pitch_scale * 100))
 return notes
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 g.start_level()
 g.dew = 6
 g.spawn_time = 999
 g._process(0.01)
 var card := clips(g)
 g.on_action()
 var crossing := clips(g)
 print("QUICK CROSSING: card=",card," crossing=",crossing," unlock=",g.unlock," music=",g.music_player.playing)
 var ok: bool = card == [75] and crossing == [100] and g.unlock and g.music_player.playing
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
