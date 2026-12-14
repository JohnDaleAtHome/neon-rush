extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, repeat_chain: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shield_time = 0.01 if timer_due else 10.0
 g.chain = 2 if repeat_chain else 0
 g.magnet_time = 2.0
 g.chain_time = 2.0
 var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
 item.set_meta("kind","orb")
 g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db),roundi(p.pitch_scale*100)])
 var shields := 0
 for entity in g.entities:
  if entity.get_meta("kind") == "shield": shields += 1
 return [clips,shields,g.collected,g.chain,g.chain_bonus,roundi(g.magnet_time*1000)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var both := frame(g,true,true)
 var solo := frame(g,false,true)
 var ordinary := frame(g,true,false)
 print("SHIELD AHEAD AND REPEAT CHAIN: both=",both," solo=",solo," ordinary=",ordinary)
 var ok: bool = both == [[["coin.wav",-8,128]],1,1,0,25,1975] and solo == [[["coin.wav",-8,128]],0,1,0,25,1975] and ordinary == [[["coin.wav",-8,100],["bell.wav",-26,172]],1,1,1,0,1975]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
