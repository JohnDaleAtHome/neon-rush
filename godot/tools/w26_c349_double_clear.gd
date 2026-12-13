extends SceneTree
func _init(): call_deferred("run")
func frame(g, kinds: Array) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.height = 1.0
 for kind in kinds:
  var item = g.box(Vector3.ONE, Vector3(0,0.3,1.2 if kind == "low" else -1.0), Color.WHITE)
  item.set_meta("kind",kind)
  if kind == "low": item.set_meta("jump_clear",true)
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array[int] = []
 for p in g.audio_players: pitches.append(roundi(100*p.pitch_scale))
 return [pitches,g.jump_bonus]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var low := frame(g,["low"])
 var ring := frame(g,["ring"])
 var both := frame(g,["low","ring"])
 var reverse := frame(g,["ring","low"])
 print("CLEAR MIX: low=", low, " ring=", ring, " both=", both, " reverse=", reverse)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if low == [[124],20] and ring == [[142],20] and both == [[142],40] and reverse == both else 1)
