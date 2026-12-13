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
 for setup in [[1.01,1.01],[0.99,0.99],[0.01,0.01]]:
  g.magnet_time = setup[0]
  g.chain_time = setup[1]
  g.chain = 2
  g._process(0.02)
  var notes: Array = []
  for p in g.audio_players: notes.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
  frames.append(notes)
  g.stop_audio()
 print("MAGNET TIME: entering, held, expiry=",frames)
 g.queue_free()
 await process_frame
 quit(0 if frames == [[["star.wav",-25]],[],[["powerdown.wav",-8]]] else 1)
