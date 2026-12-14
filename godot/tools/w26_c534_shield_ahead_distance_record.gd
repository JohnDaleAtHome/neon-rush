extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, cross_tape: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 480.0
 g.shield_time = 0.01 if timer_due else 10.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.distance = 479.9 if cross_tape else 470.0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,roundi(g.best_tape_dist)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,true,false)
 var both := frame(g,true,true)
 var progress := frame(g,false,true)
 print("SHIELD AHEAD AND DISTANCE RECORD: solo=",solo," both=",both," progress=",progress)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["bell.wav",-26] ],1,480] and both == [[ ["star.wav",-8] ],1,-1] and progress == [[ ["star.wav",-8] ],0,-1] else 1)
