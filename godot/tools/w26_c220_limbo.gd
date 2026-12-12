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
 var beam = g.box(Vector3(1.0, 0.4, 0.4), Vector3(0, 1.65, -0.5), Color.WHITE)
 beam.set_meta("kind", "beam")
 g.entities.append(beam)
 g.slide_time = 0.65
 for i in range(14):
  beam.position.z += 0.15
  g._process(0.03)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("LIMBO: clear=", beam.get_meta("limbo_clear", false), " AUDIO=", kinds, " HEARTS=", g.hearts)
 quit(0)
