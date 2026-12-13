extends SceneTree
func _init(): call_deferred("run")
func frame(g, hit: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 for kind in (["orb","low"] if hit else ["orb"]):
  var item = g.box(Vector3.ONE, Vector3(0,0.8 if kind == "orb" else 0.0,-0.1), Color.WHITE)
  item.set_meta("kind",kind)
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 return [pitches,g.collected,g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var clear := frame(g,false)
 var hit := frame(g,true)
 print("TREAT AND HIT: solo=", clear, " hit=", hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if clear == [[[100,-8]],1,3] and hit == [[[100,-20],[100,-8]],1,2] else 1)
