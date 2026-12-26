extends SceneTree
# W14: per-moon music variations (plan week 14). Each story level selects its
# own loop; every loop keeps the base track's machine-checked contract
# (22050 Hz mono 16-bit WAV, 30..90 s). Loudness (RMS -30.5 dBFS, peak under
# -12 dBFS) and exact-seam continuity are machine-checked offline by
# tools/qa_music.py; results recorded in docs/W14-WORLD-MUSIC.md.
func _init():call_deferred("run")
func run():
 var paths=["res://assets/music.wav","res://assets/music_dunes.wav","res://assets/music_grove.wav","res://assets/music_sea.wav","res://assets/music_comet.wav","res://assets/music_palace.wav"]
 for path in paths:
  var stream=load(path)
  assert(stream is AudioStreamWAV,path+" must be a WAV stream")
  assert(stream.mix_rate==22050,path+" keeps the 22050 Hz baseline rate")
  var seconds=stream.get_length()
  assert(seconds>30.0 and seconds<90.0,path+" stays a loop")
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode="story"
 for level in range(6):
  g.level=level;g.pieces=g.PIECES.slice(0,level) if level<5 else g.PIECES.duplicate()
  g.start_level()
  assert(g.music_player.stream.resource_path==paths[level],"level %d plays its moon loop" % level)
 g.mode="normal";g.level=0;g.start_level()
 assert(g.music_player.stream.resource_path=="res://assets/music.wav","non-story modes keep the base loop")
 # The first mixer frame must use the selected level, not wait for a frame tick.
 g.options.sound=true;g.options.volume="low";g.start_level()
 assert(is_equal_approx(g.music_player.volume_db,-25.0-24.0*g.music_fade_t))
 g.update_feel(1.0);g.toggle_pause()
 assert(not g.music_player.playing)
 g.toggle_pause()
 assert(g.music_player.playing and is_equal_approx(g.music_player.volume_db,-30.76))
 g.update_feel(0.016)
 assert(is_equal_approx(g.music_player.volume_db,-30.376))
 g.update_feel(1.0);g.toggle_sound()
 assert(not g.music_player.playing)
 g.toggle_sound()
 assert(g.music_player.playing and is_equal_approx(g.music_player.volume_db,-30.76))
 g.options.volume="full";g.update_feel(1.0);g.toggle_pause();g.toggle_pause()
 assert(g.music_player.playing and is_equal_approx(g.music_player.volume_db,-21.76))
 g.stop_audio()
 await create_timer(0.15).timeout
 g.queue_free();await process_frame
 await create_timer(0.15).timeout
 print("WORLD_MUSIC_TEST_PASS: 6 loops load in contract, per-level wiring, non-story fallback")
 quit()
