extends SceneTree
func _init(): call_deferred("run")
func frame(g, ring: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = 0.85
 for kind in (["shield","ring"] if ring else ["shield"]):
  var item = g.box(Vector3.ONE, Vector3(0,0.8 if kind == "shield" else 0.0,-0.1 if kind == "shield" else -1.0), Color.WHITE)
  item.set_meta("kind",kind)
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 return [pitches,g.shield,g.jump_bonus]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 var clear := frame(g,false)
 var hit := frame(g,true)
 print("SHIELD AND CLEAR: solo=", clear, " hit=", hit)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if clear == [[[72,-8]],true,0] and hit == [[[72,-8],[142,-17]],true,20] else 1)
