extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 # C2399dw: the run history printed the stored outcome token verbatim, so a
 # story row read "Level 1 · Neon Meadow · level complete". The display mapping
 # gives those tokens sentence case; the stored value and the CSV stay exact.
 assert(g.display_outcome("level complete") == "Cleared")
 assert(g.display_outcome("reunion") == "Reunion")
 assert(g.display_outcome("discarded") == "Discarded")
 assert(g.display_outcome("discarded for restart") == "Discarded for restart")
 assert(g.display_outcome("checkpoint retry") == "Checkpoint retry")
 assert(g.display_outcome("shadow checkpoint retry") == "Shadow checkpoint retry")
 assert(g.display_outcome("Daily replay · CAUGHT") == "Daily replay · CAUGHT")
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
 # C2196: a Mission clear keeps the fastest clear time.
 assert(g.mode_records_text("mission", {"completions":1,"fastest":95}).ends_with("Missions completed: 1\nFastest clear: 1m 35s"))
 assert(not "Fastest clear" in g.mode_records_text("mission", {"completions":1}))
 # C2200: the time a run took to meet the gold goal is a record too.
 for mode in ["easy", "normal", "hard", "chase"]:
  assert(g.mode_records_text(mode, {"gold_fastest":100}).ends_with("Fastest gold: 1m 40s"))
  assert(not "Fastest gold" in g.mode_records_text(mode, {"golds":1}))
 for mode in ["easy", "normal", "hard", "chase"]:
  assert(g.mode_records_text(mode, {"golds":1010}).ends_with("Gold runs: 1,010"))
  assert(g.mode_records_text(mode, {"golds":1}).ends_with("Gold runs: 1"))
 assert(g.mode_records_text("mission", {}) == "MISSION: No records yet")
 assert(g.mode_records_text("story", {"best": 0, "runs": 0}) == "STORY: No records yet")
 assert("Recorded attempts: 1" in g.mode_records_text("normal", {"runs": 1}))
 assert(g.mode_records_text("normal", {"best": 25, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}) == "CLASSIC\nBest score: 25 pts")
 assert(g.mode_records_text("easy", {"distance": 12, "runs": 0}) == "CHILL\nLongest distance: 12m")
 assert(g.mode_records_text("hard", {"distance": 34, "treats": 2, "seconds": 5}) == "RUSH\nLongest distance: 34m\nMost treats: 2\nLongest time: 5s")
 assert("Most treats: 0\nLongest time: 0s\nRecorded attempts: 1" in g.mode_records_text("normal", {"runs": 1}))
 for age in [-1, 0, 1, 3]:
  g.stats["daily_last_date"] = g.date_days_ago(age)
  g.stats["daily_streak"] = 4
  var daily_record: String = g.mode_records_text("daily", {})
  assert(("Current streak: 4 days" if age in [0, 1] else "Streak at last clear: 4 days") in daily_record)
  assert(daily_record.begins_with("DAILY\nLast clear: ") and g.stats["daily_streak"] == 4)
  assert(daily_record.contains("Clear today to reach day 5.") == (age == 1))
  assert(daily_record.contains("Clear 300m today to restart at day 1.") == (age == 3))
 g.stats["daily_last_date"] = g.date_days_ago(1)
 for spec in [[0, "Clear today to reach day 5."], [3, "Clear today to reach day 5."], [4, "Clear today for a new 5-day record."], [5, "Clear today to match your 5-day record."], [6, "Clear today to reach day 5."]]:
  g.stats.daily = {"best_streak": spec[0]}
  assert(g.mode_records_text("daily", g.stats.daily).ends_with(spec[1]))
  assert(g.stats.daily.best_streak == spec[0] and g.stats.daily_streak == 4)
 g.stats.erase("daily")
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
 assert(g.mode_records_text("daily", {"best_streak": 1}).ends_with("Longest streak: 1 day"))
 g.stats.erase("daily_last_date")
 assert(g.mode_records_text("daily", {"best_streak": 9}) == "DAILY\nLongest streak: 9 days")
 assert(not g.mode_records_text("daily", {"best_streak": 9, "runs": 2}).contains("No clear yet"))
 assert(g.mode_records_text("daily", record).ends_with("No clear yet. Reach 300m for day 1."))
 assert(g.mode_records_text("daily", {}) == "DAILY: No records yet")
 assert(record == snapshot)
 g.stats.story = record
 g.totals = {"runs":1234,"distance":98765,"treats":12345,"seconds":100}
 g.open_stats()
 var texts = []
 collect_labels(g, texts)
 var rendered = "\n".join(texts)
 assert("Totals tracked since the game update\n1,234 recorded attempts\n98,765m · 12,345\u00a0treats\nRun time: 1m 40s" in rendered)
 assert("Independent records, not one attempt." in rendered)
 assert("Story counts level attempts, not full journeys." in rendered)
 assert("Best score: 1,028 pts" in rendered)
 assert("Longest distance: 364m" in rendered)
 # C1934: the modes with no record are named on one line after the real ones.
 assert("No records yet: CHILL, CLASSIC, RUSH, CHASE, MISSION, DAILY." in rendered)
 assert(g.totals == {"runs":1234,"distance":98765,"treats":12345,"seconds":100} and g.stats.story == snapshot)
 for raw_date in ["2026-02-29", "2024-04-31", "2100-02-29", "2024-+1-01"]:
  g.totals.since = raw_date
  assert(g.totals_since_text().is_empty())
 assert(g.totals.since == "2024-+1-01")
 g.popup_stack.back().free()
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 assert("Tracking start date unavailable\n1,234 recorded attempts" in "\n".join(texts))
 g.totals.since = "2024-02-29"
 assert(g.totals_since_text() == "Feb 29, 2024")
 g.totals.erase("since")
 g.popup_stack.back().free()
 assert(g.apply_stats_data({"records":{"normal":record},"history":[]}))
 assert(g.totals.runs == 0 and g.history.is_empty())
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 assert("No run totals yet. Finish a run to start tracking them." in texts)
 assert("CLASSIC\nBest score: 1,028 pts" in "\n".join(texts))
 # C2399en: history without engine totals is the imported old-build profile. The
 # sheet must not tell that player no runs exist while listing their runs.
 g.history.assign([{"mode":"normal","score":30,"distance":30,"treats":0,"seconds":5}])
 g.popup_stack.back().free()
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 var imported_rendered := "\n".join(texts)
 assert("Run totals start with your next run. Earlier runs still appear below." in imported_rendered)
 assert(not "No run totals yet" in imported_rendered)
 g.history.clear()
 g.popup_stack.back().free()
 g.totals = {"runs":1,"distance":24,"treats":1,"seconds":10}
 g.history.assign([{"mode":"normal","score":24,"distance":24,"treats":1,"seconds":10}, {"mode":"normal","score":1,"distance":1,"treats":0,"seconds":1}])
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 var singular_rendered := "\n".join(texts)
 assert("1 recorded attempt\n24m · 1\u00a0treat" in singular_rendered and not "1\u00a0treats" in singular_rendered)
 assert(singular_rendered.count("24 pts / 24m / 1 treat / 10s") == 2)
 assert(singular_rendered.count("1 pt / 1m / 0 treats / 1s") == 2)
 assert("RECENT RUNS\n" in singular_rendered)
 g.popup_stack.back().free()
 var sample := g.history[0] as Dictionary
 for count in [6, g.HISTORY_LIMIT]:
  g.history.clear()
  for n in range(count): g.history.append(sample.duplicate())
  g.open_stats()
  texts.clear()
  collect_labels(g, texts)
  var recent_heading := "RECENT RUNS · 5 of latest %d\n" % count if count == g.HISTORY_LIMIT else "RECENT RUNS · 5 of %d\n" % count
  assert(recent_heading in "\n".join(texts) and g.history.size() == count)
  g.popup_stack.back().free()
 g.history.assign([
  {"mode":"mission", "score":870, "distance":252, "treats":6, "seconds":40, "outcome":"Mission complete! Mochi gathered, frost crossed, guardian calmed. 0 starlight caught."},
  {"mode":"mission", "score":800, "distance":240, "treats":6, "seconds":39, "outcome":"Mission cleared · Left Starlight early"},
  {"mode":"mission", "score":790, "distance":230, "treats":6, "seconds":37, "outcome":"Mission cleared · Left with 1 bonus star"},
  {"mode":"mission", "score":940, "distance":280, "treats":6, "seconds":45, "outcome":"discarded"},
  {"mode":"mission", "score":920, "distance":260, "treats":6, "seconds":42},
 ])
 var before_csv: String = g.stats_csv()
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 var overview: String = texts.filter(func(t): return t.begins_with("RECENT RUNS"))[0]
 assert(overview.count("MISSION\u00a0CLEAR") == 3, overview)
 assert("MISSION  940 pts" in overview and "MISSION  920 pts" in overview)
 assert(g.stats_csv() == before_csv)
 g.popup_stack.back().free()
 g.history.assign([
  {"mode":"daily", "score":780, "distance":300, "treats":6, "seconds":42, "outcome":"Daily ritual cleared - a new seeded run arrives tomorrow"},
  {"mode":"daily", "score":770, "distance":300, "treats":6, "seconds":41, "outcome":"Daily ritual cleared on the prior route"},
  {"mode":"daily", "score":765, "distance":300, "treats":6, "seconds":40, "outcome":"Daily replay finished - today's clear was already saved"},
  {"mode":"daily", "score":750, "distance":160, "treats":3, "seconds":39, "outcome":"Daily replay · Low block"},
  {"mode":"daily", "score":740, "distance":300, "treats":6, "seconds":38},
 ])
 before_csv = g.stats_csv()
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 overview = texts.filter(func(t): return t.begins_with("RECENT RUNS"))[0]
 assert(overview.count("DAILY\u00a0CLEAR") == 2 and overview.count("DAILY\u00a0REPLAY") == 2, overview)
 assert("DAILY  740 pts" in overview and g.stats_csv() == before_csv)
 g.popup_stack.back().free()
 g.history.assign([
  {"mode":"story", "level":6, "score":640, "distance":239, "treats":0, "seconds":51, "outcome":"reunion"},
  {"mode":"story", "level":1, "score":382, "distance":191, "treats":0, "seconds":27, "outcome":"level complete"},
  {"mode":"story", "level":1, "score":382, "distance":191, "treats":0, "seconds":27, "outcome":"checkpoint retry"},
  {"mode":"story", "level":4, "score":660, "distance":249, "treats":3, "seconds":52},
 ])
 before_csv = g.stats_csv()
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 overview = texts.filter(func(t): return t.begins_with("RECENT RUNS"))[0]
 assert("STORY L6\u00a0REUNION  640 pts" in overview and "STORY L1\u00a0CLEAR  382 pts" in overview)
 assert("STORY L1  382 pts" in overview and "STORY L4  660 pts" in overview and g.stats_csv() == before_csv)
 g.popup_stack.back().free()
 var today: String = g.daily_date()
 var yesterday: String = g.date_days_ago(1)
 var snapshots := [[today + "T09:20:14", "today · 09:20"], [today + "T08:57:07", "today · 08:57"], [yesterday + "T23:30:59", "yesterday · 23:30"], [yesterday + "T22:40:00Z", "yesterday"], [today, "today"]]
 g.history.clear()
 for item in snapshots:
  g.history.append({"mode":"normal", "score":250, "distance":123, "treats":5, "seconds":45, "completed_at":item[0]})
 before_csv = g.stats_csv()
 g.open_stats()
 texts.clear()
 collect_labels(g, texts)
 overview = texts.filter(func(t): return t.begins_with("RECENT RUNS"))[0]
 var overview_rows := overview.split("\n")
 # C2207: each recent run prints its metrics and then its marks and stamp.
 for i in range(snapshots.size()):
  assert(overview_rows[i * 2 + 2].ends_with(snapshots[i][1]), overview)
  assert(overview_rows[i * 2 + 1].contains(" pts / "), overview)
 assert(g.stats_csv() == before_csv)
 print("PASS independent record labels, Story level attempts, cumulative totals and no data mutation")
 quit()
func collect_labels(node: Node, texts: Array):
 if node is Label: texts.append(node.text)
 for child in node.get_children(): collect_labels(child,texts)
