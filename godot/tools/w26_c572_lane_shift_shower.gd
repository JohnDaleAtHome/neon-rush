extends SceneTree
func _init(): call_deferred("run")
func frame(g, shift: bool, count: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 g.magnet_time = 2.0
 for i in range(count):
  var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  item.set_meta("kind","orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db),roundi(p.pitch_scale*100)])
 return [clips,g.lane,g.collected,g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var both := frame(g,true,3)
 var solo := frame(g,false,3)
 var ordinary := frame(g,true,1)
 print("LANE SHIFT AND TREAT SHOWER: both=",both," solo=",solo," ordinary=",ordinary)
 var ok: bool = both == [[["whoosh.wav",-34,122],["coin.wav",-8,140]],2,3,"TREAT SHOWER!"] and solo == [[["coin.wav",-8,140]],1,3,"TREAT SHOWER!"] and ordinary == [[["whoosh.wav",-28,122],["coin.wav",-8,100]],2,1,""]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
