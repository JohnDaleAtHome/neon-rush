extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate(); g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 g.audio_players.clear()
 var ring = g.box(Vector3(6.8, 0.8, 0.9), Vector3(0, 0.4, -1.2), Color.WHITE)
 ring.set_meta("kind", "ring")
 g.entities.append(ring)
 g.height = 1.0
 g._process(0.03)
 g._process(0.03)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("RING: FB=", g.pickup_feedback, " AUDIO=", kinds, " BONUS=", g.jump_bonus, " HEARTS=", g.hearts)
 quit(0)
