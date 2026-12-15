extends SceneTree
func _init(): call_deferred("run")
func frame(g, shift: bool, gold_goal: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 g.dist_mark = 2
 g.collected = 10
 g.treat_goal_announced = true
 g.distance = 249.9 if gold_goal else 220.0
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.lane,g.run_goal]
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
 print("LANE SHIFT AND GOLD UNLOCK: solo=",solo," both=",both," progress=",progress)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["whoosh.wav",-28]],2,false] and both == [[["whoosh.wav",-34],["star.wav",-8]],2,true] and progress == [[["star.wav",-8]],1,true] else 1)
