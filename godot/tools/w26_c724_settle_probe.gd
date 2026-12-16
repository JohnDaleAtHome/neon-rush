extends SceneTree
# W26 cycle 724: the results count-up should close with one soft settle
# note (star family, pitch 1.5, -20 dB) exactly when the count lands -
# none mid-count, none in reduced motion.
func _init(): call_deferred("run")
func scenario(reduced: bool) -> Array:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.pieces = []
 g.options.sound = true
 g.options.motion_system = false
 g.options.motion = reduced
 g.options.light = false
 g.start_level()
 g.stop_audio()
 for t in range(18): g._process(1.0/60.0)
 g.score = 237
 g.distance = 180
 g.collected = 2
 g.elapsed = 47.0
 g.hearts = 1
 g.guard = 0.0
 g.audio_players.clear()
 g.hurt()
 var notes = []
 for t in range(240):
  g._process(1.0/60.0)
  for p in g.audio_players:
   if is_instance_valid(p) and p.stream != null and p.stream.resource_path.ends_with("star.wav"):
    notes.append([t, p.pitch_scale, p.volume_db, g.beat_countup_target])
 g.queue_free()
 return notes
func run():
 var full = await scenario(false)
 print("FULL: ", full)
 var reduced = await scenario(true)
 print("REDUCED: ", reduced)
 quit(0)
