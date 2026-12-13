extends SceneTree
func _init(): call_deferred("run")
func finish(g, treats: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.distance = 249.99
 g.dist_mark = 2
 g.best_tape_dist = 250
 g.run_best_at_start = 0
 g.collected = treats
 g._process(0.02)
 var notes: Array = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("star.wav"): notes.append(roundi(p.pitch_scale * 100))
 return [notes,g.run_goal,g.best_tape_dist]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var both := finish(g,10)
 print("GOLD AND TAPE: ",both)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if both == [[100],true,-1] else 1)
