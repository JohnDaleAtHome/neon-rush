extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 2; g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 g.audio_players.clear()
 var bridge = g.box(Vector3(4.0, 0.2, 2.0), Vector3(0, 0.1, -(1.1 + 0.45*g.speed) - 0.01), Color.WHITE)
 bridge.set_meta("kind", "bridge")
 g.entities.append(bridge)
 g._process(1.0/60.0)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("BRIDGE: collapsed=", bridge.get_meta("collapsed", false), " AUDIO=", kinds)
 quit(0)
