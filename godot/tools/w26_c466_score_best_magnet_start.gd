extends SceneTree
func _init(): call_deferred("run")
func frame(g, distance_start: float, start_magnet: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 100
 g.score = 100.0
 g.best_tape_dist = 0
 g.distance = distance_start
 g.dist_mark = 4
 g.dist_goal_announced = true
 if start_magnet:
  g.chain = 2
  g.chain_time = 3.0
  var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  item.set_meta("kind","orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.dist_mark,g.new_best_announced,g.collected,roundi(g.magnet_time*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,499.9,false)
 var both := frame(g,499.9,true)
 var magnet := frame(g,480.0,true)
 print("SCORE BEST AND MAGNET START: solo=",solo," both=",both," magnet=",magnet)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["star.wav",-8] ],5,true,0,0] and both == [[ ["star.wav",-18], ["piece.wav",-8] ],5,true,1,300] and magnet == [[ ["star.wav",-18], ["piece.wav",-8] ],4,true,1,300] else 1)
