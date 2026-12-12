extends SceneTree
func _init(): call_deferred("run")
func cross(g, mark: float, best: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.distance = mark - 0.1
 g.dist_mark = int(mark - 0.1) / 100
 g.run_best_at_start = best
 g.best_tape_dist = int(mark)
 g.dist_goal_announced = true
 g.score = 100.0
 g._process(0.025)
 var cues: Array[int] = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("star.wav"): cues.append(roundi(p.pitch_scale * 100))
 return [cues, g.new_best_announced, g.best_tape_dist, g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var both = cross(g, 500.0, 100)
 var solo = cross(g, 420.0, 200)
 print("TAPE: overlap=", both, " solo=", solo)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if both == [[100], true, -1, "BEST DISTANCE!"] and solo == [[133], false, -1, "BEST DISTANCE!"] else 1)
