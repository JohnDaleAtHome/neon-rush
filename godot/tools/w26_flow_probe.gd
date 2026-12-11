extends SceneTree
# Step 88 probe: game-over / victory flow edges.
# hurt() guards, shield absorb, endless finish_run, story checkpoint retry,
# chase shadow penalty, pending_advance -> begin_unlock, NEW BEST labelling,
# mission victory title, and the in-run new-best flash.
# options.light = true in boots so feel effects (hit_stop timers) stay out of the probe.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy", lvl = 0):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.pieces = []
 for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 g.stats.clear(); g.history.clear()
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
func _init(): call_deferred("run")
func run():
 # S1: hurt guards
 await boot("easy")
 g.running = false
 var h0 = g.hearts
 g.hurt()
 check("S1 hurt ignored when not running", g.hearts == h0 and g.running == false)
 g.running = true; g.paused = true
 g.hurt()
 check("S1 hurt ignored while paused", g.hearts == h0)
 g.paused = false; g.guard = 0.5
 g.hurt()
 check("S1 hurt ignored during guard", g.hearts == h0)
 # S2: shield absorb
 await boot("normal")
 g.shield = true
 g.hurt()
 check("S2 shield absorbed the hit", not g.shield and g.hearts == 99 and g.running)
 check("S2 guard and status set", abs(g.guard - 0.8) < 0.001 and g.pickup_feedback == "SHIELD SAVED YOU")
 # S3: endless hurt ends the run once
 await boot("easy")
 g.score = 500; g.distance = 120; g.collected = 3; g.elapsed = 20
 g.hurt()
 check("S3 run stopped and beat shown", not g.running and g.panel.visible)
 check("S3 beat title and action", g.message.text.begins_with("RUN COMPLETE") and g.action.text == "RETRY RUN")
 check("S3 attempt recorded once", int(g.stats.easy.runs) == 1 and int(g.totals.runs) == 1)
 # S4: story checkpoint retry keeps pieces
 await boot("story", 2)
 g.hearts = 2
 g.hurt()
 check("S4 first hit drops a heart, run continues", g.hearts == 1 and g.running)
 g.guard = 0
 g.hurt()
 check("S4 zero hearts shows retry beat", not g.running and g.action.text == "RETRY CHECKPOINT")
 check("S4 beat title", g.message.text.begins_with("The silver bell rings"))
 check("S4 pieces preserved", g.pieces.size() == 2)
 check("S4 story attempt recorded with outcome", int(g.stats.story.runs) == 1 and g.history[0].get("outcome") == "checkpoint retry")
 # S5: chase hurt bites the shadow gap
 await boot("chase")
 g.hurt()
 check("S5 shadow gap penalty", abs(g.shadow_gap - 15.5) < 0.001 and g.hearts == 98)
 # S6: level-end beat advances through begin_unlock
 await boot("story", 0)
 g.dew = 6
 g._process(0.5)
 check("S6 pending advance and choice label", g.pending_advance and g.action.text == "TAKE MOON DEW VIAL")
 g.on_action()
 check("S6 action begins unlock", g.unlock and g.running and not g.pending_advance)
 # S7: NEW BEST labelling in finish_run
 await boot("easy")
 g.run_best_at_start = 0
 g.score = 5000; g.finish_run("test")
 check("S7 first-ever run has no NEW BEST tag", "(NEW BEST)" not in g.message.text)
 await boot("easy")
 g.run_best_at_start = 100
 g.stats.easy = {"best": 100, "distance": 0, "treats": 0, "seconds": 0, "runs": 1}
 g.score = 5000; g.finish_run("test")
 check("S7 beating stored best tags NEW BEST", "(NEW BEST)" in g.message.text)
 # S8: mission victory title needs boss down
 await boot("mission")
 g.mission_phase = 2; g.boss_hp = 0
 g.finish_run("test")
 check("S8 boss down gives MISSION COMPLETE", g.message.text.begins_with("MISSION COMPLETE"))
 await boot("mission")
 g.mission_phase = 2; g.boss_hp = 3
 g.finish_run("test")
 check("S8 boss alive gives MISSION FAILED", g.message.text.begins_with("MISSION FAILED"))
 # S9: in-run new-best flash fires once and never on a first run
 await boot("normal")
 g.run_best_at_start = 0; g.score = 100
 g.check_new_best()
 check("S9 no flash on first-ever run", g.pickup_feedback != "NEW BEST!" and not g.new_best_announced)
 g.run_best_at_start = 100; g.score = 250
 g.check_new_best()
 check("S9 flash fires past stored best", g.pickup_feedback == "NEW BEST!" and g.new_best_announced)
 g.pickup_feedback = ""
 g.check_new_best()
 check("S9 flash fires only once", g.pickup_feedback == "")
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
