extends SceneTree
# Native Dummy mixer, test tone on the real music player and an isolated bus. The game process is
# stopped so we can observe the first requested gain before the fade ticks.
func _init(): call_deferred("run")
func probe_tone() -> AudioStreamWAV:
 var wave := AudioStreamWAV.new()
 wave.format = AudioStreamWAV.FORMAT_16_BITS
 wave.mix_rate = 22050
 var samples := PackedByteArray()
 samples.resize(44100)
 for i in range(22050): samples.encode_s16(i * 2, roundi(sin(TAU * 420.0 * i / 22050.0) * 2000.0))
 wave.data = samples
 wave.loop_mode = AudioStreamWAV.LOOP_FORWARD
 wave.loop_end = 22050
 return wave
func run():
 var after := OS.get_cmdline_user_args()[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 AudioServer.add_bus()
 var idx := AudioServer.bus_count - 1
 AudioServer.set_bus_name(idx, "ProbeMusic")
 var capture := AudioEffectCapture.new()
 capture.buffer_length = 1.0
 AudioServer.add_bus_effect(idx, capture)
 g.music_player.bus = "ProbeMusic"
 g.mode = "normal"
 g.options.sound = true
 var levels: Array[float] = []
 var tone := probe_tone()
 for preset in ["full", "low"]:
  g.options.volume = preset
  g.start_level()
  g.update_feel(1.0)
  g.toggle_pause()
  assert(not g.music_player.playing)
  # Use a fixed tone on the same player to measure gain independent of phrasing.
  g.music_player.stream = tone
  g.saved_music_position = 0.1
  await create_timer(0.08).timeout
  capture.clear_buffer()
  g.toggle_pause()
  var first: float = g.music_player.volume_db
  assert(absf(first - (-30.76 if preset == "low" and after else -21.76)) < 0.01)
  await create_timer(0.25).timeout
  assert(g.music_player.playing and g.music_player.get_playback_position() > 0.1)
  var frames := capture.get_buffer(capture.get_frames_available())
  var sum := 0.0
  var count := 0
  var active := false
  var warmup := 1024
  for sample in frames:
   active = active or absf(sample.x) > 0.000001
   if not active: continue
   if warmup > 0:
    warmup -= 1
    continue
   sum += sample.x * sample.x
   count += 1
   if count == 2048: break
  assert(count == 2048 and sum > 0.0, "the mixer captured the resumed music")
  levels.append(linear_to_db(sqrt(sum / count)))
  g.update_feel(0.016)
  var next: float = g.music_player.volume_db
  print("MUSIC ", preset, " first %.3f dB, next %.3f dB, isolated RMS %.3f dBFS" % [first, next, levels.back()])
  assert(absf(next - (-30.376 if preset == "low" else -21.376)) < 0.01)
  g.stop_audio()
 var contrast := levels[1] - levels[0]
 print("MUSIC low vs full at resume: %.3f dB" % contrast)
 assert(absf(contrast - (-9.0 if after else 0.0)) < 0.9)
 await create_timer(0.15).timeout
 g.music_player.bus = "Master"
 AudioServer.remove_bus(idx)
 g.queue_free()
 await create_timer(0.15).timeout
 quit()
