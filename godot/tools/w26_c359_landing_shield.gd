extends SceneTree
func _init(): call_deferred("run")
func land(g, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 if pickup:
  var item = g.box(Vector3.ONE, Vector3(0, 0.8, -0.1), Color.WHITE)
  item.set_meta("kind", "shield")
  g.entities.append(item)
 g.height = 0.04
 g.velocity = -9.0
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips, roundi(g.height * 100), roundi(g.velocity * 100), g.hearts,g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var solo := land(g,false)
 var hit := land(g,true)
 print("SHIELD EQUIP LANDING: solo=",solo," hit=",hit)
 var ok: bool = solo == [[["shield_absorb.wav",-21]],0,0,3,false] and hit == [[["coin.wav",-8]],0,0,3,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
