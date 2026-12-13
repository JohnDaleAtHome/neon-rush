extends SceneTree
func _init(): call_deferred("run")
func frame(g, hazard: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.guard = 0.01
 if hazard:
  var block = g.box(Vector3.ONE,Vector3(0,0.4,-0.1),Color.WHITE)
  block.set_meta("kind","low")
  g.entities.append(block)
 g._process(0.02)
 var notes: Array[String] = []
 for p in g.audio_players: notes.append(p.stream.resource_path.get_file())
 return [notes,roundi(g.guard*100),g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var end := frame(g,false)
 var hit := frame(g,true)
 print("GUARD RELEASE: end=",end," hit=",hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if end == [["powerdown.wav"],0,3] and hit == [["hurt.wav"],120,2] else 1)
