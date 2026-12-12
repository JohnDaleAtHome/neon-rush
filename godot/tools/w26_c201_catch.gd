extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="chase"; g.options.sound=true
 g.start_level(); g.stop_audio()
 g.spawn_time=9999
 g.audio_players.clear()
 g.shadow_gap = 2.7
 for i in range(30): g._process(1.0/60.0)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("AUDIO=", kinds, " BEAT=", g.message.text.find("shadow caught up")>=0, " RUNNING=", g.running)
 quit(0)
