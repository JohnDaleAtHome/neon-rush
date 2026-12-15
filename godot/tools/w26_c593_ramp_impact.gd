extends SceneTree
func _init(): call_deferred("run")
func frame(g, shielded: bool, ramp: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = float(ramp) - 0.001 if ramp > 0 else 19.5
 g.speed_mark = 20 if ramp == 26 else 0
 g.shield = shielded
 var block = g.box(Vector3.ONE,Vector3(0,0.4,-0.1),Color.WHITE)
 block.set_meta("kind","low")
 g.entities.append(block)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.shield,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var saved := frame(g,true,20)
 var lost := frame(g,false,20)
 var mid_saved := frame(g,true,26)
 print("RAMP AND IMPACT: saved=",saved," lost=",lost," mid_saved=",mid_saved)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if saved == [[["whoosh.wav",-20],["shield_absorb.wav",-8]],2001,false,3] and lost == [[["hurt.wav",-8]],2001,false,3] and mid_saved == [[["whoosh.wav",-20],["shield_absorb.wav",-8]],2601,false,3] else 1)
