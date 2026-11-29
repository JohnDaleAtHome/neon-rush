extends SceneTree
func _init():call_deferred("run")
func check_cue(g,kind):
 g.sound(kind)
 var cue=g.audio_players[g.audio_players.size()-1].stream
 assert(cue.resource_path=="res://assets/"+kind+".wav",kind+" cue must keep loading")
 assert(cue.get_length()<2.0,kind+" cue stays a short cue")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 await process_frame
 g.set_process(false)
 var stream=g.music_player.stream
 assert(stream!=null and stream.resource_path=="res://assets/music.wav")
 assert(stream is AudioStreamWAV,"music loop must stay a WAV stream")
 assert(stream.mix_rate==22050,"music loop keeps the 22050 Hz baseline rate")
 print("MUSIC_RATE ",stream.mix_rate)
 var length=stream.get_length()
 print("MUSIC_SECONDS ",length)
 assert(length>30.0,"music loop must outlast the old 3.84s loop")
 assert(length<90.0,"music loop stays a loop, not a soundtrack")
 g.options.sound=true;g.mode="story";g.start_level()
 assert(g.running and g.music_player.playing,"music plays when sound is on and a run starts")
 for kind in ["jump","hurt","bell","coin"]:check_cue(g,kind)
 print("CUES_OK jump hurt bell coin")
 g.toggle_pause()
 assert(g.paused and not g.music_player.playing,"pause stops the music")
 g.toggle_pause()
 assert(not g.paused and g.music_player.playing,"resume restarts the music")
 g.stop_audio();g.options.sound=false
 g.music_player.stream=null
 await create_timer(.5).timeout
 g.queue_free()
 await process_frame
 await process_frame
 print("PASS music loop length, format, cues and game wiring")
 stream=null
 quit()
