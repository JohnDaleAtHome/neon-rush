extends SceneTree
# Step 52 probe: sound()/music gating under options.sound, toggle_sound, apply_music track selection.
var g
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # sound() gated off
 g.sound("jump")
 print("S_OFF: players=",g.audio_players.size()," (0)")
 # gated on
 g.options.sound = true
 g.sound("jump")
 print("S_ON: players=",g.audio_players.size()," playing=",g.audio_players[0].playing if g.audio_players.size()>0 else false)
 g.stop_audio()
 print("S_STOP: players=",g.audio_players.size()," music=",g.music_player.playing)
 # start_level plays music only when sound on
 g.options.sound = false
 g.start_level(); g.stop_audio()
 print("M_START_OFF: music=",g.music_player.playing," (false)")
 g.options.sound = true
 g.start_level()
 print("M_START_ON: music=",g.music_player.playing," (true)")
 # toggle_sound off stops music; on resumes when running and not paused
 g.toggle_sound()
 print("T_OFF: sound=",g.options.sound," music=",g.music_player.playing," (false false)")
 g.toggle_sound()
 print("T_ON: sound=",g.options.sound," music=",g.music_player.playing," (true true)")
 # paused: toggle on does not start music
 g.toggle_pause()
 g.toggle_sound(); g.toggle_sound()
 print("T_PAUSED: sound=",g.options.sound," music=",g.music_player.playing," (true false)")
 g.toggle_pause()
 # apply_music track selection
 g.apply_music()
 print("A_STORY_L1: '",g.music_player.stream.resource_path,"' (music_dunes)")
 g.level = 2; g.apply_music()
 print("A_STORY_L2: '",g.music_player.stream.resource_path,"' (music_grove)")
 g.mode = "easy"; g.apply_music()
 print("A_EASY: '",g.music_player.stream.resource_path,"' (music.wav)")
 # same path: no reload
 var s0 = g.music_player.stream
 g.apply_music()
 print("A_SAME_PATH: reloaded=",g.music_player.stream != s0," (false)")
 # stop_audio clears one-shot players too
 g.sound("bell"); g.sound("star")
 var n = g.audio_players.size()
 g.stop_audio()
 print("S_MULTI: had=",n," now=",g.audio_players.size())
 quit(0)
func _init(): call_deferred("run")
