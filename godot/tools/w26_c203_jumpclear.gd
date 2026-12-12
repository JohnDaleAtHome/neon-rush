extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 999
 g.audio_players.clear()
 var low = g.box(Vector3.ONE,Vector3(0,0,-0.5),Color.WHITE)
 low.set_meta("kind","low")
 g.entities.append(low)
 # hop over it: height above 0.65 while it passes z>1.1
 g.height = 1.0
 for i in range(12):
  low.position.z += 0.2
  g._process(0.03)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("AUDIO=", kinds, " FB=", g.pickup_feedback, " JUMPBONUS=", g.jump_bonus)
 quit(0)
