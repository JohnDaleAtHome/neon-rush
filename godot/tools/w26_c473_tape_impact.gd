extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool, mark: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 480.0 if mark else -1.0
 g.collected = 8
 g.dist_goal_announced = true
 g.distance = 479.9
 g.dist_mark = 4
 if hit:
  var hazard = g.box(Vector3.ONE, Vector3(0,0,-0.1), Color.WHITE)
  hazard.set_meta("kind", "low")
  g.entities.append(hazard)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.dist_mark,g.pickup_feedback,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false,true)
 var hit := frame(g,true,true)
 var plain := frame(g,true,false)
 print("DISTANCE RECORD AND CONTACT: solo=",solo," hit=",hit," plain=",plain)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["star.wav",-8] ],4,"BEST DISTANCE!",3] and hit == [[ ["star.wav",-20], ["hurt.wav",-8] ],4,"-1 HEART - 2 LEFT",2] and plain == [[ ["hurt.wav",-8] ],4,"-1 HEART - 2 LEFT",2] else 1)
