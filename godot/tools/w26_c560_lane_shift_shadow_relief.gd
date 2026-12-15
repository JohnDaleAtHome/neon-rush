extends SceneTree
func _init(): call_deferred("run")
func collect(g, gap: float, audible: bool, shift: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shadow_gap = gap
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 var treat = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.01)
 var cues: Array[String] = []
 for p in g.audio_players: cues.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.volume_db)))
 return [cues, g.pickup_feedback, roundi(g.shadow_gap * 100),g.lane,g.collected]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 var relief = collect(g, 5.5, true, true)
 var solo = collect(g, 5.5, true, false)
 var safe = collect(g, 10.0, true, true)
 var muted = collect(g, 5.5, false, true)
 print("LANE SHIFT AND CHASE RELIEF: recovery=", relief, " solo=", solo, " safe=", safe, " muted=", muted)
 var ok: bool = relief == [["whoosh.wav:-34", "coin.wav:-8", "star.wav:-15"], "BREATHING ROOM", 689,2,1]
 ok = ok and solo == [["coin.wav:-8", "star.wav:-15"], "BREATHING ROOM", 689,1,1]
 ok = ok and safe == [["whoosh.wav:-28","coin.wav:-8"], "", 1139,2,1] and muted == [[], "BREATHING ROOM", 689,2,1]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
