extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.chain = 2
 g.chain_time = 3.0
 if hit: g.shadow_gap = 4.5
 var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
 item.set_meta("kind","orb")
 g.entities.append(item)
 g._process(0.01)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.chain_bonus,g.collected,g.shadow_warning_active,roundi(g.magnet_time * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false)
 var hit := frame(g,true)
 print("MAGNET AND SHADOW: solo=",solo," hit=",hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["piece.wav",-8]],25,1,false,300] and hit == [[["piece.wav",-17],["powerdown.wav",-8]],25,1,true,300] else 1)
