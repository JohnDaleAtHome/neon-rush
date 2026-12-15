extends SceneTree
func _init(): call_deferred("run")
func run_inputs(g, inputs: Array) -> Array:
 g.start_level()
 g.stop_audio()
 for code in inputs: g.input_action(code)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
 return [clips, g.lane, roundi(g.velocity * 100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var shift_then_jump := run_inputs(g,[1,0])
 var jump_then_shift := run_inputs(g,[0,1])
 var shift := run_inputs(g,[1])
 print("LANE SHUFFLE INTO JUMP: shift_then_jump=",shift_then_jump," jump_then_shift=",jump_then_shift," shift=",shift)
 var ok: bool = shift_then_jump == [[["whoosh.wav",-34],["jump.wav",-8]],2,900] and jump_then_shift == [[["jump.wav",-8]],2,900] and shift == [[["whoosh.wav",-28]],2,0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
