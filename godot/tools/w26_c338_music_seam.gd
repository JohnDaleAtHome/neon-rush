extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 var loops := 0
 var finishes := [0]
 g.music_player.finished.connect(func(): finishes[0] += 1)
 for i in range(6):
  g.level = i
  g.pieces = g.PIECES.slice(0,i)
  g.start_level()
  var track: AudioStreamWAV = g.music_player.stream
  if track.loop_mode == AudioStreamWAV.LOOP_FORWARD: loops += 1
  g.music_player.seek(track.get_length() - 0.25)
  await create_timer(0.90).timeout
  var pos: float = g.music_player.get_playback_position()
  if not g.music_player.playing or pos > 1.1:
   print("LOOP did not wrap: ", i, " ",pos)
   quit(2)
   return
 print("MUSIC SEAMS: mixer loops=",loops," end signals=",finishes[0])
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if loops == 6 and finishes[0] == 0 else 1)
