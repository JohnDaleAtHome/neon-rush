extends SceneTree
# C2399s shipped the rule that a card ignores the press already in flight when it
# appears: mashing jump through a fall used to restart the run on the frame the
# results card showed, and the player never saw their score. Nothing locked the
# rule, so this covers its three cases.
func _init(): call_deferred("run")
func end_run(g):
 g.hearts = 1
 g.score = 420
 g.distance = 120.0
 g.hurt()
 assert(not g.running and g.panel.visible)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "normal"
 g.start_level()
 end_run(g)
 # 1) A press already in flight when the card appeared does not restart it.
 g.last_accept_ms = Time.get_ticks_msec()
 g.beat_guard_until_ms = Time.get_ticks_msec() + 300
 g.on_action()
 assert(not g.running, "a press in flight must not restart the run")
 # The stamp is consumed by the activation it belonged to.
 assert(g.last_accept_ms == 0, "the in-flight stamp is consumed")
 # 2) The next press is deliberate and does start the run.
 g.on_action()
 assert(g.running, "the next press starts a run")
 # 3) Inside the guard window with no press in flight, a press still counts.
 end_run(g)
 g.last_accept_ms = Time.get_ticks_msec() - 500
 g.beat_guard_until_ms = Time.get_ticks_msec() + 300
 g.on_action()
 assert(g.running, "a deliberate press inside the guard window starts a run")
 # 4) Past the guard window a recent press counts again - the guard is a window,
 # not a permanent lock.
 end_run(g)
 g.last_accept_ms = Time.get_ticks_msec()
 g.beat_guard_until_ms = Time.get_ticks_msec() - 10
 g.on_action()
 assert(g.running, "past the window a press starts a run")
 print("CARD_ACCEPT_GUARD_TEST_PASS")
 quit()
