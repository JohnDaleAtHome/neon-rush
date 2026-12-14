extends SceneTree
func _init(): call_deferred("run")
func frame(g, milestone: bool, dodge: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.speed = 31.999 if milestone else 31.5
 g.speed_mark = 26
 g.dist_mark = 2
 if dodge:
  for side in [-1,1]:
   var hazard = g.box(Vector3.ONE, Vector3(side * 1.4, 0, 1.2), Color.WHITE)
   hazard.set_meta("kind", "tall")
   hazard.set_meta("near_seen", true)
   g.entities.append(hazard)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.risk_bonus,g.near_miss_streak]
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
 print("TOP SPEED AND DODGE: distance=",distance," both=",both," dodge=",dodge)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if distance == [[ ["whoosh.wav",-8] ],3200,0,0] and both == [[ ["whoosh.wav",-8], ["coin.wav",-17] ],3200,30,2] and dodge == [[ ["coin.wav",-8] ],3151,30,2] else 1)
