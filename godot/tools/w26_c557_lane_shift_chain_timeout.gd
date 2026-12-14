extends SceneTree
func _init(): call_deferred("run")
func frame(g, timeout_due: bool, shift: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.chain = 2
 g.chain_time = 0.005 if timeout_due else 2.0
 g.dist_mark = 2
 g.speed = 31.5
 g.player.position.x = 0.0
 if shift: g.input_action(1)
 g.speed_mark = 26
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.chain_time*1000),g.lane,roundi(g.player.position.x*100),g.hearts]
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
 print("LANE SHIFT AND CHAIN TIMEOUT: solo=",solo," both=",both," progress=",progress)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["powerdown.wav",-18]],0,1,0,3] and both == [[["whoosh.wav",-34],["powerdown.wav",-18]],0,2,53,3] and progress == [[["whoosh.wav",-28]],1980,2,53,3] else 1)
