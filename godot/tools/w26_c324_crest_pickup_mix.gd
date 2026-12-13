extends SceneTree
func _init(): call_deferred("run")
func crest(g, pickup: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(13): g._process(0.025)
 g.stop_audio()
 if pickup:
  var treat = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
  treat.set_meta("kind", "orb")
  g.entities.append(treat)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, g.collected, roundi(g.height*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := crest(g,false)
 var shared := crest(g,true)
 print("CREST MIX: solo=",solo," with treat=",shared)
 var ok: bool = solo[0] == ["star.wav"] and shared[0] == ["coin.wav"] and solo[1] == 0 and shared[1] == 1 and solo[2] == shared[2]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
