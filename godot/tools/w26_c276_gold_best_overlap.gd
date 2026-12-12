extends SceneTree
func _init(): call_deferred("run")
func payoff(g, threshold: int, meters: float, previous_mark: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.best_tape_dist = -1
 g.run_best_at_start = threshold
 g.dist_goal_announced = true
 g.dist_mark = previous_mark
 g.collected = 10
 g.distance = meters
 g.score = 200.0
 g._process(0.01)
 var chimes := 0
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("/star.wav"): chimes += 1
 return [chimes, g.run_goal, g.new_best_announced, g.dist_mark]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := payoff(g, 0, 255.0, 2)
 var best := payoff(g, 199, 255.0, 2)
 var distance := payoff(g, 0, 499.99, 4)
 print("GOLD CHIMES: solo=", solo, " score best=", best, " 500m=", distance)
 var ok: bool = solo == [1,true,false,2] and best == [1,true,true,2] and distance == [1,true,false,5]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
