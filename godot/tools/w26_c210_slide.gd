extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 0; g.options.sound = true
 g.start_level(); g.stop_audio()
 g.audio_players.clear()
 g.input_action(2)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("SLIDE=", kinds, " slide_time=", g.slide_time)
 quit(0)
