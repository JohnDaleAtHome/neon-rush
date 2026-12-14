extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, magnet: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shield_time = 0.01 if timer_due else 10.0
 g.magnet_time = magnet
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,roundi(g.magnet_time*1000)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var ahead := frame(g,true,0.0)
 var reminder := frame(g,false,1.005)
 var both := frame(g,true,1.005)
 var active := frame(g,true,2.0)
 print("SHIELD AHEAD AND MAGNET REMINDER: ahead=",ahead," reminder=",reminder," both=",both," active=",active)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ahead == [[ ["bell.wav",-26] ],1,0] and reminder == [[ ["star.wav",-25] ],0,980] and both == [[ ["star.wav",-25] ],1,980] and active == [[ ["bell.wav",-26] ],1,1975] else 1)
