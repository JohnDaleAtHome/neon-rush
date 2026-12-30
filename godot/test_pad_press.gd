extends SceneTree
# C2400ax regression: the on-screen pads act on the press, not on the release.
# Keyboard and gamepad always acted on the press frame; the pads waited for the
# thumb to lift, so a held pad did nothing and every pad action carried the
# player's own hold time. If the wiring ever goes back to `pressed`, the first
# two checks below fail. Failures print FAIL and quit(1) so the runner reports a
# failure instead of waiting for the timeout.
var g
var bad:=0
func check(ok:bool,what:String)->void:
 if not ok:
  bad+=1
  print("FAIL %s"%what)
func _init():call_deferred("run")
func run():
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.sound=false;g.options.motion=false;g.options.buttons=true;g.apply_options()
 g.mode="chase";g.start_level();g.stop_audio()
 g.set_physics_process(false)
 for i in range(4):await process_frame
 var left:Button=g.controls.get_child(0)
 var jump:Button=g.controls.get_child(1)
 var right:Button=g.controls.get_child(3)
 # 1. The press alone moves the lane, while the pad is still held.
 g.lane=1
 right.button_down.emit()
 check(g.lane==2,"a pressed pad moves the lane at once")
 # 2. The release alone does nothing, so a press cannot double-fire.
 var held_lane:int=g.lane
 right.pressed.emit()
 check(g.lane==held_lane,"releasing a pad does not move a second time")
 # 3. A full press and release moves exactly one lane.
 g.lane=1
 right.button_down.emit();right.pressed.emit()
 check(g.lane==2,"one press-and-release is one lane")
 # 4. Left mirrors right.
 g.lane=1
 left.button_down.emit()
 check(g.lane==0,"the LEFT pad moves left on the press")
 # 5. The jump pad acts on the press: velocity rises with no release at all.
 g.velocity=0.0;g.height=0.0
 jump.button_down.emit()
 check(g.velocity>0.0,"the JUMP pad jumps on the press")
 # 6. With the pads off (swipe mode) the buttons are hidden and cannot act.
 g.options.buttons=false;g.apply_options()
 check(not g.controls.visible,"swipe mode hides the pad row")
 if bad==0:print("PASS pads act on the press, release adds nothing, one press is one lane, JUMP on the press")
 g.queue_free();await process_frame;quit(1 if bad>0 else 0)
