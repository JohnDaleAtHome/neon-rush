extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var record = {"best":1028,"distance":364,"treats":6,"seconds":30,"runs":4}
 var snapshot = record.duplicate(true)
 assert(g.mode_records_text("story",record) == "STORY\nBest score: 1,028 pts\nLongest distance: 364m\nMost treats: 6\nLongest time: 30s\nRecorded level attempts: 4")
 assert("Recorded attempts: 4" in g.mode_records_text("normal",record))
 var large_record: String = g.mode_records_text("story", {"distance": 23456, "treats": 1234, "runs": 5432})
 assert("Longest distance: 23,456m" in large_record)
 assert("Most treats: 1,234" in large_record)
 assert("Recorded level attempts: 5,432" in large_record)
 assert(g.mode_records_text("story", {"reunions":1234}).ends_with("Journeys completed: 1,234"))
 assert(g.mode_records_text("mission", {"completions":5432}).ends_with("Missions completed: 5,432"))
 for mode in ["easy", "normal", "hard", "chase"]:
  assert(g.mode_records_text(mode, {"golds":1010}).ends_with("Gold goals met: 1,010"))
  assert(g.mode_records_text(mode, {"golds":1}).ends_with("Gold goals met: 1"))
 assert(g.mode_records_text("mission", {}) == "MISSION: No records yet")
 assert(g.mode_records_text("story", {"best": 0, "runs": 0}) == "STORY: No records yet")
 assert("Recorded attempts: 1" in g.mode_records_text("normal", {"runs": 1}))
 assert("Best score: 25 pts" in g.mode_records_text("normal", {"best": 25}))
 for age in [-1, 0, 1, 3]:
  g.stats["daily_last_date"] = g.date_days_ago(age)
  g.stats["daily_streak"] = 4
  var daily_record: String = g.mode_records_text("daily", {})
  assert(("Current streak: 4 days" if age in [0, 1] else "Streak at last clear: 4 days") in daily_record)
  assert(daily_record.contains("Last clear: ") and g.stats["daily_streak"] == 4)
  assert(daily_record.contains("Clear today to reach day 5.") == (age == 1))
  assert(daily_record.contains("Clear 300m today to restart at day 1.") == (age == 3))
 g.stats["daily_streak"] = 1
 for age in [0, 1]:
  g.stats["daily_last_date"] = g.date_days_ago(age)
  var single_day: String = g.mode_records_text("daily", {})
  assert(single_day.contains("Current streak: 1 day"))
  assert(single_day.contains("Clear today to reach day 2.") == (age == 1))
 g.stats["daily_last_date"] = g.date_days_ago(3)
 var expired_day: String = g.mode_records_text("daily", {})
 assert(expired_day.contains("Streak at last clear: 1 day") and expired_day.contains("Clear 300m today to restart at day 1."))
 assert(not expired_day.contains("Current streak") and g.stats["daily_streak"] == 1)
 g.stats["daily_streak"] = 0
 assert(not g.mode_records_text("daily", {}).to_lower().contains("streak"))
 g.stats.erase("daily_last_date")
 assert(g.mode_records_text("daily", record).ends_with("No clear yet. Reach 300m for day 1."))
 assert(g.mode_records_text("daily", {}) == "DAILY: No records yet")
 assert(record == snapshot)
 g.stats.story = record
 g.totals = {"runs":1234,"distance":98765,"treats":12345,"seconds":100}
 g.open_stats()
 var texts = []
 collect_labels(g, texts)
 var rendered = "\n".join(texts)
 assert("Totals tracked since the game update\n1,234 recorded attempts\n98,765m · 12,345\u00a0treats\nRun time since the game update: 1m 40s" in rendered)
 assert("Independent records, not one attempt." in rendered)
 assert("Story counts level attempts, not full journeys." in rendered)
 assert("Best score: 1,028 pts" in rendered)
 assert("Longest distance: 364m" in rendered)
 # C1934: the modes with no record are named on one line after the real ones.
 assert("No records yet: CHILL, CLASSIC, RUSH, CHASE, MISSION, DAILY." in rendered)
 assert(g.totals == {"runs":1234,"distance":98765,"treats":12345,"seconds":100} and g.stats.story == snapshot)
 g.popup_stack.back().free()
 assert(g.apply_stats_data({"records":{"normal":record},"history":[]}))
 assert(g.totals.runs == 0 and g.history.is_empty())
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 assert("No run totals yet. Finish a run to start tracking them." in texts)
 assert("CLASSIC\nBest score: 1,028 pts" in "\n".join(texts))
 g.popup_stack.back().free()
 g.totals = {"runs":1,"distance":24,"treats":2,"seconds":10}
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 assert("1 recorded attempt\n24m · 2\u00a0treats" in "\n".join(texts))
 print("PASS independent record labels, Story level attempts, cumulative totals and no data mutation")
 quit()
func collect_labels(node: Node, texts: Array):
 if node is Label: texts.append(node.text)
 for child in node.get_children(): collect_labels(child,texts)
