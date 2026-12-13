extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 var frames: Array = []
 for setup in [[2,1.01],[2,0.99],[1,1.01],[2,0.01]]:
  g.chain = setup[0]
  g.chain_time = setup[1]
  g._process(0.02)
  var notes: Array = []
  for p in g.audio_players: notes.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
  frames.append(notes)
  g.stop_audio()
 print("CHAIN TIME: entering, held, one treat, expiry=",frames," chain=",g.chain)
 g.queue_free()
 await process_frame
 quit(0 if frames == [[["coin.wav",-26]],[],[],[["powerdown.wav",-18]]] else 1)
