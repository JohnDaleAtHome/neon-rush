extends SceneTree
func _init(): call_deferred("run")
func frame(g, cap: bool, count: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = 31.999 if cap else 30.0
 g.speed_mark = 26
 g.magnet_time = 2.0
 for i in range(count):
  var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  item.set_meta("kind","orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db),roundi(p.pitch_scale*100)])
 return [clips,roundi(g.speed*100),g.collected,g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var both := frame(g,true,3)
 var solo := frame(g,false,3)
 var ordinary := frame(g,true,1)
 print("TOP SPEED AND TREAT SHOWER: both=",both," solo=",solo," ordinary=",ordinary)
 var ok: bool = both == [[["whoosh.wav",-17,128],["coin.wav",-8,140]],3200,3,"TREAT SHOWER!"] and solo == [[["coin.wav",-8,140]],3001,3,"TREAT SHOWER!"] and ordinary == [[["whoosh.wav",-8,128],["coin.wav",-18,100]],3200,1,"FASTER!"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
