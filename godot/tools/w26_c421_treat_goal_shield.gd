extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.collected = 9
 var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
 item.set_meta("kind","orb")
 g.entities.append(item)
 if hit:
  var hazard = g.box(Vector3.ONE,Vector3(0,0,-0.1),Color.WHITE)
  hazard.set_meta("kind","shield")
  g.entities.append(hazard)
 g._process(0.01)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.collected,g.treat_goal_announced,g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false)
 var hit := frame(g,true)
 print("TENTH TREAT AND SHIELD: solo=",solo," hit=",hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["coin.wav",-18],["star.wav",-8]],10,true,false] and hit == [[["coin.wav",-18],["star.wav",-17],["coin.wav",-8]],10,true,true] else 1)
