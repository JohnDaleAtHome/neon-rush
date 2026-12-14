extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool, shift: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.collected = 8
 g.dist_goal_announced = true
 g.speed = 31.5
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 g.speed_mark = 26
 g.shield = true
 g.dist_mark = 4
 if hit:
  var hazard = g.box(Vector3.ONE, Vector3(0,0,-0.1), Color.WHITE)
  hazard.set_meta("kind", "low")
  g.entities.append(hazard)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.lane,g.shield,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := frame(g,false,true)
 var hit := frame(g,true,true)
 var plain := frame(g,true,false)
 print("LANE SHIFT AND SHIELD CONTACT: solo=",solo," hit=",hit," plain=",plain)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["whoosh.wav",-28] ],2,true,3] and hit == [[ ["whoosh.wav",-34], ["shield_absorb.wav",-8] ],2,false,3] and plain == [[ ["shield_absorb.wav",-8] ],1,false,3] else 1)
