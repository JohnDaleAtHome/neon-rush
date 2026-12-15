extends SceneTree
func _init(): call_deferred("run")
func frame(g, warning: bool, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.speed = 31.5
 g.shadow_gap = 6.01 if warning else 10.0
 g.shadow_warning_active = false
 g.speed_mark = 26
 g.dist_mark = 2
 g.shield = true
 if pickup:
  var item = g.box(Vector3.ONE, Vector3(0,0,-0.1), Color.WHITE)
  item.set_meta("kind", "shield")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.shadow_gap*1000),g.shadow_warning_active,g.shield,g.entities.size()]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var solo := frame(g,true,false)
 var held := frame(g,false,true)
 var spare := frame(g,true,true)
 print("SHADOW WARNING AND SPARE SHIELD: solo=",solo," held=",held," spare=",spare)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[["powerdown.wav",-8]],5983,true,true,0] and held == [[["coin.wav",-20]],9973,false,true,0] and spare == [[["coin.wav",-28],["powerdown.wav",-8]],5983,true,true,0] else 1)
