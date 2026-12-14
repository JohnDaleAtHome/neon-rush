extends SceneTree
func _init(): call_deferred("run")
func crest(g, milestone: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(13): g._process(0.025)
 g.stop_audio()
 g.run_best_at_start = 100 if milestone else 0
 g.score = 100.0
 g.best_tape_dist = 0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.distance = 499.9 if milestone else 480.0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips, g.dist_mark, roundi(g.height*100), g.apex_done, g.new_best_announced]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := crest(g,false)
 var shared := crest(g,true)
 print("SCORE BEST CREST MIX: solo=",solo," with distance=",shared)
 var ok: bool = solo[0] == [["star.wav",-30]] and shared[0] == [["star.wav",-8]] and solo[1] == 4 and shared[1] == 5 and solo[2] == shared[2] and solo[3] and shared[3] and not solo[4] and shared[4]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
