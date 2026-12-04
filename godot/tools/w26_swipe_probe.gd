extends SceneTree
# Step 45 probe: touch input - tap zone, swipe thresholds, vertical swipes, cancel handling.
var g
func _init(): call_deferred("run")
func touch(pos, pressed):
 var e = InputEventScreenTouch.new()
 e.position = pos; e.pressed = pressed; e.index = 0
 g._input(e)
func drag(pos):
 var e = InputEventScreenDrag.new()
 e.position = pos; e.index = 0
 g._input(e)
func cancel():
 var e = InputEventScreenTouch.new()
 e.position = Vector2(400,400); e.pressed = false; e.canceled = true; e.index = 0
 g._input(e)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 var vy = get_root().get_visible_rect().size.y
 print("VIEWPORT_Y=",vy)
 # 1: tap in the play zone -> jump
 touch(Vector2(400, vy-300), true); touch(Vector2(400, vy-300), false)
 print("TAP: velocity=",g.velocity," (9 = jump)")
 # 2: tap above the zone -> no jump
 g.velocity = 0.0; g.height = 0.0
 touch(Vector2(400, 100), true); touch(Vector2(400, 100), false)
 print("TAPZONE: velocity=",g.velocity," (0 = ignored)")
 # 3: small horizontal drag below threshold -> no lane change
 g.lane = 1
 touch(Vector2(400, 400), true)
 drag(Vector2(430, 400))
 print("SMALLDRAG: lane=",g.lane," (1 = no move, threshold 45)")
 # 4: drag beyond threshold -> lane move + re-anchor
 drag(Vector2(450, 400))
 var after1 = g.lane
 drag(Vector2(500, 400))
 print("BIGDRAG: lane after 50px=",after1," after another 50px=",g.lane," (2 then 2-clamped)")
 # 5: diagonal with dominant dy -> slide, not lane
 g.lane = 1; g.height = 0.0; g.velocity = 0.0
 touch(Vector2(400, 400), true)
 drag(Vector2(450, 460))
 print("DIAGONAL: lane=",g.lane," slide_time=",g.slide_time," (lane 1, slide 0.65)")
 # 6: swipe threshold option 65
 g.slide_time = 0.0
 g.options.swipe = 65
 touch(Vector2(400, 400), true)
 drag(Vector2(450, 400))
 var t65a = g.lane
 drag(Vector2(520, 400))
 print("THRESHOLD65: lane after 50px=",t65a," after 70px=",g.lane," (1 then 0)")
 g.options.swipe = 45
 # 7: vertical swipes
 g.height = 0.0; g.velocity = 0.0
 touch(Vector2(400, 400), true)
 drag(Vector2(400, 340))
 print("SWIPEUP: velocity=",g.velocity," (9 = jump)")
 g.height = 0.0; g.velocity = 0.0; g.slide_time = 0.0
 touch(Vector2(400, 400), true)
 drag(Vector2(400, 460))
 print("SWIPEDOWN: slide_time=",g.slide_time," (0.65 = slide)")
 # 8: canceled touch -> release does not tap
 g.height = 0.0; g.velocity = 0.0
 touch(Vector2(400, vy-300), true)
 cancel()
 touch(Vector2(400, vy-300), false)
 print("CANCEL: velocity=",g.velocity," (0 = no ghost tap)")
 quit(0)
