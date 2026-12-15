extends SceneTree
func _init(): call_deferred("run")
func run_inputs(g, inputs: Array) -> Array:
 g.start_level()
 g.stop_audio()
 for code in inputs: g.input_action(code)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips, g.lane, roundi(g.slide_time * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var shift_then_slide := run_inputs(g,[1,2,2])
 var slide_then_shift := run_inputs(g,[2,1])
 var shift := run_inputs(g,[1])
 print("LANE SHUFFLE INTO SLIDE: shift_then_slide=",shift_then_slide," slide_then_shift=",slide_then_shift," shift=",shift)
 var ok: bool = shift_then_slide == [[["whoosh.wav",-34],["whoosh.wav",-12]],2,65] and slide_then_shift == [[["whoosh.wav",-12]],2,65] and shift == [[["whoosh.wav",-28]],2,0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
