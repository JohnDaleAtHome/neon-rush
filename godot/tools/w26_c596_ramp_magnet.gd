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
 return [clips,roundi(g.speed*100),roundi(g.magnet_time*100),g.pickup_feedback]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,0.0,20)
 var expired := frame(g,0.01,20)
 var warning := frame(g,1.0,20)
 var mid_warning := frame(g,1.0,26)
 print("RAMP AND MAGNET: solo=",solo," expired=",expired," warning=",warning," mid_warning=",mid_warning)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-14]],2001,0,"FASTER!"] and expired == [[["whoosh.wav",-17],["powerdown.wav",-8]],2001,0,"MAGNET FADED"] and warning == [[["whoosh.wav",-30],["star.wav",-25]],2001,98,"FASTER!"] and mid_warning == [[["whoosh.wav",-30],["star.wav",-25]],2601,98,"FASTER!"] else 1)
