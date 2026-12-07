extends SceneTree
# Step 73 probe: discard-prompt flow edges (pause -> arm -> confirm/keep/cross-arm).
# Mechanics under test (main.gd): request_discard is a two-step confirm guarded by
# running+paused; toggle_pause and start_level reset the prompt; restart path records
# the attempt then start_level; menu path return_menu records "discarded" once.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(m, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = ["Moon Dew Vial","Silver Lantern"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: arm restart, then KEEP RUN resumes with run state preserved and prompt reset.
 await boot("easy")
 frames(120)
 g.toggle_pause()
 g.request_discard("restart")
 check("S1 armed: action offers KEEP RUN", g.action.text == "KEEP RUN")
 check("S1 armed: fresh asks DISCARD & RESTART?", g.fresh_button.text == "DISCARD & RESTART?")
 var kept_elapsed = g.elapsed
 g.on_action() # KEEP RUN
 check("S1 resumed", g.running and not g.paused)
 check("S1 run state preserved", g.elapsed >= kept_elapsed and g.hearts == 99)
 check("S1 prompt reset after resume", g.discard_pending == "")
 # S2: pause, arm restart, confirm -> restart executed cleanly.
 await boot("story", 0)
 frames(180)
 g.toggle_pause()
 g.request_discard("restart")
 g.request_discard("restart") # confirm
 check("S2 restart: running, not paused", g.running and not g.paused)
 check("S2 restart: clock reset", g.elapsed < 0.5)
 check("S2 restart: prompt cleared", g.discard_pending == "")
 # history is capped at 20 and may already be full; check the newest entry
 check("S2 restart recorded one story attempt", g.history.size() > 0 and g.history[0].get("outcome","") == "discarded for restart" and int(g.history[0].get("seconds",0)) >= 2)
 # S3: pause, arm menu, confirm -> return to menu, one "discarded" record.
 await boot("story", 0)
 frames(180)
 g.toggle_pause()
 g.request_discard("menu")
 check("S3 armed: menu asks DISCARD & MENU?", g.menu_button.text == "DISCARD & MENU?")
 g.request_discard("menu") # confirm
 check("S3 menu: not running", not g.running)
 check("S3 menu: mode select visible", g.mode_select.visible)
 check("S3 menu recorded one discarded attempt", g.history.size() > 0 and g.history[0].get("outcome","") == "discarded" and int(g.history[0].get("seconds",0)) >= 2)
 check("S3 menu: prompt cleared", g.discard_pending == "")
 # S4: cross-arm - arm restart, then press menu: must re-arm to menu, not execute either.
 await boot("easy")
 frames(120)
 g.toggle_pause()
 g.request_discard("restart")
 var el = g.elapsed
 g.request_discard("menu") # different destination: re-arm only
 check("S4 cross-arm re-arms, no restart", g.paused and g.elapsed >= el - 0.001 and g.running)
 check("S4 cross-arm: menu armed, fresh restored", g.menu_button.text == "DISCARD & MENU?" and g.fresh_button.text == "RESTART RUN")
 g.on_action() # KEEP RUN
 check("S4 resumed after cross-arm", g.running and not g.paused and g.discard_pending == "")
 # S5: guard - request_discard while not paused is a no-op.
 await boot("easy")
 frames(60)
 g.request_discard("menu")
 check("S5 unpaused request ignored", g.discard_pending == "" and g.running and not g.paused)
 # S6: pause with zero elapsed, discard to menu records nothing (elapsed>0 guard).
 await boot("easy")
 g.toggle_pause()
 var top_before = str(g.history[0]) if g.history.size() > 0 else "empty"
 g.request_discard("menu")
 g.request_discard("menu")
 var top_after = str(g.history[0]) if g.history.size() > 0 else "empty"
 check("S6 zero-elapsed discard records nothing", top_before == top_after)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
