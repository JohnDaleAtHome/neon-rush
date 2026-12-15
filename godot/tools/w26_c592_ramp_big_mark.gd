extends SceneTree
func _init(): call_deferred("run")
func frame(g, ramp: int, milestone: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 499.9 if milestone else 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = float(ramp) - 0.001 if ramp > 0 else 19.5
 g.speed_mark = 20 if ramp == 26 else 0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.dist_mark]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,20,false)
 var early := frame(g,20,true)
 var middle := frame(g,26,true)
 var mark := frame(g,0,true)
 print("SPEED RAMPS AND 500M: solo=",solo," early=",early," middle=",middle," mark=",mark)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-14]],2001,4] and early == [[["star.wav",-8],["whoosh.wav",-20]],2001,5] and middle == [[["star.wav",-8],["whoosh.wav",-20]],2601,5] and mark == [[["star.wav",-8]],1951,5] else 1)
