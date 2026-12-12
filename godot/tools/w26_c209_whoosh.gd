extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 999
 g.audio_players.clear()
 # cross the 20 speed mark
 g.speed = 19.99
 g._process(0.05)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("MARK20=", kinds, " stream_ok=", kinds.size() > 0)
 quit(0)
