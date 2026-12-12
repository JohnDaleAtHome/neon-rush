extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.input_action(2)
 g.slide_time = 0.4
 for i in range(4): g.input_action(2)
 var slide_pitch: int = roundi(g.audio_players[0].pitch_scale * 100)
 var sustained: int = g.audio_players.size()
 var refreshed: bool = is_equal_approx(g.slide_time, 0.65)
 g.slide_time = 0.0
 g.input_action(2)
 var second: int = g.audio_players.size()
 print("SLIDE sustained cues=", sustained, " timer refreshed=", refreshed, " total after next slide=", second)
 g.stop_audio()
 g.start_level()
 var start_pitch: int = roundi(g.audio_players[0].pitch_scale * 100)
 print("SLIDE vs START pitch %: ", slide_pitch, " vs ", start_pitch)
 g.stop_audio()
 g.music_player.stream = null
 g.queue_free()
 await process_frame
 quit(0 if sustained == 1 and refreshed and second == 2 and slide_pitch == 72 and start_pitch == 100 else 1)
