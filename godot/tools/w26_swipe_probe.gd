extends SceneTree
# Step 96 probe: swipe/tap input thresholds.
# Tap release (no drag, y in band) jumps when options.tap. Horizontal drag over
# options.swipe px (and dominant over vertical) moves a lane, re-anchoring the
# origin for chained swipes. Vertical drags use fixed 55px: up jumps, down slides
# (story/mission/chase only). Input gated by running and not paused.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy", lvl = 1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func touch(pressed, pos):
 var ev = InputEventScreenTouch.new()
 ev.pressed = pressed
 ev.position = pos
 ev.index = 0
 g._input(ev)
func drag(pos):
 var ev = InputEventScreenDrag.new()
 ev.position = pos
 ev.index = 0
 g._input(ev)
func _init(): call_deferred("run")
func run():
 var origin = Vector2(400, 400)
 # S1: tap jumps when enabled, not when disabled
 await boot("easy")
 touch(true, origin)
 touch(false, origin)
 check("S1 tap jumps", abs(g.velocity - 9.0) < 0.001)
 await boot("easy")
 g.options.tap = false
 touch(true, origin)
 touch(false, origin)
 check("S1 tap ignored when disabled", abs(g.velocity) < 0.001)
 # S2: tap outside the y band does nothing
 await boot("easy")
 touch(true, Vector2(400, 100))
 touch(false, Vector2(400, 100))
 check("S2 tap above the band ignored", abs(g.velocity) < 0.001)
 # S3: swipe threshold honored at 45px default
 await boot("easy")
 touch(true, origin)
 drag(origin + Vector2(44, 0))
 check("S3 44px does not move", g.lane == 1)
 drag(origin + Vector2(46, 0))
 check("S3 46px moves a lane", g.lane == 2)
 # S4: dominant-axis rule and vertical fixed thresholds
 await boot("story", 1)
 touch(true, origin)
 drag(origin + Vector2(50, 48))
 check("S4 horizontal wins when dominant", g.lane == 2)
 g.lane = 1
 touch(true, origin)
 drag(origin + Vector2(50, 60))
 check("S4 vertical wins when dominant", abs(g.slide_time - 0.65) < 0.001 and g.lane == 1)
 # S5: sensitivity presets
 await boot("easy")
 g.options.swipe = 30
 touch(true, origin)
 drag(origin + Vector2(31, 0))
 check("S5 short preset moves at 31px", g.lane == 2)
 await boot("easy")
 g.options.swipe = 65
 touch(true, origin)
 drag(origin + Vector2(64, 0))
 check("S5 long preset holds at 64px", g.lane == 1)
 # S6: chained swipes and lane clamp
 await boot("easy")
 touch(true, origin)
 drag(origin + Vector2(46, 0))
 drag(origin + Vector2(46, 0) + Vector2(46, 0))
 check("S6 chained swipes re-anchor", g.lane == 2)
 drag(origin + Vector2(92, 0) + Vector2(46, 0))
 check("S6 lane clamps at the edge", g.lane == 2)
 # S7: input gated by pause and run state
 await boot("easy")
 g.toggle_pause()
 touch(true, origin)
 drag(origin + Vector2(60, 0))
 check("S7 no input while paused", g.lane == 1)
 g.toggle_pause()
 g.finish_run("test")
 touch(true, origin)
 drag(origin + Vector2(60, 0))
 check("S7 no input after run ends", g.lane == 1)
 # S8: vertical up jumps; down-slide only in story/mission/chase
 await boot("easy")
 touch(true, origin)
 drag(origin + Vector2(0, -60))
 check("S8 swipe up jumps", abs(g.velocity - 9.0) < 0.001)
 await boot("easy")
 touch(true, origin)
 drag(origin + Vector2(0, 60))
 check("S8 no slide in easy", abs(g.slide_time) < 0.001)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
