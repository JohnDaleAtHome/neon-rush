extends SceneTree
func _init(): call_deferred("run")
func frame(g, count: int, shift: bool) -> Array:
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
 if shift: g.input_action(1)
 var starting_score: int = int(g.score)
 for i in range(count):
  var item = g.box(Vector3.ONE,Vector3(0,1.0,-0.1),Color.WHITE)
  item.set_meta("kind","star")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,g.finale_stars,int(g.score)-starting_score,g.lane]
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
 var single := frame(g,1,false)
 var shift := frame(g,0,true)
 var both := frame(g,1,true)
 print("LANE SHIFT AND STARLIGHT: single=",single," shift=",shift," both=",both)
 var ok := single == [[["star.wav",-8]],1,10,1] and shift == [[["whoosh.wav",-28]],0,0,2] and both == [[["whoosh.wav",-34],["star.wav",-8]],1,10,2]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
