extends SceneTree
func _init(): call_deferred("run")
func frame(g, chain_loss: bool, magnet: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = 22.999
 g.speed_mark = 20
 g.magnet_time = magnet
 if chain_loss:
  g.chain = 2
  g.chain_time = 0.0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "easy"
 g.options.sound = true
 var solo := frame(g,false,0.0)
 var loss := frame(g,true,0.0)
 var faded := frame(g,false,0.01)
 print("TOP SPEED TEXT: solo=",solo," loss=",loss," faded=",faded)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-8]],2300,"TOP SPEED!"] and loss == [[["whoosh.wav",-24],["powerdown.wav",-18]],2300,"SO CLOSE! CHAIN LOST"] and faded == [[["whoosh.wav",-17],["powerdown.wav",-8]],2300,"MAGNET FADED"] else 1)
