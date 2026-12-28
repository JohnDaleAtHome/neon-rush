extends SceneTree
func _init(): call_deferred("run")
var g
func touch(pos, pressed, idx=0):
 var e := InputEventScreenTouch.new(); e.position = pos; e.pressed = pressed; e.index = idx
 g._input(e)
func drag(pos, idx=0):
 var e := InputEventScreenDrag.new(); e.position = pos; e.index = idx
 g._input(e)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(5); g.rng.seed=5
 g.mode="normal"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(20): g._process(1.0/60.0); await process_frame
 # a natural left swipe: 50px crosses the 45px threshold, then 30px more before release
 var lane0 = g.lane
 g.pickup_feedback = ""; g.short_swipe_hinted = false
 touch(Vector2(250,500), true)
 drag(Vector2(230,500))
 drag(Vector2(200,500))
 drag(Vector2(170,500))
 touch(Vector2(170,500), false)
 print("H-SWIPE lane %d -> %d  hint='%s'" % [lane0, g.lane, g.pickup_feedback])
 # a genuine short swipe that never reaches the threshold should still explain itself
 g.pickup_feedback = ""; g.short_swipe_hinted = false
 var lane1 = g.lane
 touch(Vector2(250,500), true)
 drag(Vector2(220,500))
 touch(Vector2(220,500), false)
 print("SHORT-SWIPE lane %d -> %d  hint='%s'" % [lane1, g.lane, g.pickup_feedback])
 # an up swipe that jumps, then a small extra drag before release
 g.pickup_feedback = ""; g.short_swipe_hinted = false
 var y0 = g.player.position.y
 touch(Vector2(250,520), true)
 drag(Vector2(250,455))
 drag(Vector2(250,430))
 touch(Vector2(250,430), false)
 print("UP-SWIPE jumped=%s  hint='%s'" % [str(g.player.position.y > y0 or g.jump_buffer > 0 or g.velocity > 0), g.pickup_feedback])
 quit(0)
