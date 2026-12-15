extends SceneTree
func _init(): call_deferred("run")
func frame(g, star: bool, crest: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.begin_finale()
 g.stop_audio()
 if crest:
  g.input_action(0)
  g.stop_audio()
  g.height = 1.1
  g.velocity = 0.1
 if star:
  var item = g.box(Vector3.ONE,Vector3(0,1.0,-0.1),Color.WHITE)
  item.set_meta("kind","star")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.finale_stars,roundi(g.height*100),g.hearts]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.reduced_motion = true
 g.options.sound = true
 var caught := frame(g,true,false)
 var crest := frame(g,false,true)
 var both := frame(g,true,true)
 print("JUMP CREST AND STARLIGHT: caught=",caught," crest=",crest," both=",both)
 var ok := caught == [[["star.wav",-8]],1,0,3] and crest == [[["star.wav",-30]],0,109,3] and both == [[["star.wav",-8]],1,109,3]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
