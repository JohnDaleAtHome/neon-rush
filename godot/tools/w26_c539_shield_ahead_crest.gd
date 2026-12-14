extends SceneTree
func _init(): call_deferred("run")
func crest(g, timer_due: bool, jump: bool) -> Array:
 g.start_level()
 g.spawn_time = 999
 if jump:
  g.input_action(0)
  for i in range(13): g._process(0.025)
 g.stop_audio()
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.dist_mark = 2
 g.speed = 31.5
 g.shield_time = 0.01 if timer_due else 10.0
 g.speed_mark = 26
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [clips,shields,roundi(g.height*100),g.apex_done]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var solo := crest(g,true,false)
 var standalone := crest(g,false,true)
 var shared := crest(g,true,true)
 print("SHIELD AHEAD AND CREST: solo=",solo," both=",shared," crest=",standalone)
 var ok: bool = solo == [[["bell.wav",-26]],1,0,true] and standalone == [[["star.wav",-30]],0,144,true] and shared == [[["bell.wav",-26]],1,144,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
