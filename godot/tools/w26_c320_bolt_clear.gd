extends SceneTree
func _init(): call_deferred("run")
func clear(g, bolt: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.boss_clock = 2.5
 g.last_open = true
 g.height = 1.0
 var hazard = g.box(Vector3.ONE,Vector3(0,0.4,1.2),Color.WHITE)
 hazard.set_meta("kind","low")
 hazard.set_meta("jump_clear",true)
 hazard.set_meta("guardian_aim",bolt)
 g.entities.append(hazard)
 g._process(0.01)
 g._process(0.01)
 var tones: Array[int] = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("coin.wav"): tones.append(roundi(p.pitch_scale*100))
 return [tones,g.jump_bonus,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 var block := clear(g,false)
 var bolt := clear(g,true)
 print("JUMP CLEAR: block=",block," aimed bolt=",bolt)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if block == [[124],20,3] and bolt == [[108],20,3] else 1)
