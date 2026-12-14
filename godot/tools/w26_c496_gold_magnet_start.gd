extends SceneTree
func _init(): call_deferred("run")
func frame(g, distance_start: float, start_magnet: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = distance_start
 g.collected = 10
 g.treat_goal_announced = true
 g.dist_mark = 2
 if start_magnet:
  g.chain = 2
  g.chain_time = 3.0
  var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  item.set_meta("kind","orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.run_goal,g.collected,roundi(g.magnet_time*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,249.9,false)
 var both := frame(g,249.9,true)
 var magnet := frame(g,220.0,true)
 print("GOLD UNLOCK AND MAGNET START: solo=",solo," both=",both," magnet=",magnet)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["star.wav",-8] ],true,10,0] and both == [[ ["star.wav",-18], ["piece.wav",-8] ],true,11,300] and magnet == [[ ["piece.wav",-8] ],false,11,300] else 1)
