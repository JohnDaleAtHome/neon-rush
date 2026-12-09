extends SceneTree
# Step 95 probe: pause/resume edges beyond clocks.
# toggle_pause: guarded by running; swaps panel/labels/dimmer/controls, message,
# button labels, animator speed. Resume must respect reduced_motion for the animator.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy"):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: pause state
 await boot()
 g.toggle_pause()
 check("S1 paused with frozen panel", g.paused and g.panel.visible and g.dimmer.visible)
 check("S1 pause copy and buttons", g.message.text == "PAUSED - your run is frozen." and g.action.text == "RESUME RUN" and g.fresh_button.text == "RESTART RUN")
 check("S1 labels and controls hidden", not g.progress_label.visible and not g.status_label.visible and not g.controls.visible)
 check("S1 animator frozen, button relabelled", abs(g.animator.speed_scale) < 0.001 and g.pause_button.text == "RESUME")
 # S2: resume restores
 g.toggle_pause()
 check("S2 resumed", not g.paused and not g.panel.visible and not g.dimmer.visible)
 check("S2 labels back, message cleared", g.progress_label.visible and g.status_label.visible and g.message.text == "")
 check("S2 animator and button restored", abs(g.animator.speed_scale - 1.0) < 0.001 and g.pause_button.text == "PAUSE")
 # S3: guard when the run is over
 g.finish_run("test")
 var was_paused = g.paused
 g.toggle_pause()
 check("S3 no pause after run ends", g.paused == was_paused)
 # S4: pause freezes elapsed and clears the discard prompt
 await boot()
 for i in range(10): g._process(0.05)
 g.discard_pending = "run"
 g.toggle_pause()
 var e0 = g.elapsed
 for i in range(10): g._process(0.05)
 check("S4 elapsed frozen while paused", abs(g.elapsed - e0) < 0.001)
 check("S4 discard prompt cleared", g.discard_pending == "")
 g.toggle_pause()
 # S5: the action button resumes from pause
 g.toggle_pause()
 g.on_action()
 check("S5 action button resumes", not g.paused)
 # S6: resume under reduced motion keeps the animator frozen
 await boot()
 g.options.motion = true
 g.apply_options()
 check("S6 animator frozen by option", abs(g.animator.speed_scale) < 0.001)
 g.toggle_pause()
 g.toggle_pause()
 check("S6 resume keeps reduced-motion freeze", abs(g.animator.speed_scale) < 0.001)
 # S7: moons follow the stars option on pause/resume
 await boot()
 g.options.stars = true
 g.apply_options()
 var moon = g.moons[0]
 check("S7 moons visible while running", moon.visible)
 g.toggle_pause()
 check("S7 moons hidden while paused", not moon.visible)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
