extends SceneTree
func _init(): call_deferred("run")
func crest(g, milestone: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(13): g._process(0.025)
 g.stop_audio()
 g.run_best_at_start = 0
 g.best_tape_dist = 480.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.distance = 479.9 if milestone else 460.0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips, roundi(g.best_tape_dist), roundi(g.height*100), g.apex_done]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := crest(g,false)
 var shared := crest(g,true)
 print("DISTANCE RECORD CREST MIX: solo=",solo," with distance=",shared)
 var ok: bool = solo[0] == [["star.wav",-30]] and shared[0] == [["star.wav",-8]] and solo[1] == 480 and shared[1] == -1 and solo[2] == shared[2] and solo[3] and shared[3]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
