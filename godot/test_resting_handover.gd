extends SceneTree
# C2400dm: a thumb left resting on the screen owned the swipe gesture until it
# lifted, so the other thumb's swipe was dropped entirely. The owner now hands
# the gesture over once it has been still for RESTING_HANDOVER_MS, while a press
# that lands during a live swipe still does not steal it.
func _init():call_deferred('run')
func touch(g,pressed:bool,index:int=0,at:=Vector2(195,400)):
 var e=InputEventScreenTouch.new();e.index=index;e.position=at;e.pressed=pressed;g._input(e)
func drag(g,index:int,at:Vector2):
 var d=InputEventScreenDrag.new();d.index=index;d.position=at;g._input(d)
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false);g.mode='story';g.level=2;g.pieces=[];g.options.tap=true
 # A still owner hands the gesture to the second finger, and that finger's swipe
 # moves the runner.
 g.start_level();touch(g,true)
 g.touch_still_ms = Time.get_ticks_msec() - g.RESTING_HANDOVER_MS - 50
 touch(g,true,1,Vector2(120,420))
 assert(g.touch_active and g.touch_index==1 and g.touch_moved and not g.touch_acted)
 drag(g,1,Vector2(40,420))
 assert(g.lane==0 and g.touch_acted,'a handed-over swipe must move the runner')
 # The resting finger lifting must not end the new gesture.
 touch(g,false,0)
 assert(g.touch_active and g.touch_index==1)
 touch(g,false,1,Vector2(40,420))
 assert(g.velocity==0 and not g.touch_active,'a handed-over gesture must not read its lift as a tap')
 # Two thumbs landing together are one gesture: the second press is inside the
 # stillness window and must not take over.
 g.start_level();touch(g,true);touch(g,true,1,Vector2(120,420))
 assert(g.touch_index==0 and not g.touch_moved)
 drag(g,0,Vector2(120,400))
 assert(g.lane==0)
 # A press during a live swipe does not steal it either.
 g.start_level();touch(g,true);drag(g,0,Vector2(280,400))
 assert(g.lane==2 and g.touch_index==0)
 touch(g,true,1,Vector2(120,600))
 assert(g.touch_index==0,'a press during a live swipe must not steal the gesture')
 drag(g,1,Vector2(120,700))
 assert(g.lane==2 and g.touch_index==0)
 # Movement refreshes the stillness stamp, so a finger that keeps dragging never
 # becomes a resting owner.
 g.start_level();touch(g,true)
 var stale:int=Time.get_ticks_msec()-g.RESTING_HANDOVER_MS-50
 g.touch_still_ms = stale
 drag(g,0,Vector2(280,400))
 assert(g.touch_still_ms>stale,'movement must refresh the stillness stamp')
 touch(g,true,1,Vector2(120,600))
 assert(g.touch_index==0,'a moving owner keeps the gesture')
 # Tiny jitter is not movement: the thumb is still resting, so the handover is
 # still available.
 g.start_level();touch(g,true)
 g.touch_still_ms = Time.get_ticks_msec()-g.RESTING_HANDOVER_MS-50
 drag(g,0,Vector2(197,402))
 touch(g,true,1,Vector2(120,600))
 assert(g.touch_index==1,'jitter must not keep a resting thumb in charge')
 # A press that lands on a pad still belongs to that pad, resting owner or not.
 g.options.buttons=true;g.start_level()
 touch(g,true)
 g.touch_still_ms = Time.get_ticks_msec()-g.RESTING_HANDOVER_MS-50
 var pad:Rect2=g.controls.get_child(0).get_global_rect()
 touch(g,true,1,pad.get_center())
 assert(g.touch_index==0,'a press on a pad must not become the swipe gesture')
 # The plain single-finger path is untouched.
 g.start_level();touch(g,true);drag(g,0,Vector2(280,400));touch(g,false,0,Vector2(280,400))
 assert(g.lane==2 and not g.touch_active)
 g.start_level();touch(g,true);touch(g,false)
 assert(g.velocity==9,'a plain tap still jumps')
 g.queue_free();await process_frame
 print('RESTING_HANDOVER_PASS still owner yields to a second thumb, live swipe keeps the gesture, jitter still hands over, pads keep their press, plain swipe and tap unchanged');quit()
