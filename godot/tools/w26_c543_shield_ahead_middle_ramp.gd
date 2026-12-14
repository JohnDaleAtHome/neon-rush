extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, hit_cap: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shield_time = 0.01 if timer_due else 10.0
 g.dist_mark = 2
 g.speed = 25.999 if hit_cap else 25.5
 g.speed_mark = 20
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,roundi(g.speed*100)]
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
 print("SHIELD AHEAD AND MIDDLE SPEED RAMP: solo=",solo," both=",both," progress=",progress)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["bell.wav",-26] ],1,2551] and both == [[ ["whoosh.wav",-11] ],1,2601] and progress == [[ ["whoosh.wav",-11] ],0,2601] else 1)
