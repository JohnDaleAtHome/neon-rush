extends SceneTree
func _init(): call_deferred("run")
func stand(g, milestone: bool, ending: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.input_action(2)
 g.stop_audio()
 g.slide_time = 0.01 if ending else 0.2
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.dist_mark = 2
 g.distance = 249.9 if milestone else 220.0
 g.collected = 10
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips, roundi(g.slide_time * 100), g.hearts,g.run_goal]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := stand(g,false,true)
 var shared := stand(g,true,true)
 var during := stand(g,true,false)
 print("GOLD UNLOCK SLIDE RELEASE: solo=",solo," shared=",shared," during=",during)
 var ok: bool = solo == [[["whoosh.wav",-30]],0,3,false] and shared == [[["star.wav",-8]],0,3,true] and during == [[["star.wav",-8]],18,3,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
