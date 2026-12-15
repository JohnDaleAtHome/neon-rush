extends SceneTree
func _init(): call_deferred("run")
func frame(g, magnet: float, ramp: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = float(ramp) - 0.001 if ramp > 0 else 19.5
 g.speed_mark = 20 if ramp == 26 else 0
 g.magnet_time = magnet
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,0.0,20)
 var early := frame(g,0.01,20)
 var faded := frame(g,0.01,0)
 print("RAMP TEXT AND MAGNET FADED: solo=",solo," early=",early," faded=",faded)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-14]],2001,"FASTER!"] and early == [[["whoosh.wav",-17],["powerdown.wav",-8]],2001,"MAGNET FADED"] and faded == [[["powerdown.wav",-8]],1951,"MAGNET FADED"] else 1)
