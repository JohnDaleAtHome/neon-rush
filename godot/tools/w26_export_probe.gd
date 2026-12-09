extends SceneTree
# Step 90 probe: export_stats JSON/CSV content and csv_cell escaping.
# Headless (non-web) writes user://neon-rush-stats.{json,csv}.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func _init(): call_deferred("run")
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "easy"; g.options.sound = false; g.options.light = true
 g.start_level(); g.stop_audio()
 g.stats.clear(); g.history.clear()
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 # Seed one endless and one story attempt
 g.campaign_run_recorded = false
 g.score = 800; g.distance = 300; g.collected = 6; g.elapsed = 40
 g.record_endless_attempt()
 g.mode = "story"; g.level = 1
 g.campaign_run_recorded = false
 g.score = 700; g.distance = 150; g.collected = 3; g.elapsed = 25
 g.record_story_attempt("level complete")
 # S1: JSON export round-trips state
 g.export_stats("JSON")
 var f = FileAccess.open("user://neon-rush-stats.json", FileAccess.READ)
 check("S1 json file written", f != null)
 var data = JSON.parse_string(f.get_as_text())
 check("S1 json metadata", data.get("game") == "Mochi and the Moon Bridge" and int(data.get("format_version")) == 2)
 check("S1 json records match", int(data.records.easy.best) == 800 and int(data.records.story.runs) == 1)
 check("S1 json history newest first", data.history.size() == 2 and data.history[0].mode == "story" and int(data.history[0].level) == 2)
 check("S1 json totals and scope", int(data.totals.runs) == 2 and data.totals_scope == "Tracked from this engine update")
 # S2: CSV export shape
 g.export_stats("CSV")
 var fc = FileAccess.open("user://neon-rush-stats.csv", FileAccess.READ)
 check("S2 csv file written", fc != null)
 var lines = fc.get_as_text().split("\n", false)
 check("S2 csv header", lines[0] == "mode,score,distance_m,treats,seconds,completed_at,story_level,outcome")
 check("S2 csv row count", lines.size() == 3)
 var story_cells = lines[1].split(",")
 check("S2 csv story row carries level and outcome", story_cells[0] == "story" and story_cells[6] == "2" and story_cells[7] == "level complete")
 var easy_cells = lines[2].split(",")
 check("S2 csv endless row has empty story cells", easy_cells[0] == "easy" and easy_cells[6] == "" and easy_cells[7] == "")
 # S3: csv_cell escaping rules
 check("S3 plain value unquoted", g.csv_cell("abc") == "abc")
 check("S3 comma quoted", g.csv_cell("a,b") == "\"a,b\"")
 check("S3 quote doubled and quoted", g.csv_cell("say \"hi\"") == "\"say \"\"hi\"\"\"")
 check("S3 newline quoted", g.csv_cell("a\nb") == "\"a\nb\"")
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
