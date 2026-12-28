extends SceneTree
func _init(): call_deferred("run")
func press():
 var ev = InputEventKey.new(); ev.keycode=KEY_SPACE; ev.physical_keycode=KEY_SPACE; ev.pressed=true
 Input.parse_input_event(ev)
 for f in range(3): await process_frame
 var up = InputEventKey.new(); up.keycode=KEY_SPACE; up.physical_keycode=KEY_SPACE; up.pressed=false
 Input.parse_input_event(up)
 for f in range(3): await process_frame
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="easy"; g.start_level(); g.stop_audio()
 for f in range(120): g._process(1.0/60.0)
 g.hearts = 1; g.last_hit_kind = "tall"; g.hurt()
 for f in range(2): g._process(1.0/60.0)
 print("A card up: running=%s" % g.running)
 await press()
 print("B in-flight press: running=%s" % g.running)
 var t0 = Time.get_ticks_msec()
 while Time.get_ticks_msec() - t0 < 450:
  await process_frame
 await press()
 print("D after 450ms: running=%s" % g.running)
 quit(0)
