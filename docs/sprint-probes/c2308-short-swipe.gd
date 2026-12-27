extends SceneTree
# C2308: what does the game say when a lane swipe falls short of the threshold?
# usage: -s docs/sprint-probes/c2308-short-swipe.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false
 g.options.motion = false
 g.options.buttons = true
 g.options.swipe = 45
 g.mode = "normal"
 g.start_level()
 for i in range(20): g._process(1.0/60.0)
 print("threshold=%d tap=%s" % [int(g.options.swipe), str(g.options.tap)])
 print("lane_before=%d feedback_before='%s'" % [g.lane, g.pickup_feedback])
 _press(g, Vector2(200, 300))
 _drag(g, Vector2(230, 300))
 _release(g, Vector2(230, 300))
 for i in range(3): g._process(1.0/60.0)
 print("SHORT lane_after=%d feedback='%s'" % [g.lane, g.pickup_feedback])
 g.pickup_feedback = ""
 _press(g, Vector2(200, 300))
 _drag(g, Vector2(260, 300))
 _release(g, Vector2(260, 300))
 for i in range(3): g._process(1.0/60.0)
 print("FULL lane_after=%d feedback='%s'" % [g.lane, g.pickup_feedback])
 g.pickup_feedback = ""
 _press(g, Vector2(200, 300))
 _release(g, Vector2(200, 300))
 for i in range(2): g._process(1.0/60.0)
 print("TAP feedback='%s' airborne=%s" % [g.pickup_feedback, str(g.player.position.y > 0.1)])
 quit(0)
func _press(g, at: Vector2):
 var e := InputEventScreenTouch.new()
 e.index = 0; e.position = at; e.pressed = true
 g._input(e)
func _drag(g, at: Vector2):
 var e := InputEventScreenDrag.new()
 e.index = 0; e.position = at
 g._input(e)
func _release(g, at: Vector2):
 var e := InputEventScreenTouch.new()
 e.index = 0; e.position = at; e.pressed = false
 g._input(e)
