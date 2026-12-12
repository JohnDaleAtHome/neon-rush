extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 g.shield = true
 g.audio_players.clear()
 g.hurt()
 await process_frame
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("AUDIO=", kinds, " FB=", g.pickup_feedback, " HEARTS=", g.hearts)
 quit(0)
