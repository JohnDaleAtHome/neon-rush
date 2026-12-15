extends SceneTree
func _init(): call_deferred("run")
func frame(g, shift: bool, ramp: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 g.dist_mark = 2
 g.speed = float(ramp) - 0.001 if ramp > 0 else 19.5
 g.speed_mark = 20 if ramp == 26 else 0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.lane,roundi(g.speed*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,true,0)
 var both := frame(g,true,20)
 var progress := frame(g,false,20)
 var mid := frame(g,true,26)
 var mid_solo := frame(g,false,26)
 print("LANE SHIFT AND SPEED RAMPS: solo=",solo," early=",both," early_solo=",progress," mid=",mid," mid_solo=",mid_solo)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-28]],2,1951] and both == [[["whoosh.wav",-34],["whoosh.wav",-14]],2,2001] and progress == [[["whoosh.wav",-14]],1,2001] and mid == [[["whoosh.wav",-34],["whoosh.wav",-11]],2,2601] and mid_solo == [[["whoosh.wav",-11]],1,2601] else 1)
