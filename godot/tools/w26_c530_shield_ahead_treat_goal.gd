extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, pickup: bool, goal: bool = true) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shield_time = 0.01 if timer_due else 10.0
 g.dist_mark = 2
 g.collected = 9 if goal else 3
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
 return [clips,shields,g.collected,g.treat_goal_announced]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,true,false)
 var both := frame(g,true,true)
 var milestone := frame(g,false,true)
 var ordinary := frame(g,true,true,false)
 print("SHIELD AHEAD AND TENTH TREAT: solo=",solo," both=",both," milestone=",milestone," ordinary=",ordinary)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["bell.wav",-26] ],1,9,false] and both == [[ ["coin.wav",-18], ["star.wav",-8] ],1,10,true] and milestone == [[ ["coin.wav",-18], ["star.wav",-8] ],0,10,true] and ordinary == [[ ["coin.wav",-8], ["bell.wav",-26] ],1,4,false] else 1)
