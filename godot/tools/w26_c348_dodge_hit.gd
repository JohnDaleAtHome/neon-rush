extends SceneTree
func _init(): call_deferred("run")
func run_frame(g, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var near = g.box(Vector3.ONE, Vector3(1.4, 0, 1.2), Color.WHITE)
 near.set_meta("kind", "tall")
 near.set_meta("near_seen", true)
 g.entities.append(near)
 if hit:
  var hazard = g.box(Vector3.ONE, Vector3(0, 0, -0.1), Color.WHITE)
  hazard.set_meta("kind", "low")
  g.entities.append(hazard)
 g._process(0.01)
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, g.risk_bonus, g.hearts, g.near_miss_streak]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := run_frame(g,false)
 var hit := run_frame(g,true)
 print("DODGE IMPACT: solo=",solo," hit=",hit)
 var ok: bool = solo == [["coin.wav"],15,3,1] and hit == [["hurt.wav"],15,2,0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
