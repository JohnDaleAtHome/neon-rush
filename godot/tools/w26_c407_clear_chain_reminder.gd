extends SceneTree
func _init(): call_deferred("run")
func frame(g, warn: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = 0.85
 var item = g.box(Vector3.ONE, Vector3(0,0.0,-1.0), Color.WHITE)
 item.set_meta("kind","ring")
 g.entities.append(item)
 if warn:
  g.chain = 2
  g.chain_time = 1.005
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 return [pitches,roundi(g.chain_time*100),g.jump_bonus]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var clear := frame(g,false)
 var hit := frame(g,true)
 print("CHAIN REMINDER AND CLEAR: solo=", clear, " hit=", hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if clear == [[[142,-8]],0,20] and hit == [[[142,-30],[162,-26]],99,20] else 1)
