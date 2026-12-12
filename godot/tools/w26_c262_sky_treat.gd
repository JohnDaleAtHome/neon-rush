extends SceneTree
func _init(): call_deferred("run")
func collect_at(g, height: float) -> Array[int]:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = height
 var treat = g.box(Vector3.ONE, Vector3(0, 1.0, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.01)
 var pitch := 0
 for cue in g.audio_players:
  if cue.stream.resource_path.ends_with("/coin.wav"): pitch = roundi(cue.pitch_scale * 100)
 return [pitch, g.collected]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var ground := collect_at(g, 0.0)
 var airborne := collect_at(g, 1.3)
 print("TREAT PITCH: ground=", ground, " airborne=", airborne)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ground == [100,1] and airborne == [116,1] else 1)
