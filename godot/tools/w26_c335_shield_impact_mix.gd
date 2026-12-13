extends SceneTree
func _init(): call_deferred("run")
func take(g, hazard: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var token = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
 token.set_meta("kind","shield")
 g.entities.append(token)
 if hazard:
  var block = g.box(Vector3.ONE,Vector3(0,0.4,-0.1),Color.WHITE)
  block.set_meta("kind","low")
  g.entities.append(block)
 g._process(0.01)
 var notes: Array[String] = []
 for p in g.audio_players: notes.append(p.stream.resource_path.get_file())
 return [notes,g.shield,g.hearts,g.running,g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := take(g,false)
 var saved := take(g,true)
 print("SHIELD FRAME: solo=",solo," saved=",saved)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [["coin.wav"],true,3,true,""] and saved == [["shield_absorb.wav"],false,3,true,"SHIELD SAVED YOU"] else 1)
