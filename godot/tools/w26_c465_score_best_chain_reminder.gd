extends SceneTree
func _init(): call_deferred("run")
func frame(g, chain_time: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 100
 g.score = 100.0
 g.best_tape_dist = 0
 g.distance = 499.9
 g.dist_mark = 4
 g.dist_goal_announced = true
 if chain_time > 0.0:
  g.chain = 2
  g.chain_time = chain_time
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.dist_mark,g.new_best_announced,g.chain,roundi(g.chain_time*1000)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,0.0)
 var reminder := frame(g,1.005)
 var active := frame(g,2.0)
 print("SCORE BEST AND CHAIN REMINDER: solo=",solo," reminder=",reminder," active=",active)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["star.wav",-8] ],5,true,0,0] and reminder == [[ ["star.wav",-30], ["coin.wav",-26] ],5,true,2,980] and active == [[ ["star.wav",-8] ],5,true,2,1975] else 1)
