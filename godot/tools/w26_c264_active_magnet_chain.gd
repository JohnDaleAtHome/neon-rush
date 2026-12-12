extends SceneTree
func _init(): call_deferred("run")

func collect_third(g, active: bool, audible: bool) -> Dictionary:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.chain = 2
 g.chain_time = 2.0
 g.magnet_time = 2.0 if active else 0.0
 var treat = g.box(Vector3.ONE, Vector3(0.0, 0.8, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.01)
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file() + ":" + str(roundi(p.pitch_scale * 100)))
 return {"clips": clips, "bonus": g.chain_bonus, "magnet": snappedf(g.magnet_time, 0.01)}

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var activated = collect_third(g, false, true)
 var active = collect_third(g, true, true)
 var muted = collect_third(g, false, false)
 print("MAGNET CUES: new=", activated, " already active=", active, " muted=", muted)
 var passed: bool = activated == {"clips":["coin.wav:100", "piece.wav:100"], "bonus":25, "magnet":3.0}
 passed = passed and active == {"clips":["coin.wav:128"], "bonus":25, "magnet":1.99}
 passed = passed and muted == {"clips":[], "bonus":25, "magnet":3.0}
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if passed else 1)
