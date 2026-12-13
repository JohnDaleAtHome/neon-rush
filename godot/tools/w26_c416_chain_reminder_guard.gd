extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.chain = 2
 g.chain_time = 1.005
 if hit: g.guard = 0.005
 g._process(0.01)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.hearts,roundi(g.chain_time * 100),roundi(g.guard*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false)
 var hit := frame(g,true)
 print("CHAIN REMINDER AND GUARD RELEASE: solo=",solo," hit=",hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["coin.wav",-26]],3,99,0] and hit == [[["powerdown.wav",-28]],3,99,0] else 1)
