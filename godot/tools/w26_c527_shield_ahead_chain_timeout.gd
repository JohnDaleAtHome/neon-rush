extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, timer: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shield_time = 0.01 if timer_due else 10.0
 g.chain = 2 if timer > 0.0 else 0
 g.chain_time = timer
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,g.chain,roundi(g.chain_time*1000)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var ahead := frame(g,true,0.0)
 var timeout := frame(g,false,0.005)
 var both := frame(g,true,0.005)
 var active := frame(g,true,2.0)
 print("SHIELD AHEAD AND CHAIN TIMEOUT: ahead=",ahead," timeout=",timeout," both=",both," active=",active)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ahead == [[ ["bell.wav",-26] ],1,0,0] and timeout == [[ ["powerdown.wav",-18] ],0,0,0] and both == [[ ["powerdown.wav",-18] ],1,0,0] and active == [[ ["bell.wav",-26] ],1,2,1975] else 1)
