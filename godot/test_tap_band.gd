extends SceneTree
# C2400dn: the tap-to-jump band reserved the bottom 140px for the pad row even
# when swipe mode had no pads on screen, so a tap in the lower part of the play
# area did nothing at all (measured at 390x844: the band stopped at y 680, and at
# 844x390 it was 96px of a 500px canvas). The reserve now follows the pads.
func _init():call_deferred('run')
func touch(g,pressed:bool,at:Vector2,index:int=0):
 var e=InputEventScreenTouch.new();e.index=index;e.position=at;e.pressed=pressed;g._input(e)
func tap(g,at:Vector2)->bool:
 g.velocity=0.0;g.height=0.0;g.jump_buffer=0.0;g.touch_active=false;g.touch_index=-1
 touch(g,true,at);touch(g,false,at)
 return g.velocity>0.0
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false);g.mode='story';g.level=2;g.pieces=[];g.options.tap=true
 for size in [Vector2i(390,844),Vector2i(844,390),Vector2i(320,568)]:
  root.size=size
  await process_frame
  var h:float=root.get_visible_rect().size.y
  var w:float=root.get_visible_rect().size.x
  # Swipe mode: no pads on screen, so the play area runs down to the bottom edge.
  g.options.buttons=false
  g.start_level()
  assert(not g.controls.visible)
  assert(tap(g,Vector2(w*0.5,minf(250.0,h*0.42)+20.0)),'a tap just under the HUD band jumps at %s' % str(size))
  assert(tap(g,Vector2(w*0.5,h-40.0)),'a tap near the bottom jumps in swipe mode at %s' % str(size))
  assert(tap(g,Vector2(w*0.5,h*0.9)),'a tap in the lower play area jumps in swipe mode at %s' % str(size))
  assert(not tap(g,Vector2(w*0.5,h-10.0)),'the bottom edge strip stays out of the tap rule at %s' % str(size))
  assert(not tap(g,Vector2(w*0.5,minf(250.0,h*0.42)-20.0)),'a tap under the HUD is not a jump at %s' % str(size))
  # Button mode: the pad row is on screen, so its band stays reserved.
  g.options.buttons=true
  g.start_level()
  assert(g.controls.visible)
  assert(tap(g,Vector2(w*0.5,h*0.5)),'a tap in the middle still jumps in button mode at %s' % str(size))
  assert(not tap(g,Vector2(2.0,h-30.0)),'the pad band stays out of the tap rule in button mode at %s' % str(size))
  assert(not tap(g,Vector2(2.0,h-90.0)),'the pad band stays out of the tap rule in button mode at %s' % str(size))
 # A paused or menu frame never jumps, whatever the band.
 g.options.buttons=false;g.start_level();g.paused=true
 assert(not tap(g,Vector2(195,700)))
 g.paused=false;g.running=false
 assert(not tap(g,Vector2(195,700)))
 g.queue_free();await process_frame
 print('TAP_BAND_PASS swipe mode taps count down to the bottom edge at three sizes, button mode keeps the pad band reserved, paused and menu frames stay inert');quit()
