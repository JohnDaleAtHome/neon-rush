extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g); await process_frame
 g.set_process(false); g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.options.sound=true; g.stop_audio()
 g.audio_players.clear()
 g.fire_time = 0
 g.input_action(3)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("FIRE=", kinds, " fire_time=", g.fire_time)
 quit(0)
