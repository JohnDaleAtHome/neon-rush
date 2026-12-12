extends SceneTree
func _init(): call_deferred("run")
func check(g, treats: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.collected = treats
 g.distance = 249.9
 g.dist_mark = 2
 g._process(0.025)
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, g.run_goal, g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var partial = check(g, 8)
 var complete = check(g, 10)
 print("DISTANCE GOAL: partial=", partial, " complete=", complete)
 var passed: bool = partial == [["star.wav"], false, "250M DONE - 2 TREATS TO GO"] and complete[0] == ["star.wav"] and complete[1]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if passed else 1)
