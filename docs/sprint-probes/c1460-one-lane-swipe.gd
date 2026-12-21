extends SceneTree
func _init(): call_deferred("run")
func touch(g, x, pressed):
 var e = InputEventScreenTouch.new()
 e.index = 0; e.position = Vector2(x, 275); e.pressed = pressed
 g._input(e)
func drag(g, x, y=275):
 var e = InputEventScreenDrag.new()
 e.index = 0; e.position = Vector2(x, y)
 g._input(e)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g); await process_frame; g.set_process(false)
 g.mode = "story"; g.level = 0; g.pieces = []
 g.options.light = true; g.options.sound = false; g.options.tap = true
 for threshold in [30,45,65]:
  g.options.swipe = threshold
  g.start_level(); g.lane = 0
  touch(g, 20, true); drag(g, 21+threshold)
  assert(g.lane == 1)
  touch(g, 21+threshold, false)
  drag(g, 22+2*threshold)
  assert(g.lane == 1 and g.velocity == 0.0)
  g.start_level(); g.lane = 0
  touch(g, 20, true); drag(g, 21+threshold); drag(g, 22+2*threshold)
  assert(g.lane == 2)
  touch(g, 22+2*threshold, false)
  g.start_level()
  touch(g, 100, true); drag(g,100,219); assert(g.velocity == 9.0)
  g.start_level()
  touch(g, 100, true); drag(g,100,331); assert(g.slide_time > 0.0)
  print("SWIPES threshold=", threshold, " lift_lane=1 held_lane=2 jump=9 slide=true")
 quit()
