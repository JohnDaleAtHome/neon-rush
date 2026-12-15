extends SceneTree
func _init(): call_deferred("run")
func frame(g, pickup: bool, delayed: bool, held_shield: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = 19.5
 g.magnet_time = 0.01
 g.chain = 2
 g.chain_time = 3.0
 g.shield = held_shield
 if delayed: g._process(0.025)
 if pickup:
  var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
  item.set_meta("kind","orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips,g.collected,g.magnet_time,g.status_label.text]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.reduced_motion = true
 g.options.sound = true
 var fade := frame(g,false,false,false)
 var same := frame(g,true,false,false)
 var later := frame(g,true,true,false)
 var shielded := frame(g,true,false,true)
 print("MAGNET RESTART HUD: fade=",fade," same=",same," later=",later," shielded=",shielded)
 var ok := fade == [["powerdown.wav"],0,0.0,"MAGNET FADED"] and same == [["piece.wav"],1,3,"MAGNET 3.0s"] and later == [["powerdown.wav","piece.wav"],1,3,"MAGNET 3.0s"] and shielded == [["piece.wav"],1,3,"SHIELD READY"]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
