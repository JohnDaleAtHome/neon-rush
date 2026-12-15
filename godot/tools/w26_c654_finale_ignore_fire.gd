extends SceneTree
func _init(): call_deferred("run")
func frame(g, final_phase: bool) -> Array:
 g.start_level()
 if final_phase: g.begin_finale()
 g.stop_audio()
 g.input_action(3)
 var shots := 0
 for item in g.entities:
  if item.get_meta("kind", "") == "shot": shots += 1
 var clips: Array = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 var cooldown: float = g.fire_time
 g.input_action(-1)
 g.input_action(0)
 return [clips,shots,cooldown,g.lane,g.velocity]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 g.options.reduced_motion = true
 var fight := frame(g,false)
 var finale := frame(g,true)
 print("FIRE INPUT: fight=",fight," finale=",finale)
 var ok := fight == [["whoosh.wav"],1,0.3,0,9.0] and finale == [[],0,0.0,0,9.0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
