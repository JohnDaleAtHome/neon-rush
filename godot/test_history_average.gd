extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var rows = [{"mode":"normal","score":100,"distance":20,"treats":1,"seconds":3},{"mode":"normal","score":300,"distance":40,"treats":4,"seconds":7}]
 assert(g.shown_average(rows) == "Shown average (2 runs):\n200 pts / 30m / 2.5 treats / 5s\n\n")
 assert(g.shown_average([]) == "")
 var filtered = rows.filter(func(r): return r.score > 100)
 assert(g.shown_average(filtered) == "", "a single match already shows its own metrics")
 rows.sort_custom(func(a,b): return a.score > b.score)
 assert(g.shown_average(rows.slice(0,1)) == "")
 # C2021: four-digit averages group thousands like every other readout.
 var big = [{"mode":"normal","score":4200,"distance":640,"treats":24,"seconds":95}]
 assert("4,200 pts / 640m / 24.0 treats / 1m 35s" in g.shown_average(big + big), g.shown_average(big + big))
 assert("1h 00m 30s" in g.shown_average([{"seconds":3601},{"seconds":3658}]))
 assert("Longest time: 1h 00m 58s" in g.mode_records_text("normal", {"seconds":3658}))
 var today: String = g.daily_date()
 var yesterday: String = g.date_days_ago(1)
 assert(g.history_run_stamp(today + "T09:20:14") == "today · 09:20")
 assert(g.history_run_stamp(yesterday + "T00:00:00") == "yesterday · 00:00")
 assert(g.history_run_stamp(yesterday) == "yesterday")
 assert(g.history_run_stamp(yesterday + "T09:20:14Z") == "yesterday")
 assert(g.history_run_stamp(today + "T09:20:14+08:00") == "today")
 assert(g.history_run_stamp(today + "T24:60:14") == "today")
 var old: String = g.date_days_ago(7)
 # C2399ad: a row older than a week names the month ("24 Dec") instead of
 # printing the raw ISO date; the year is added only when it is not this one.
 var old_bits := old.split("-")
 var month_names := ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
 var old_label := "%d %s" % [int(old_bits[2]), month_names[int(old_bits[1]) - 1]]
 # C2400ci: in the first week of January "seven days ago" is last year, and the
 # stamp names the year then - the expectation has to follow the same rule or
 # this test goes red for a week every New Year.
 if old_bits[0] != today.split("-")[0]: old_label += " %s" % old_bits[0]
 assert(g.history_run_stamp(old + "T09:20:14") == old_label, g.history_run_stamp(old + "T09:20:14"))
 print("PASS shown-row averages, empty history, filter and sorted subset")
 quit()
