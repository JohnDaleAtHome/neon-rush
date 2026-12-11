extends SceneTree
# Step 100 probe: shadow catch-up end path.
# Chase and story L4: shadow_gap decays 1.1/s; at <= 2.5 the shadow catches up -
# story: 'The silver bell rings' RETRY CHECKPOINT beat, 'shadow checkpoint retry'
# attempt; chase: finish_run('The shadow caught up...'). Hearts are irrelevant.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 4):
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
 # S1: story L4 caught - checkpoint retry beat
 await boot("story", 4)
 g.shadow_gap = 2.55
 g._process(0.05)
 check("S1 shadow caught the runner", not g.running)
 check("S1 retry beat", g.message.text.begins_with("The silver bell rings") and g.action.text == "RETRY CHECKPOINT")
 check("S1 shadow retry outcome recorded", g.history.size() == 1 and g.history[0].get("outcome") == "shadow checkpoint retry")
 check("S1 pieces preserved", g.pieces.size() == 4)
 # S2: chase caught - run ends with its own message
 await boot("chase")
 g.shadow_gap = 2.55
 g._process(0.05)
 check("S2 chase run ends", not g.running and g.panel.visible)
 check("S2 chase message", "The shadow caught up" in g.message.text and g.action.text == "RETRY CHASE")
 check("S2 chase attempt recorded", int(g.stats.chase.runs) == 1)
 # S3: above the threshold the gap only decays
 await boot("chase")
 g.shadow_gap = 4.0
 g._process(0.05)
 check("S3 decay without catch", g.running and abs(g.shadow_gap - 3.945) < 0.001)
 # S4: hearts do not shield against the shadow
 await boot("story", 4)
 g.hearts = 3
 g.shadow_gap = 2.55
 g._process(0.05)
 check("S4 hearts irrelevant to catch", not g.running and g.action.text == "RETRY CHECKPOINT")
 # S5: other modes have no shadow clock
 await boot("story", 3)
 var gap0 = g.shadow_gap
 for i in range(20): g._process(0.05)
 check("S5 no decay outside chase/L4", abs(g.shadow_gap - gap0) < 0.001 and g.running)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
