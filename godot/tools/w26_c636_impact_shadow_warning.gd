extends SceneTree
func _init(): call_deferred("run")
func frame(g, gap: float, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shadow_gap = gap
 if hit:
  var block = g.box(Vector3.ONE,Vector3(0,0.4,-0.1),Color.WHITE)
  block.set_meta("kind","low")
  g.entities.append(block)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 var first: Array = clips.duplicate()
 if g.shadow_gap > 2.5: g._process(0.025)
 return [first,g.hearts,g.hud.text.contains("TOO CLOSE!"),g.audio_players.size()]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 g.options.reduced_motion = true
 var danger := frame(g,6.01,false)
 var hit := frame(g,12.0,true)
 var both := frame(g,10.0,true)
 print("SHADOW WARNING AFTER IMPACT: danger=",danger," hit=",hit," both=",both)
 var ok := danger == [[["powerdown.wav",-8]],3,true,1] and hit == [[["hurt.wav",-8]],2,false,1] and both == [[["hurt.wav",-8],["powerdown.wav",-17]],2,true,2]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
