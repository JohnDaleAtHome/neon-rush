extends SceneTree
func _init(): call_deferred("run")
func stand(g, pickup: bool, ending: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.input_action(2)
 g.stop_audio()
 g.slide_time = 0.01 if ending else 0.2
 if pickup:
  var item = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
  item.set_meta("kind", "shield")
  g.entities.append(item)
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips, roundi(g.slide_time * 100), g.hearts,g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var solo := stand(g,false,true)
 var shared := stand(g,true,true)
 var during := stand(g,true,false)
 print("SHIELD RELEASE: solo=",solo," shared=",shared," during=",during)
 var ok: bool = solo == [[["whoosh.wav",-30]],0,3,false] and shared == [[["coin.wav",-8]],0,3,true] and during == [[["coin.wav",-8]],18,3,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
