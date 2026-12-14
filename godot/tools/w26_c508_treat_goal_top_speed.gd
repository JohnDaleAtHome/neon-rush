extends SceneTree
func _init(): call_deferred("run")
func frame(g, mode_name: String, best: bool, cap: bool) -> Array:
 g.mode = mode_name
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.best_tape_dist = -1
 g.run_best_at_start = 0
 if best:
  g.collected = 9
  var item = g.box(Vector3.ONE, Vector3(0,0.8,-0.1), Color.WHITE)
  item.set_meta("kind", "orb")
  g.entities.append(item)
 g.score = 100.0
 var top := 32.0 if mode_name == "normal" else 38.0
 g.speed = top - (0.001 if cap else 0.5)
 g.speed_mark = 26 if mode_name == "normal" else 32
 g._process(0.01)
 var cues: Array = []
 for p in g.audio_players: cues.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [cues,g.treat_goal_announced,roundi(g.speed * 100),g.collected]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 var normal := frame(g,"normal",true,true)
 var hard := frame(g,"hard",true,true)
 var cap := frame(g,"normal",false,true)
 var record := frame(g,"normal",true,false)
 print("TOP SPEED AND TENTH TREAT: normal=",normal," hard=",hard," cap=",cap," record=",record)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if normal == [[["whoosh.wav",-8],["coin.wav",-18],["star.wav",-17]],true,3200,10] and hard == [[["whoosh.wav",-8],["coin.wav",-18],["star.wav",-17]],true,3800,10] and cap == [[["whoosh.wav",-8]],false,3200,0] and record == [[["coin.wav",-18],["star.wav",-8]],true,3150,10] else 1)
