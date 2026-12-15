extends SceneTree
func _init(): call_deferred("run")
func frame(g, danger: bool, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.shadow_gap = 6.01 if danger else 10.0
 if hit:
  g.shield = true
  var block = g.box(Vector3.ONE,Vector3(0,0.4,-0.1),Color.WHITE)
  block.set_meta("kind","low")
  g.entities.append(block)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.hearts,g.hud.text.contains("TOO CLOSE!")]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 g.options.reduced_motion = true
 var danger := frame(g,true,false)
 var hit := frame(g,false,true)
 var both := frame(g,true,true)
 print("SHADOW WARNING AND IMPACT: danger=",danger," hit=",hit," both=",both)
 var ok := danger == [[["powerdown.wav",-8]],3,true] and hit == [[["shield_absorb.wav",-8]],3,false] and both == [[["shield_absorb.wav",-8],["powerdown.wav",-17]],3,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
