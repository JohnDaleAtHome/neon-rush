extends SceneTree
func _init(): call_deferred("run")
func run_case(g, meters: float, tape: bool = false) -> Array[int]:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.run_best_at_start = 0
 g.score = 100.0
 g.best_tape_dist = 220 if tape else -1
 g.dist_goal_announced = meters >= 250.0
 g.dist_mark = int(meters) / 100
 g.distance = meters
 g.collected = 9
 var treat = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.01)
 g._process(0.01)
 var stars := 0
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("/star.wav"): stars += 1
 return [stars, int(g.collected), int(g.run_goal)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var treat_last = run_case(g, 260.0)
 var treat_first = run_case(g, 220.0)
 var shared = run_case(g, 220.0, true)
 print("TREAT PROGRESS PLUS DISTANCE TAPE: ",shared)
 print("GOLD: treat last=", treat_last, " treat first=", treat_first)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if treat_last == [1,10,1] and treat_first == [1,10,0] and shared == [1,10,0] else 1)
