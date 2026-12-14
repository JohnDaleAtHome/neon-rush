extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool, treats: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.collected = treats
 g.distance = 249.9
 g.dist_mark = 2
 if hit:
  var hazard = g.box(Vector3.ONE, Vector3(0,0,-0.1), Color.WHITE)
  hazard.set_meta("kind", "low")
  g.entities.append(hazard)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.dist_goal_announced,g.run_goal,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false,8)
 var hit := frame(g,true,8)
 var full := frame(g,true,10)
 var full_solo := frame(g,false,10)
 print("GOLD UNLOCK AND CONTACT: solo=",solo," hit=",hit," full=",full," full_solo=",full_solo)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["star.wav",-8] ],true,false,3] and hit == [[ ["star.wav",-20], ["hurt.wav",-8] ],true,false,2] and full == [[ ["star.wav",-20], ["hurt.wav",-8] ],true,true,2] and full_solo == [[["star.wav",-8]],true,true,3] else 1)
