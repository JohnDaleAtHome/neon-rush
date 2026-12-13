extends SceneTree
func _init(): call_deferred("run")
func frame(g, pickup: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.magnet_time = 0.005
 g.chain = 2
 g.chain_time = 2.0
 if pickup:
  var treat = g.box(Vector3.ONE, Vector3(0,0.8,-0.1),Color.WHITE)
  treat.set_meta("kind","orb")
  g.entities.append(treat)
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips,roundi(g.magnet_time*100),g.chain_bonus]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var expired := frame(g,false)
 var refreshed := frame(g,true)
 print("MAGNET HANDOFF: expired=",expired," reactivated=",refreshed)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if expired == [["powerdown.wav"],0,0] and refreshed == [["piece.wav"],300,25] else 1)
