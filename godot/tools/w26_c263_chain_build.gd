extends SceneTree
func _init(): call_deferred("run")
func add_treat(g):
 var treat = g.box(Vector3.ONE, Vector3(0, 0.9, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
func pitches(g) -> Array[int]:
 var result: Array[int] = []
 for cue in g.audio_players:
  if cue.stream.resource_path.ends_with("/coin.wav"): result.append(roundi(cue.pitch_scale * 100))
 return result
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var combined: Array[Array] = []
 for i in range(4):
  add_treat(g)
  g._process(0.01)
  combined.append(pitches(g))
  g.stop_audio()
 var collected: int = g.collected
 var bonus: int = g.chain_bonus
 print("CHAIN BUILD first, second, third, reset: ", combined, " treats=", collected, " bonus=", bonus)
 g.queue_free()
 await process_frame
 quit(0 if combined == [[100],[112],[100],[100]] and collected == 4 and bonus == 25 else 1)
