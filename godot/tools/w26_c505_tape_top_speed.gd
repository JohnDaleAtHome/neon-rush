extends SceneTree
func _init(): call_deferred("run")
func frame(g, mode_name: String, best: bool, cap: bool) -> Array:
 g.mode = mode_name
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.best_tape_dist = 480 if best else -1
 g.distance = 479.9
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.run_best_at_start = 0
 g.score = 100.0
 var top := 32.0 if mode_name == "normal" else 38.0
 g.speed = top - (0.001 if cap else 0.5)
 g.speed_mark = 26 if mode_name == "normal" else 32
 g._process(0.01)
 var cues: Array = []
 for p in g.audio_players: cues.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [cues,str(g.pickup_feedback) == "BEST DISTANCE!",roundi(g.speed * 100),g.pickup_feedback]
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
 print("TOP SPEED AND DISTANCE RECORD: normal=",normal," hard=",hard," cap=",cap," record=",record)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if normal == [[ ["whoosh.wav",-8], ["star.wav",-17] ],true,3200,"BEST DISTANCE!"] and hard == [[ ["whoosh.wav",-8], ["star.wav",-17] ],true,3800,"BEST DISTANCE!"] and cap == [[ ["whoosh.wav",-8] ],false,3200,"FASTER!"] and record == [[ ["star.wav",-8] ],true,3150,"BEST DISTANCE!"] else 1)
