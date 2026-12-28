extends SceneTree
func _init(): call_deferred("run")
func touch(g, pressed:bool, at:Vector2):
 var e=InputEventScreenTouch.new(); e.index=0; e.position=at; e.pressed=pressed; g._input(e)
func drag(g, at:Vector2):
 var d=InputEventScreenDrag.new(); d.index=0; d.position=at; g._input(d)
func swipe(g, dx:float, steps:int, tag:String):
 var origin = Vector2(240, 500)
 touch(g, true, origin)
 for i in range(1, steps+1):
  drag(g, origin + Vector2(dx * float(i)/float(steps), 0))
 touch(g, false, origin + Vector2(dx, 0))
 print("SWIPE %s dx=%.0f steps=%d lane=%d feedback='%s' hinted=%s" % [tag, dx, steps, g.lane, str(g.pickup_feedback), str(g.short_swipe_hinted)])
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.tap=true
 seed(4242); g.rng.seed=4242
 g.mode="normal"; g.start_level(); g.stop_audio()
 for f in range(30): g._process(1.0/60.0)
 g.pickup_feedback=""; g.pickup_feedback_time=0.0
 swipe(g, 30, 4, "endless-30px-first")
 g.pickup_feedback=""; g.pickup_feedback_time=0.0
 swipe(g, 30, 4, "endless-30px-second")
 g.pickup_feedback=""; g.pickup_feedback_time=0.0
 swipe(g, 50, 4, "endless-50px")
 g.pickup_feedback=""; g.pickup_feedback_time=0.0
 swipe(g, 15, 3, "endless-15px-tap")
 # story chapter for comparison
 g.queue_free()
 for i in range(3): await process_frame
 var g2=load("res://scenes/main.tscn").instantiate(); root.add_child(g2)
 for i in range(20): await process_frame
 g2.options.sound=false; g2.options.motion=false; g2.options.tap=true
 seed(4242); g2.rng.seed=4242
 g2.mode="story"; g2.level=2; g2.pieces=["Moon Dew Vial","Silver Lantern"]; g2.start_level(); g2.stop_audio()
 for f in range(30): g2._process(1.0/60.0)
 g2.pickup_feedback=""; g2.pickup_feedback_time=0.0
 swipe(g2, 30, 4, "story-30px-first")
 quit(0)
