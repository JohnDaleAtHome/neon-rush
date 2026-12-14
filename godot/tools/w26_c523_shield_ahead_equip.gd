extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, equip: bool, muted: bool) -> Array:
 g.options.sound = not muted
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shield_time = 0.01 if timer_due else 10.0
 if equip:
  var item = g.box(Vector3.ONE,Vector3(0,0,-0.1),Color.WHITE)
  item.set_meta("kind","shield")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var ahead := frame(g,true,false,false)
 var equip := frame(g,false,true,false)
 var both := frame(g,true,true,false)
 var muted := frame(g,true,true,true)
 print("SHIELD AHEAD AND EQUIP: ahead=",ahead," equip=",equip," both=",both," muted=",muted)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ahead == [[ ["bell.wav",-26] ],1,false] and equip == [[ ["coin.wav",-8] ],0,true] and both == [[ ["coin.wav",-8] ],1,true] and muted == [[],1,true] else 1)
