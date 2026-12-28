extends SceneTree
# C2399s: a beat card must survive the jump press that was already in flight.
# The results card focuses its action button the moment it appears and Space is
# both the jump key and ui_accept, so mashing jump through a fall used to
# restart the run on the frame the card showed.
var failures=0
var g
func check(ok:bool,label:String):
 if not ok:failures+=1;push_error(label)
func _init():call_deferred("run")
func press_space() -> void:
 var down := InputEventKey.new()
 down.keycode = KEY_SPACE; down.physical_keycode = KEY_SPACE; down.pressed = true
 Input.parse_input_event(down)
 for i in range(3): await process_frame
 var up := InputEventKey.new()
 up.keycode = KEY_SPACE; up.physical_keycode = KEY_SPACE; up.pressed = false
 Input.parse_input_event(up)
 for i in range(3): await process_frame
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="easy"; g.start_level(); g.stop_audio()
 for f in range(120): g._process(1.0/60.0)
 g.hearts = 1
 g.last_hit_kind = "tall"
 g.hurt()
 for f in range(2): g._process(1.0/60.0)
 check(not g.running and g.action.text == "RETRY CHILL" and g.action.has_focus(), "the defeat card is up with its action focused")
 # The press the player was already mashing must not leave the card.
 await press_space()
 check(not g.running and g.message.text.contains("RUN COMPLETE"), "an in-flight jump press does not restart the run")
 # The same press works once the window has passed, so retry is not delayed.
 var t0 := Time.get_ticks_msec()
 while Time.get_ticks_msec() - t0 < 450: await process_frame
 await press_space()
 check(g.running, "the same press retries once the window has passed")
 # A programmatic call is never guarded: harnesses and menus call on_action
 # directly and must keep working on the frame they do.
 g.hearts = 1
 g.last_hit_kind = "tall"
 g.hurt()
 for f in range(2): g._process(1.0/60.0)
 check(not g.running, "the second defeat card is up")
 g.on_action()
 for f in range(2): g._process(1.0/60.0)
 check(g.running, "a programmatic action is not held back by the input guard")
 print("BEAT_GUARD failures=%d" % failures)
 quit(0 if failures == 0 else 1)
