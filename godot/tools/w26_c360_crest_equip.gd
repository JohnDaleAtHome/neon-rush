extends SceneTree
func _init(): call_deferred("run")
func crest(g, pickup: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.input_action(0)
 for i in range(13): g._process(0.025)
 g.stop_audio()
 if pickup:
  var ring = g.box(Vector3.ONE, Vector3(0, 1.0, -0.1), Color.WHITE)
  ring.set_meta("kind", "shield")
  g.entities.append(ring)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, g.shield, roundi(g.height*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var solo := crest(g,false)
 var shared := crest(g,true)
 print("CREST SHIELD EQUIP: solo=",solo," with equip=",shared)
 var ok: bool = solo[0] == ["star.wav"] and shared[0] == ["coin.wav"] and not solo[1] and shared[1] and solo[2] == shared[2]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
