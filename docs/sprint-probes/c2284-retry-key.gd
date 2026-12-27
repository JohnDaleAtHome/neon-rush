extends SceneTree
# C2284 probe: R runs the results card's retry, and does nothing during a live
# run or on a story beat that advances the journey.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="normal"; g.start_level()
 for i in range(120): g._process(1.0/60.0)
 var score_before: int = int(g.score)
 press(g, KEY_R)
 print("LIVE running=%s score_before=%d score_after=%d" % [str(g.running), score_before, int(g.score)])
 g.finish_run("test")
 print("CARD running=%s panel=%s score=%d" % [str(g.running), str(g.panel.visible), int(g.score)])
 press(g, KEY_R)
 for i in range(2): await process_frame
 print("AFTER_R running=%s score=%d" % [str(g.running), int(g.score)])
 # story beat that advances must not be triggered
 g.mode="story"; g.level=0; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 g.dew = 6
 for i in range(6): g._process(1.0/60.0)
 print("BEAT pending=%s title=[%s]" % [str(g.pending_advance), g.message.text.split("\n")[0]])
 press(g, KEY_R)
 for i in range(4): await process_frame
 print("BEAT_AFTER pending=%s level=%d" % [str(g.pending_advance), g.level])
 quit(0)
func press(g, code: int):
 var e := InputEventKey.new()
 e.keycode = code
 e.physical_keycode = code
 e.pressed = true
 Input.parse_input_event(e)
 var r := InputEventKey.new()
 r.keycode = code
 r.physical_keycode = code
 r.pressed = false
 Input.parse_input_event(r)
