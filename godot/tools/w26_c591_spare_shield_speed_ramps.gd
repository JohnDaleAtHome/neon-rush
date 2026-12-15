extends SceneTree
func _init(): call_deferred("run")
func frame(g, already_shielded: bool, pickup: bool, ramp: int = 20) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.speed = float(ramp) - 0.001 if ramp > 0 else 19.5
 g.speed_mark = 20 if ramp == 26 else 0
 g.dist_mark = 2
 g.shield = already_shielded
 if pickup:
  var item = g.box(Vector3.ONE, Vector3(0,0,-0.1), Color.WHITE)
  item.set_meta("kind", "shield")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,false,false)
 var equip := frame(g,false,true)
 var spare := frame(g,true,true)
 var ordinary := frame(g,true,true,0)
 var middle := frame(g,true,true,26)
 print("SPEED RAMPS AND SPARE SHIELD: solo=",solo," equip=",equip," spare=",spare," ordinary=",ordinary," middle=",middle)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-14]],2001,false] and equip == [[["whoosh.wav",-14],["coin.wav",-8]],2001,true] and spare == [[["whoosh.wav",-14],["coin.wav",-28]],2001,true] and ordinary == [[["coin.wav",-20]],1951,true] and middle == [[["whoosh.wav",-11],["coin.wav",-28]],2601,true] else 1)
