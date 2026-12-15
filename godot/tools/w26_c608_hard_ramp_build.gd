extends SceneTree
func _init(): call_deferred("run")
func frame(g, mark: int, speed0: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = speed0
 g.speed_mark = mark
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db),roundi(p.pitch_scale*100)])
 return [clips,roundi(g.speed*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "hard"
 g.options.sound = true
 var r20 := frame(g,0,19.999)
 var r26 := frame(g,20,25.999)
 var r32 := frame(g,26,31.999)
 var top := frame(g,32,37.999)
 print("HARD RAMP BUILD: r20=",r20," r26=",r26," r32=",r32," top=",top)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if r20 == [[["whoosh.wav",-14,100]],2001] and r26 == [[["whoosh.wav",-11,113]],2601] and r32 == [[["whoosh.wav",-11,128]],3201] and top == [[["whoosh.wav",-8,128]],3800] else 1)
