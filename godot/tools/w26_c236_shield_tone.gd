extends SceneTree
func _init(): call_deferred("run")
func collect_shield(g, held: bool, audible: bool) -> Dictionary:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shield = held
 var token = g.box(Vector3.ONE, Vector3(0.0, 0.8, -0.1), Color.WHITE)
 token.set_meta("kind", "shield")
 g.entities.append(token)
 g._process(0.01)
 var tones: Array = []
 for p in g.audio_players:
  if p.stream.resource_path.get_file() == "coin.wav": tones.append([snappedf(p.pitch_scale, 0.01), roundi(p.volume_db)])
 return {"tones": tones, "protected": g.shield, "consumed": not g.entities.has(token)}
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var fresh = collect_shield(g, false, true)
 var held = collect_shield(g, true, true)
 var muted = collect_shield(g, false, false)
 print("SHIELD: active=", fresh, " held=", held, " muted=", muted)
 var ok: bool = fresh == {"tones":[[0.72,-8]], "protected":true, "consumed":true}
 ok = ok and held == {"tones":[[0.72,-20]], "protected":true, "consumed":true}
 ok = ok and muted == {"tones":[], "protected":true, "consumed":true}
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
