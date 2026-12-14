extends SceneTree
func _init(): call_deferred("run")
func land(g, milestone: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.run_best_at_start = 100 if milestone else 0
 g.score = 100.0
 g.best_tape_dist = 0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.distance = 499.9 if milestone else 480.0
 g.height = 0.04
 g.velocity = -9.0
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips, roundi(g.height * 100), roundi(g.velocity * 100), g.hearts,g.dist_mark,g.new_best_announced]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := land(g,false)
 var hit := land(g,true)
 print("SCORE BEST LANDING MIX: solo=",solo," hit=",hit)
 var ok: bool = solo == [[["shield_absorb.wav",-21]],0,0,3,4,false] and hit == [[["star.wav",-8]],0,0,3,5,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
