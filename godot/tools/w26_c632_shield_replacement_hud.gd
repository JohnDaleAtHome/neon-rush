extends SceneTree
func _init(): call_deferred("run")
func frame(g, pickup: bool, impact: bool, later: bool = false) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shield = impact
 if impact:
  var block = g.box(Vector3.ONE,Vector3(0,0.4,-0.1),Color.WHITE)
  block.set_meta("kind","low")
  g.entities.append(block)
 if later: g._process(0.025)
 if pickup:
  var token = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  token.set_meta("kind","shield")
  g.entities.append(token)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.shield,g.hearts,g.status_label.text]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = false
 g.options.reduced_motion = true
 var equip := frame(g,true,false)
 var save := frame(g,false,true)
 var both := frame(g,true,true)
 var next := frame(g,true,true,true)
 print("SHIELD REPLACEMENT HUD: equip=",equip," save=",save," both=",both," next=",next)
 var ok := equip == [[],true,3,"SHIELD READY"] and save == [[],false,3,"SHIELD SAVED YOU"] and both == [[],true,3,"SHIELD SAVED YOU"] and next == [[],true,3,"SHIELD READY"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
