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
 # magnet expiry
 g.magnet_time = 0.005
 g._process(0.01)
 var k1 = []
 for p in g.audio_players: k1.append(p.stream.resource_path if p.stream else "none")
 # chain 2 expiry
 g.audio_players.clear()
 g.chain = 2; g.chain_time = 0.0
 g._process(0.01)
 var k2 = []
 for p in g.audio_players: k2.append(p.stream.resource_path if p.stream else "none")
 print("MAGNET_FADE=", k1, " CHAIN_LOST=", k2, " FB=", g.pickup_feedback)
 quit(0)
