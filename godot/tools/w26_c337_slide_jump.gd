extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.input_action(2)
 g.stop_audio()
 g.slide_time = 0.01
 g.input_action(0)
 g.stop_audio()
 var frames: Array = []
 for i in range(3):
  g._process(0.02)
  var clips: Array = []
  for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
  frames.append([roundi(g.slide_time*100),clips])
  g.stop_audio()
 print("SLIDE RELEASE: ",frames)
 g.queue_free()
 await process_frame
 quit(0 if frames == [[0,[]],[0,[]],[0,[]]] else 1)
