extends SceneTree
func _init(): call_deferred("run")
func frame(g, spare: bool, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shield = true
 if spare:
  var token = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  token.set_meta("kind","shield")
  g.entities.append(token)
 g.dist_mark = 2
 g.chain = 2
 g.chain_time = 3.0
 if pickup:
  var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  item.set_meta("kind","orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.shield,g.entities.size(),g.collected,g.chain,roundi(g.magnet_time*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,true,false)
 var both := frame(g,true,true)
 var magnet := frame(g,false,true)
 print("SPARE SHIELD AND MAGNET START: solo=",solo," both=",both," magnet=",magnet)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["coin.wav",-20]],true,0,0,2,0] and both == [[["piece.wav",-8],["coin.wav",-28]],true,0,1,0,300] and magnet == [[["piece.wav",-8]],true,0,1,0,300] else 1)
