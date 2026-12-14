extends SceneTree
func _init(): call_deferred("run")
func clips(g) -> Array:
 var out: Array = []
 for p in g.audio_players: out.append([p.stream.resource_path.get_file(),roundi(p.pitch_scale * 100)])
 return out
func frame(g, start_distance: float, start_treats: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = start_distance
 g.dist_mark = 2
 g.collected = start_treats
 var item = g.box(Vector3.ONE, Vector3(0,0.8,-0.1), Color.WHITE)
 item.set_meta("kind", "orb")
 g.entities.append(item)
 g._process(0.025)
 var first := clips(g)
 g.stop_audio()
 g._process(0.025)
 return [first, clips(g),g.collected,g.run_goal]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var progress := frame(g,249.9,8)
 var simultaneous := frame(g,249.9,9)
 var treat_first := frame(g,220,9)
 print("GOLD LEGS: progress=",progress," simultaneous=",simultaneous," treat_first=",treat_first)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if progress == [[ ["star.wav",84], ["coin.wav",100] ],[],9,false] and simultaneous == [[ ["coin.wav",100] ],[ ["star.wav",100] ],10,true] and treat_first == [[ ["coin.wav",100], ["star.wav",84] ],[],10,false] else 1)
