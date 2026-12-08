extends SceneTree
# Step 86 probe: stats panel totals consistency (record attempts, totals,
# history cap, apply_stats_data validation, save/load round-trip, legacy import).
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy", lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = []
  for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 # user://stats.json persists across probe runs in the headless profile;
 # reset in-memory state so checks measure only this probe's attempts.
 g.stats.clear(); g.history.clear()
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 g.totals_scope = "Tracked from this engine update"
func attempt(score_v, dist_v, treats_v, secs_v, outcome = ""):
 g.campaign_run_recorded = false
 g.score = score_v; g.distance = dist_v; g.collected = treats_v; g.elapsed = secs_v
 if outcome == "": g.record_endless_attempt()
 else: g.record_story_attempt(outcome)
func _init(): call_deferred("run")
func run():
 # S1: one attempt counts once even if both end paths fire
 await boot("easy")
 attempt(1000, 200, 5, 30)
 g.record_endless_attempt() # second call must be a no-op
 check("S1 runs counted once", int(g.stats.easy.runs) == 1 and int(g.totals.runs) == 1)
 check("S1 totals match the attempt", int(g.totals.distance) == 200 and int(g.totals.treats) == 5 and int(g.totals.seconds) == 30)
 # S2: records keep maxima while totals accumulate both attempts
 attempt(500, 900, 2, 45)
 check("S2 best kept from higher run", int(g.stats.easy.best) == 1000)
 check("S2 distance kept from higher run", int(g.stats.easy.distance) == 900)
 check("S2 runs incremented", int(g.stats.easy.runs) == 2 and int(g.totals.runs) == 2)
 check("S2 totals accumulate", int(g.totals.distance) == 1100 and int(g.totals.treats) == 7 and int(g.totals.seconds) == 75)
 # S3: history caps at 20 but totals keep every attempt
 var sum_d = 0
 for i in range(21):
  attempt(100 + i, 10 + i, 1, 5)
  sum_d += 10 + i
 check("S3 history capped at 20", g.history.size() == 20)
 check("S3 newest row first", int(g.history[0].score) == 120)
 check("S3 totals keep all attempts", int(g.totals.distance) == 1100 + sum_d)
 check("S3 totals runs count all", int(g.totals.runs) == 23)
 # S4: story attempts record outcome and 1-based level
 await boot("story", 2)
 attempt(700, 150, 3, 25, "level complete")
 check("S4 story row carries outcome and level", g.history[0].get("outcome") == "level complete" and int(g.history[0].get("level")) == 3)
 check("S4 story record runs", int(g.stats.story.runs) == 1)
 # S5: apply_stats_data validation
 var cleared = g.apply_stats_data({"records": {"easy": {"best": -5, "distance": 1e13, "treats": 12.0, "seconds": 60, "runs": 3}}, "history": [], "totals": {"runs": -2, "distance": 1e14, "treats": 8, "seconds": 9.5}})
 check("S5 valid dict applied", cleared)
 check("S5 bad values clamp to 0", int(g.stats.easy.best) == 0 and int(g.stats.easy.distance) == 0)
 check("S5 good values kept", int(g.stats.easy.treats) == 12 and int(g.totals.treats) == 8)
 check("S5 bad totals clamp, good kept", int(g.totals.runs) == 0 and int(g.totals.distance) == 0 and int(g.totals.seconds) == 9)
 var before = g.stats.duplicate(true)
 var rejected = g.apply_stats_data({"records": "nope", "history": []})
 check("S5 malformed dict rejected without clearing", not rejected and g.stats.hash() == before.hash())
 var no_totals = g.apply_stats_data({"records": {}, "history": []})
 check("S5 missing totals resets scope", no_totals and g.totals_scope == "Tracked from this engine update" and int(g.totals.runs) == 0)
 # S6: save/load round-trip preserves records, history and totals
 await boot("normal")
 attempt(800, 300, 6, 40)
 attempt(900, 350, 7, 50)
 var snap = {"stats": g.stats.duplicate(true), "history": g.history.duplicate(true), "totals": g.totals.duplicate()}
 g.stats.clear(); g.history.clear(); g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 g.load_stats()
 var rt_ok = true
 for key in g.mode_names:
  var want = snap.stats.get(key, {"best":0,"distance":0,"treats":0,"seconds":0,"runs":0})
  if g.stats.get(key, {}).hash() != want.hash(): rt_ok = false
 check("S6 records round-trip (all modes)", rt_ok)
 check("S6 history round-trip", g.history.hash() == snap.history.hash())
 check("S6 totals round-trip", g.totals.hash() == snap.totals.hash())
 # S7: legacy import maps orbs to treats and sets the legacy scope
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 g.import_legacy_totals({"totals": {"runs": 11, "distance": 4000, "orbs": 55}})
 check("S7 legacy orbs become treats", int(g.totals.treats) == 55 and int(g.totals.runs) == 11)
 check("S7 legacy scope set", g.totals_scope == "Legacy totals + new engine attempts")
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 g.import_legacy_totals({"totals": {"runs": -1, "distance": "far"}})
 check("S7 invalid legacy values ignored", int(g.totals.runs) == 0 and int(g.totals.distance) == 0)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
