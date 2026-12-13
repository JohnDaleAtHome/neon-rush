extends SceneTree
func _init(): call_deferred("run")
func frame(g, treated: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 for kind in (["orb","shield"] if treated else ["shield"]):
  var item = g.box(Vector3.ONE, Vector3(0,0.8,-0.1), Color.WHITE)
  item.set_meta("kind",kind)
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 return [pitches,g.collected,g.shield]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var clear := frame(g,false)
 var hit := frame(g,true)
 print("TREAT AND SHIELD: solo=", clear, " hit=", hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if clear == [[[72,-8]],0,true] and hit == [[[100,-17],[72,-8]],1,true] else 1)
