extends SceneTree
# C2305 probe: Music off silences the score and keeps every run cue.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.motion=false
 g.options.sound=true
 g.options["nomusic"]=false
 g.mode="story"; g.level=0; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 print("MUSIC on allowed=%s playing=%s" % [str(g.music_allowed()), str(g.music_player.playing)])
 # Now turn music off the way the Settings toggle does.
 g.music_player.stop()
 g.options["nomusic"]=true
 g.resume_music()
 print("MUSIC off allowed=%s playing=%s" % [str(g.music_allowed()), str(g.music_player.playing)])
 # A run cue must still play with music off.
 var before: int = g.audio_players.size()
 g.sound("coin", 1.47, -18.0)
 print("CUE with music off: players %d -> %d" % [before, g.audio_players.size()])
 # And sound off still silences cues.
 g.options.sound=false
 var before2: int = g.audio_players.size()
 g.sound("coin", 1.47, -18.0)
 print("CUE with sound off: players %d -> %d" % [before2, g.audio_players.size()])
 quit(0)
