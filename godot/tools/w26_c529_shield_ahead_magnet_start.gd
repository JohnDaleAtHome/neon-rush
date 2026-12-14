extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shield_time = 0.01 if timer_due else 10.0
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
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,g.collected,g.chain,roundi(g.magnet_time*100)]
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
 print("SHIELD AHEAD AND MAGNET START: solo=",solo," both=",both," magnet=",magnet)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["bell.wav",-26] ],1,0,2,0] and both == [[ ["piece.wav",-8] ],1,1,0,300] and magnet == [[ ["piece.wav",-8] ],0,1,0,300] else 1)
