extends SceneTree
func _init(): call_deferred("run")
func settle(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.guard = 0.03
 var states: Array = []
 for i in range(3):
  g._process(0.02)
  var clips: Array = []
  for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
  states.append([roundi(g.guard * 100), clips])
  g.stop_audio()
 return states
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 var audible := settle(g, true)
 var muted := settle(g, false)
 print("GUARD END: sound on=", audible, " muted=", muted)
 var ok: bool = audible == [[1,[]],[0,[["powerdown.wav",-28]]],[0,[]]] and muted == [[1,[]],[0,[]],[0,[]]]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
