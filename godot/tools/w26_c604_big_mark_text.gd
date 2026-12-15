extends SceneTree
func _init(): call_deferred("run")
func frame(g, meters: float, mark: int, feel: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = meters
 g.dist_mark = mark
 g.dist_goal_announced = true
 g.options.reduced_motion = not feel
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.dist_mark,g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var big := frame(g,499.9,4,true)
 var small := frame(g,299.9,2,true)
 var big_calm := frame(g,499.9,4,false)
 print("BIG MARK TEXT: big=",big," small=",small," big_calm=",big_calm)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if big == [[["star.wav",-8]],5,"500m!"] and small == [[],3,""] and big_calm == [[["star.wav",-8]],5,"500m!"] else 1)
