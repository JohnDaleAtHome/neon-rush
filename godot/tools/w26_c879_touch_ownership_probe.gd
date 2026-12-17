extends SceneTree
func _init(): call_deferred("run")
func touch(g, index: int, pos: Vector2, held: bool, canceled := false):
 var e := InputEventScreenTouch.new()
 e.index = index; e.position = pos; e.pressed = held; e.canceled = canceled
 g._input(e)
func drag(g, index: int, pos: Vector2):
 var e := InputEventScreenDrag.new()
 e.index = index; e.position = pos
 g._input(e)
func run():
 root.size = Vector2i(390,844)
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 0; g.options.tap = true; g.options.sound = false; g.options.swipe = 45
 var at := Vector2(195,400)
 g.start_level()
 touch(g, 0, at, true)
 touch(g, 1, at + Vector2(90, 0), true)
 drag(g, 1, at + Vector2(-90, 0))
 var foreign_drag_lane: int = g.lane
 touch(g, 1, at + Vector2(90, 0), false)
 touch(g, 1, at + Vector2(90, 0), false, true)
 drag(g, 0, at + Vector2(90, 0))
 var after_swipe: int = g.lane
 touch(g, 0, at + Vector2(90, 0), false)
 var swipe_jump: float = g.velocity
 g.start_level()
 touch(g, 0, at, true)
 touch(g, 1, at, true)
 touch(g, 1, at, false)
 var foreign_release_jump: float = g.velocity
 touch(g, 0, at, false)
 var owner_release_jump: float = g.velocity
 print("TOUCH_OWNER foreign_drag_lane=%d owner_swipe_lane=%d swipe_jump=%.0f foreign_release_jump=%.0f owner_release_jump=%.0f" % [foreign_drag_lane, after_swipe, swipe_jump, foreign_release_jump, owner_release_jump])
 var ok := foreign_drag_lane == 1 and after_swipe == 2 and swipe_jump == 0 and foreign_release_jump == 0 and owner_release_jump == 9
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
