extends SceneTree
func _init(): call_deferred("run")
func dodge(g) -> Array:
 var hazard = g.box(Vector3.ONE, Vector3(1.4, 0, 1.2), Color.WHITE)
 hazard.set_meta("kind", "tall")
 hazard.set_meta("near_seen", true)
 g.entities.append(hazard)
 g._process(0.01)
 var pitch: int = roundi(g.audio_players.back().pitch_scale * 100) if not g.audio_players.is_empty() else 0
 g.stop_audio()
 return [pitch, g.risk_bonus, g.pickup_feedback]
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
 var first = dodge(g)
 var second = dodge(g)
 g.elapsed += 5.0
 var reset = dodge(g)
 print("DODGE STREAK: ", [first, second, reset])
 var ok: bool = [first, second, reset] == [[100,15,"+15 NEAR MISS"], [112,30,"+15 NEAR MISS x2"], [100,45,"+15 NEAR MISS"]]
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
