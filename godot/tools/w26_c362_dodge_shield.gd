extends SceneTree
func _init(): call_deferred("run")
func run_frame(g, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var near = g.box(Vector3.ONE, Vector3(1.4, 0, 1.2), Color.WHITE)
 near.set_meta("kind", "tall")
 near.set_meta("near_seen", true)
 g.entities.append(near)
 if pickup:
  var hazard = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
  hazard.set_meta("kind", "shield")
  g.entities.append(hazard)
 g._process(0.01)
 var clips: Array = []
 for p in g.audio_players: clips.append([roundi(p.pitch_scale * 100),roundi(p.volume_db)])
 return [clips, g.risk_bonus, g.shield, g.near_miss_streak]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := run_frame(g,false)
 var hit := run_frame(g,true)
 print("DODGE AND SHIELD: solo=",solo," hit=",hit)
 var ok: bool = solo == [[[76,-8]],15,false,1] and hit == [[[72,-8],[76,-19]],15,true,1]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
