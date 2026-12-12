extends SceneTree
func _init(): call_deferred("run")
func cross(g, best: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.distance = 499.9
 g.dist_mark = 4
 g.run_best_at_start = best
 g.best_tape_dist = -1
 g.dist_goal_announced = true
 g.score = 100.0
 g._process(0.025)
 var cues := 0
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("star.wav"): cues += 1
 return [cues, g.new_best_announced, g.dist_mark]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var both = cross(g, 100)
 var distance_only = cross(g, 200)
 print("MILESTONE: both=", both, " distance only=", distance_only)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if both == [1, true, 5] and distance_only == [1, false, 5] else 1)
