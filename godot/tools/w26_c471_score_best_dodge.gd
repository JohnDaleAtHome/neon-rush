extends SceneTree
func _init(): call_deferred("run")
func frame(g, milestone: bool, dodge: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 100 if milestone else 0
 g.score = 100.0
 g.best_tape_dist = 0
 g.distance = 499.9 if milestone else 480.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 if dodge:
  for side in [-1,1]:
   var hazard = g.box(Vector3.ONE, Vector3(side * 1.4, 0, 1.2), Color.WHITE)
   hazard.set_meta("kind", "tall")
   hazard.set_meta("near_seen", true)
   g.entities.append(hazard)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips,g.dist_mark,g.new_best_announced,g.risk_bonus,g.near_miss_streak]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var distance := frame(g,true,false)
 var both := frame(g,true,true)
 var dodge := frame(g,false,true)
 print("SCORE BEST AND DODGE: distance=",distance," both=",both," dodge=",dodge)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if distance == [[ ["star.wav",-8] ],5,true,0,0] and both == [[ ["star.wav",-8], ["coin.wav",-17] ],5,true,30,2] and dodge == [[ ["coin.wav",-8] ],4,false,30,2] else 1)
