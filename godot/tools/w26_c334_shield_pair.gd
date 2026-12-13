extends SceneTree
func _init(): call_deferred("run")
func take(g, held: bool, amount: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.shield = held
 for i in range(amount):
  var token = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  token.set_meta("kind","shield")
  g.entities.append(token)
 g._process(0.01)
 var notes: Array[int] = []
 for p in g.audio_players: notes.append(roundi(p.volume_db))
 return [notes,g.shield,g.entities.size()]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var pair := take(g,false,2)
 var spare := take(g,true,1)
 print("SHIELD PICKUP MIX: pair=",pair," spare=",spare)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if pair == [[-8],true,0] and spare == [[-20],true,0] else 1)
