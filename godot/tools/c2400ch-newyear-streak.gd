extends SceneTree
# C2400ch: the Daily streak across a year boundary. date_days_ago() does its
# calendar math through a unix round-trip and the "missed a day" test compares
# ISO date strings, so New Year is the one night both could go wrong. Runs today
# (2027-01-01) with yesterday's clear recorded.
# usage: godot --headless --path godot --script res://tools/c2400ch-newyear-streak.gd
var g
func _init(): call_deferred("run")
func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.options.sound = false; g.options.motion = false
	print("today %s  yesterday %s  two days ago %s" % [g.daily_date(), g.date_days_ago(1), g.date_days_ago(2)])
	# A clear yesterday: the streak must continue tonight.
	g.stats["daily_last_date"] = g.date_days_ago(1)
	g.stats["daily_streak"] = 5
	g.mode = "daily"; g.start_level(); g.stop_audio()
	for i in range(4): await process_frame
	g.distance = float(g.DAILY_GOAL)
	for i in range(6): await process_frame
	print("clear after yesterday: date %s streak %d (want 6)" % [g.stats.get("daily_last_date", ""), int(g.stats.get("daily_streak", 0))])
	# A gap: the streak must restart at 1.
	g.running = false
	for i in range(3): await process_frame
	g.stats["daily_last_date"] = g.date_days_ago(2)
	g.stats["daily_streak"] = 5
	g.mode = "daily"; g.start_level(); g.stop_audio()
	for i in range(4): await process_frame
	g.distance = float(g.DAILY_GOAL)
	for i in range(6): await process_frame
	print("clear after a missed day: date %s streak %d (want 1)" % [g.stats.get("daily_last_date", ""), int(g.stats.get("daily_streak", 0))])
	g.queue_free(); await process_frame
	quit(0)
