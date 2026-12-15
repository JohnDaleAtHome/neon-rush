extends SceneTree
func _init(): call_deferred("run")
func frame(g, already_shielded: bool, pickup: bool, record: bool = true) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 100
 g.score = 100.0 if record else 0.0
 g.best_tape_dist = 0
 g.distance = 499.9
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.shield = already_shielded
 if pickup:
  var item = g.box(Vector3.ONE, Vector3(0,0,-0.1), Color.WHITE)
  item.set_meta("kind", "shield")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.dist_mark,g.new_best_announced,g.shield,g.entities.size()]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false,false)
 var equip := frame(g,false,true)
 var spare := frame(g,true,true)
 var ordinary := frame(g,true,true,false)
 print("SCORE BEST AND SPARE SHIELD: solo=",solo," equip=",equip," spare=",spare," ordinary=",ordinary)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["star.wav",-8]],5,true,false,0] and equip == [[["star.wav",-17],["coin.wav",-8]],5,true,true,0] and spare == [[["star.wav",-8],["coin.wav",-28]],5,true,true,0] and ordinary == [[["star.wav",-8],["coin.wav",-28]],5,false,true,0] else 1)
