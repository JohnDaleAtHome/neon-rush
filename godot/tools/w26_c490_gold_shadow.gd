extends SceneTree
func _init(): call_deferred("run")
func frame(g, near: bool, already_warned: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 249.9
 g.collected = 10
 g.dist_mark = 2
 if near: g.shadow_gap = 4.5
 g.shadow_warning_active = already_warned
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.run_goal,g.shadow_warning_active]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,false,false)
 var warn := frame(g,true,false)
 var steady := frame(g,true,true)
 print("GOLD UNLOCK AND SHADOW: solo=",solo," warn=",warn," steady=",steady)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[ ["star.wav",-8] ],true,false] and warn == [[ ["star.wav",-17], ["powerdown.wav",-8] ],true,true] and steady == [[ ["star.wav",-8] ],true,true] else 1)
