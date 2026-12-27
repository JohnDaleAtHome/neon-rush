extends SceneTree
# C2309: short vertical drags (jump / slide) used to be as silent as short lane swipes.
# usage: -s docs/sprint-probes/c2309-short-swipe-vertical.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false; g.options.motion = false; g.options.buttons = true
 g.options.swipe = 45
 g.mode = "normal"; g.start_level()
 for i in range(20): g._process(1.0/60.0)
 print("thresholds lane=%d vertical=55" % int(g.options.swipe))
 _case(g, "SHORT_DOWN_40", Vector2(200,300), Vector2(200,340))
 _case(g, "SHORT_UP_40", Vector2(200,300), Vector2(200,260))
 _case(g, "SHORT_RIGHT_30", Vector2(200,300), Vector2(230,300))
 _case(g, "FULL_DOWN_70", Vector2(200,300), Vector2(200,370))
 print("FULL_DOWN_70 slide_time=%.2f" % g.slide_time)
 _case(g, "FULL_RIGHT_60", Vector2(200,300), Vector2(260,300))
 print("FULL_RIGHT_60 lane=%d" % g.lane)
 g.mode = "story"; g.level = 1; g.start_level()
 for i in range(20): g._process(1.0/60.0)
 _case(g, "STORY_SHORT_DOWN_40", Vector2(200,300), Vector2(200,340))
 _case(g, "STORY_FULL_DOWN_70", Vector2(200,300), Vector2(200,370))
 print("STORY_FULL_DOWN_70 slide_time=%.2f" % g.slide_time)
 quit(0)
func _case(g, tag: String, from: Vector2, to: Vector2):
 g.pickup_feedback = ""
 g.short_swipe_hinted = false
 _press(g, from); _drag(g, to); _release(g, to)
 for i in range(2): g._process(1.0/60.0)
 print("%s lane=%d feedback='%s'" % [tag, g.lane, g.pickup_feedback])
func _press(g, at: Vector2):
 var e := InputEventScreenTouch.new(); e.index = 0; e.position = at; e.pressed = true; g._input(e)
func _drag(g, at: Vector2):
 var e := InputEventScreenDrag.new(); e.index = 0; e.position = at; g._input(e)
func _release(g, at: Vector2):
 var e := InputEventScreenTouch.new(); e.index = 0; e.position = at; e.pressed = false; g._input(e)
