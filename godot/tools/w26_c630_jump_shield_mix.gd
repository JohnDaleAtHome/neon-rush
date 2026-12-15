extends SceneTree
func _init(): call_deferred("run")
func frame(g, treat: bool, jump: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = 19.5
 if jump: g.input_action(0)
 if treat:
  var item = g.box(Vector3.ONE, Vector3(0,0.5,-0.1), Color.WHITE)
  item.set_meta("kind", "shield")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.height*100),g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,false,true)
 var both := frame(g,true,true)
 var pickup := frame(g,true,false)
 print("JUMP TAKEOFF AND SHIELD EQUIP: solo=",solo," both=",both," pickup=",pickup)
 var ok := solo == [[["jump.wav",-8]],21,false] and both == [[["jump.wav",-8],["coin.wav",-17]],21,true] and pickup == [[["coin.wav",-8]],0,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
