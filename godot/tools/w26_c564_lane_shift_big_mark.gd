extends SceneTree
func _init(): call_deferred("run")
func frame(g, shift: bool, distance_goal: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.distance = 499.9 if distance_goal else 470.0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.lane,g.dist_mark]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,true,false)
 var both := frame(g,true,true)
 var progress := frame(g,false,true)
 print("LANE SHIFT AND 500M MILESTONE: solo=",solo," both=",both," progress=",progress)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-28]],2,4] and both == [[["whoosh.wav",-34],["star.wav",-8]],2,5] and progress == [[["star.wav",-8]],1,5] else 1)
