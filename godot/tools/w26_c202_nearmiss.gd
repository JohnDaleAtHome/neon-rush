extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 999
 g.audio_players.clear()
 var hazard = g.box(Vector3.ONE,Vector3(1.4,0,0),Color.WHITE)
 hazard.set_meta("kind","tall")
 g.entities.append(hazard)
 g._process(0.01)
 g._process(0.08)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("AUDIO=", kinds, " FB=", g.pickup_feedback, " RISK=", g.risk_bonus)
 quit(0)
