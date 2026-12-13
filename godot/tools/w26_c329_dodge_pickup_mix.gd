extends SceneTree
func _init(): call_deferred("run")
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
 for side in [-1,1]:
  var hazard = g.box(Vector3.ONE, Vector3(side * 1.4, 0, 1.2), Color.WHITE)
  hazard.set_meta("kind", "tall")
  hazard.set_meta("near_seen", true)
  g.entities.append(hazard)
 var treat = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(p.pitch_scale * 100),roundi(p.volume_db)])
 print("DOUBLE DODGE: pitches=", pitches, " bonus=", g.risk_bonus, " streak=", g.near_miss_streak)
 var ok: bool = pitches == [[100,-8],[88,-17]] and g.collected == 1 and g.risk_bonus == 30 and g.near_miss_streak == 2
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
