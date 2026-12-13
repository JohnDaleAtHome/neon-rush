extends SceneTree
func _init(): call_deferred("run")
func open_window(g, hp: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.boss_clock = 2.39
 g.boss_hp = hp
 g._process(0.02)
 g._process(0.02)
 var notes: Array = []
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("shield_open.wav"): notes.append(roundi(p.pitch_scale * 100))
 return [notes,g.last_open,g.boss_hp]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 var regular := open_window(g,3)
 var final := open_window(g,1)
 print("GUARDIAN WINDOW: regular=",regular," final=",final)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if regular == [[100],true,3] and final == [[124],true,1] else 1)
