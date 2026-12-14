extends SceneTree
func _init(): call_deferred("run")
func frame(g, timer_due: bool, buffered: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shield_time = 0.01 if timer_due else 10.0
 g.dist_mark = 2
 g.speed = 31.5
 if buffered:
  g.height = 0.04
  g.velocity = -9.0
  g.jump_buffer = 0.10
 g.speed_mark = 26
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,roundi(g.height*100),roundi(g.velocity*100),g.hearts]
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
 print("SHIELD AHEAD AND BUFFERED JUMP: solo=",solo," both=",both," progress=",progress)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["bell.wav",-26] ],1,0,0,3] and both == [[ ["jump.wav",-8] ],1,0,900,3] and progress == [[ ["jump.wav",-8] ],0,0,900,3] else 1)
