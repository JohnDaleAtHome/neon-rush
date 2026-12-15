extends SceneTree
func _init(): call_deferred("run")
func frame(g, mode_name: String, best: bool, cap: bool) -> Array:
 g.mode = mode_name
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.best_tape_dist = -1
 g.run_best_at_start = 0
 g.distance = 249.9 if best else 220.0
 g.dist_mark = 2
 g.score = 100.0
 var top := 32.0 if mode_name == "normal" else 38.0
 g.speed = top - (0.001 if cap else 0.5)
 g.speed_mark = 26 if mode_name == "normal" else 32
 g._process(0.01)
 var cues: Array = []
 for p in g.audio_players: cues.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [cues,g.dist_goal_announced,roundi(g.speed * 100),g.status_label.text]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.options.reduced_motion = true
 var normal := frame(g,"normal",true,true)
 var hard := frame(g,"hard",true,true)
 var cap := frame(g,"normal",false,true)
 var record := frame(g,"normal",true,false)
 g.options.sound = false
 var muted := frame(g,"normal",true,true)
 print("HUD AT TOP SPEED AND 250M: normal=",normal," hard=",hard," cap=",cap," record=",record," muted=",muted)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if normal == [[ ["star.wav",-17], ["whoosh.wav",-8] ],true,3200,"250M DONE - 10 TREATS TO GO"] and hard == [[ ["star.wav",-17], ["whoosh.wav",-8] ],true,3800,"250M DONE - 10 TREATS TO GO"] and cap == [[ ["whoosh.wav",-8] ],false,3200,"FASTER!"] and record == [[ ["star.wav",-8] ],true,3150,"250M DONE - 10 TREATS TO GO"] and muted == [[],true,3200,"250M DONE - 10 TREATS TO GO"] else 1)
