extends SceneTree
func _init(): call_deferred("run")
func frame(g, dodge: bool, jump: bool) -> Array:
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
 if dodge:
  var block = g.box(Vector3.ONE,Vector3(1.3,0.8,0.9),Color.WHITE)
  block.set_meta("kind","tall")
  block.set_meta("near_seen",true)
  g.entities.append(block)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.risk_bonus,roundi(g.height*100),g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var dodge := frame(g,true,false)
 var jump := frame(g,false,true)
 var both := frame(g,true,true)
 print("JUMP TAKEOFF AND NEAR MISS: dodge=",dodge," jump=",jump," both=",both)
 var ok := dodge == [[["coin.wav",-8]],15,0,3] and jump == [[["jump.wav",-8]],0,21,3] and both == [[["jump.wav",-8],["coin.wav",-17]],15,21,3]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
