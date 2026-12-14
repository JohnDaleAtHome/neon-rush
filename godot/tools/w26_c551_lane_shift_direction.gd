extends SceneTree
func _init(): call_deferred("run")
func shift(g, code: int, muted: bool = false, lane_start: int = 1) -> Array:
 g.options.sound = not muted
 g.start_level()
 g.stop_audio()
 g.lane = lane_start
 g.input_action(code)
 var notes: Array = []
 for p in g.audio_players:
  notes.append([p.stream.resource_path.get_file(),roundi(p.pitch_scale*100),roundi(p.volume_db)])
 return [notes,g.lane]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 var left := shift(g,-1)
 var right := shift(g,1)
 var muted := shift(g,1,true)
 var edge := shift(g,-1,false,0)
 print("LANE SHIFT DIRECTION: left=",left," right=",right," muted=",muted," edge=",edge)
 var ok: bool = left == [[["whoosh.wav",108,-28]],0] and right == [[["whoosh.wav",122,-28]],2] and muted == [[],2] and edge == [[],0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
