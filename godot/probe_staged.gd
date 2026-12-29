extends SceneTree
# C2399fx: Escape pauses a live run. With the settings sheet open over a paused
# run, does Escape close the sheet or resume the run behind it?
func _init(): call_deferred("run")
var g
func state(tag: String):
 print("   ", tag, ": running=", g.running, " paused=", g.paused, " elapsed=", snappedf(g.elapsed,0.001), " stack=", g.popup_stack.size(), " settings_visible=", (g.popup_stack.size() > 0 and g.popup_stack.back().visible))
func press_escape():
 var ev := InputEventKey.new()
 ev.keycode = KEY_ESCAPE
 ev.physical_keycode = KEY_ESCAPE
 ev.pressed = true
 Input.parse_input_event(ev)
 await process_frame
 var up := InputEventKey.new()
 up.keycode = KEY_ESCAPE
 up.physical_keycode = KEY_ESCAPE
 up.pressed = false
 Input.parse_input_event(up)
 await process_frame
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390,844)
 for i in range(6): await process_frame
 g.mode = "easy"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for f in range(24): g._process(1.0/60.0); await process_frame
 state("running")
 await press_escape()
 for f in range(6): g._process(1.0/60.0); await process_frame
 state("after Escape (expect paused)")
 g.open_settings()
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("settings open")
 await press_escape()
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("after Escape with settings open")
 await press_escape()
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("after a second Escape")
 print("done")
 quit()
